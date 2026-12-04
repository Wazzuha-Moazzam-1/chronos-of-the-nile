# Technical Design: Chronos of the Nile

## Overview

Chronos of the Nile is an offline-first Flutter game for Android and iOS. A Player explicitly grants permissions before a player-controlled exploration session collects location readings and accepts player-recorded step counts. Riverpod wires dependencies and exposes immutable screen state from feature-specific `StateNotifier`s. A local deterministic game domain converts valid activity into territory discoveries and journey progress, manages Scarab transactions and daily inactivity consequences, and continues to work without a network connection. Isar is the on-device source of truth for recoverable game state, append-only records, cached content, and pending remote work.

Weather and story quests are the only remote capabilities. The client limits weather requests to coordinates needed for the request, derives a non-identifying 1-kilometer location cell locally for quests, and sends only that generalized cell, weather modifier, and required game state to a Firebase callable gateway. The gateway obtains and validates a candidate quest from Vertex AI before returning a strictly bounded payload. All mutable client state, including pending remote work, is persisted on device.

### Design decisions

| Decision | Rationale |
| --- | --- |
| Isolate deterministic gameplay rules in pure Dart reducers and services. | Distance, step, weather, quest validation, balances, and judgment outcomes require exact, repeatable behavior independent of widgets and hardware. |
| Use Isar as the device-local source of truth, with `writeTxn` transaction boundaries. | Isar stores offline state and rolls back a grouped write if it fails, which protects progress and ledger invariants across application restarts. |
| Use Riverpod for dependency wiring and `StateNotifier` for feature view state. | Controllers remain independently testable; widgets rebuild from immutable projections and do not own business logic. |
| Treat location, activity, permission, scheduler, and network integrations as ports behind platform adapters. | Platform-specific behavior can vary without changing gameplay rules, and adapters can be faked in tests. |
| Use a Firebase HTTPS callable gateway rather than direct Vertex AI access from the app. | The client never contains provider credentials; the gateway validates and safety-filters candidate content before the client accepts it. |
| Use credential-free Open-Meteo current weather directly from the app. | Open-Meteo needs no client credential. The adapter sends only latitude and longitude as player data, requests the current temperature and precipitation fields, applies the caller's 15-second deadline, and rejects malformed or error responses before game rules receive them. |
| Schedule weather sync opportunistically and persist idempotent work records. | Mobile schedulers are not exact-time execution guarantees, but persisted work enables one retry after connectivity returns without duplicating work. |
| Use an explicit Android background-location opt-in after foreground permission. | Background tracking is off by default and remains session-scoped. Android 11+ sends the Player to application-details settings, avoiding a combined foreground/background request. |

### Research findings informing the design

- Riverpod’s `StateNotifierProvider` can expose a `StateNotifier` to Flutter widgets. The design uses this requested pattern for feature-level immutable view state, while keeping domain transitions outside notifiers. Riverpod documents newer notifier APIs as its preferred direction, so a later migration can retain the same controller/domain boundaries. [StateNotifierProvider](https://docs-v2.riverpod.dev/docs/providers/state_notifier_provider) and [Riverpod migration guidance](https://riverpod.dev/docs/migration/from_state_notifier)
- Isar groups writes in ACID transactions and rolls back the group on failure. The repositories place every state transition and its idempotency record in one `writeTxn`. [Isar transactions](https://isar.dev/transactions)
- Flutter documents that background execution uses native scheduling facilities and can persist scheduled work through restarts. The design uses a local dispatcher and makes weather scheduling opportunistic rather than assuming an exact wake-up time. [Flutter background processes](https://docs.flutter.dev/packages-and-plugins/background-processes)
- Android foreground location services keep the Player informed with a persistent notification. Android background-location access also has additional permission constraints. The Android adapter starts a typed foreground tracking service only for a Player-started active session. [Android location permissions](https://developer.android.com/develop/sensors-and-location/location/permissions) and [background limits](https://developer.android.com/about/versions/o/background-location-limits.html)
- Apple’s modern Core Location APIs support location-update handling while foregrounded or backgrounded. The iOS adapter evaluates the platform authorization/capability and reports capability loss to the domain rather than silently claiming background tracking is active. [Apple Core Location updates](https://developer.apple.com/videos/play/wwdc2023/10180/)
- Firebase callable functions provide an authenticated app-to-function protocol appropriate for a narrow quest-generation boundary. Vertex AI can be asked for a schema-constrained JSON response, but the gateway still performs its own type, bound, cross-reference, and safety validation before returning data. [Firebase callable functions](https://firebase.google.com/docs/functions/callable) and [Vertex AI structured output](https://cloud.google.com/vertex-ai/generative-ai/docs/multimodal/control-generated-output?hl=en)
- Open-Meteo provides credential-free current weather by latitude and longitude. The weather adapter sends only the required coordinates as player data, requests current temperature and precipitation, and normalizes the provider response before it reaches game rules. [Open-Meteo API](https://open-meteo.com/en/docs)

## Architecture

```mermaid
flowchart TB
  UI[Flutter widgets and semantics]
  RP[Riverpod providers]
  SN[Feature StateNotifiers]
  APP[Application controllers and use cases]
  DOMAIN[Deterministic domain reducers and policies]
  REPO[Isar repositories and transaction boundary]
  DB[(Isar device-local collections)]
  PLATFORM[Platform adapters]
  REMOTE[Remote adapters]
  OS[Android / iOS APIs]
  OM[Open-Meteo]
  GATEWAY[Firebase Quest Generation Gateway]
  VERTEX[Vertex AI]

  UI --> RP --> SN --> APP --> DOMAIN
  RP --> APP
  APP --> REPO --> DB
  APP --> PLATFORM --> OS
  APP --> REMOTE
  REMOTE --> OM
  REMOTE --> GATEWAY --> VERTEX
```

### Layers and dependency direction

1. **Presentation** uses `ConsumerWidget`/`ConsumerStatefulWidget` to watch narrow immutable Riverpod view-state projections. It renders semantic labels and current state for every control, meets the 44 logical-pixel target, and uses non-animated transitions when reduced motion is active. It never calculates gameplay outcomes or writes Isar directly.
2. **Riverpod state layer** creates ports, repositories, application controllers, and per-feature `StateNotifierProvider`s. `ExplorationStateNotifier`, `WeatherStateNotifier`, `QuestStateNotifier`, `LedgerStateNotifier`, and `JudgmentStateNotifier` call application use cases, then publish immutable loading/content/error states. Provider listeners manage stream subscription lifetime; notifiers dispose subscriptions when invalidated.
3. **Application** coordinates use cases, transaction scope, state restoration, and adapter events. It checks persisted consent and current platform capability before it invokes tracking.
4. **Domain** contains pure models, validation, reducers, and policies. It accepts normalized readings and commands, then returns state transitions and domain events.
5. **Data** maps domain records to Isar collections and executes each state transition plus its idempotency key in one `writeTxn`. Isar watchers feed repository streams back to StateNotifiers after transaction commit.
6. **Adapters** translate platform/provider APIs to domain types. Raw location, step, provider error, and generated prose do not cross adapter boundaries unchecked.

### Key flows

#### Exploration tracking

```mermaid
sequenceDiagram
  participant P as Player
  participant UI as Flutter UI
  participant AC as ExplorationController
  participant PA as Permission/Tracking Adapter
  participant D as Exploration Domain
  participant DB as Local Database

  P->>UI: Starts session
  UI->>AC: startSession()
  AC->>DB: Read consent, Tracking_State
  AC->>PA: Verify required permissions/capability
  alt requirements met
    AC->>UI: Display safety reminder
    AC->>D: Create active session
    AC->>DB: Persist Tracking_State
    AC->>PA: Start platform tracking
    PA-->>AC: Normalized location readings
    AC->>D: Apply reading
    D-->>AC: State transition + events
    AC->>DB: Atomically persist state and events
  else missing or revoked permission
    AC->>UI: Explain why session cannot start/end
    AC->>DB: Persist ended session when active
  end
```

#### Remote weather and quest synchronization

```mermaid
sequenceDiagram
  participant W as Weather/Quest Controller
  participant DB as Local Database
  participant N as Network Adapter
  participant G as Firebase Gateway
  participant V as Vertex AI

  W->>DB: Claim uniquely identified Pending_Sync
  W->>N: Send request with 15-second deadline
  alt weather request
    N-->>W: Normalized weather or failure
  else quest request
    N->>G: Sanitized Quest_Context
    G->>V: Candidate quest request
    V-->>G: Candidate content
    G-->>N: Validated payload or rejection
    N-->>W: Payload or failure
  end
  alt success
    W->>DB: Atomically update cache and remove Pending_Sync
  else offline, timeout, or remote failure
    W->>DB: Preserve/create one Pending_Sync
    W-->>W: Apply cached or required fallback
  end
```

### Lifecycle and background behavior

- On Android, the tracking adapter starts the Foreground_Tracking_Service after a session starts and stops it immediately when the session ends. Its persistent notification identifies active tracking. Optional background location defaults to off and has a separate Player control after foreground permission. On Android 11 and later the control launches application-details settings rather than combining permission prompts. Flutter re-evaluates capability when the app resumes and shows only an available or unavailable state; denial or revocation never mutates stored tracking data.
- On iOS, the adapter starts the configured background location source only while an active session exists and reports capability changes to the controller.
- A `BackgroundCapabilityMonitor` reevaluates permissions and operating-system capability. Loss ends neither local state nor prior work; it preserves `Tracking_State` and posts an explicit interruption event for the UI.
- A `LocalMidnightScheduler` requests a local daily evaluation. The worker derives the preceding local date at execution and uses a date-unique record, making delayed or repeated invocations safe.
- A `WeatherRefreshScheduler` triggers at launch when connected and after 21,600 seconds from the last successful fetch. System scheduling can delay an invocation; the controller checks the persisted successful-fetch time before issuing the request.

## Components and Interfaces

| Component | Responsibility | Interfaces |
| --- | --- | --- |
| Riverpod composition root | Provides a singleton Isar instance, repositories, platform/remote ports, controllers, clocks, and configuration. Production adapters are overridden by fakes in tests. | `Provider`, `StreamProvider`, overrides |
| Feature StateNotifiers | Convert controller results and Isar repository streams into immutable, narrowly scoped view states; never implement domain rules or mutate Isar directly. | `StateNotifierProvider<ExplorationStateNotifier, ExplorationViewState>` and equivalent weather, quest, ledger, judgment, consent, privacy providers |
| IsarGameStore | Maps aggregates and records to Isar collections; performs atomic multi-collection writes and exposes post-commit watch streams. | `read`, `watch`, `writeTxn` |
| `ConsentController` | Presents disclosures, records local sharing decision, requests permissions only after consent. | `recordSharingDecision`, `requestSessionPermissions` |
| `ExplorationController` | Starts/ends sessions; receives normalized locations and records player-confirmed activities. | `startSession`, `endSession`, `onLocation`, `recordSteps`, `recordExercise`, `onPermissionChanged` |
| `ExplorationReducer` | Applies GPS, player-recorded step, and exercise rules exactly once. | `applyLocation`, `recordSteps`, `recordExercise` |
| `JourneyPolicy` | Converts increments and advances stages without carrying progress into the next stage. | `awardDistance`, `awardSteps`, `awardExercise`, `advanceStages` |
| `WeatherController` | Uses fresh data or cached temperature/precipitation with the same modifier policy, and uses fallback when neither is valid; schedules retry work. | `refreshWeather`, `resolveWeatherState`, `onConnectivityRestored` |
| `WeatherPolicy` | Maps normalized weather to exactly one modifier. | `deriveModifier` |
| `QuestController` | Builds safe context, accepts/falls back from quests, persists choice before reward application. | `requestQuest`, `selectChoice`, `restoreQuest` |
| `QuestPayloadValidator` | Enforces all required JSON field types and bounds before rendering. | `validateCandidate` |
| `ScarabLedger` | Appends credits/debits atomically, derives balance, prevents insufficient-funds changes. | `grant`, `purchase`, `tithe`, `balance` |
| `JudgmentController` | Runs daily evaluation and performs one atomic Anubis reset when three weights are reached. | `evaluateLocalDate`, `issueJudgment` |
| `PrivacyController` | Confirms, scopes, transmits, and deletes sensitive records. | `prepareShare`, `confirmShare`, `deleteSelectedData` |
| `SyncCoordinator` | Persists unique work, claims it, and retries each pending request once when connectivity returns. | `enqueueOnce`, `retryRestoredWork` |
| `AccessibilityPresenter` | Supplies semantic labels/state and motion-safe presentation models. | `buildSemantics`, `transitionPolicy` |

### Port contracts

```dart
abstract interface class TrackingPlatformPort {
  Future<TrackingCapability> evaluateCapability();
  Future<TrackingCapability> requestRequiredSessionPermissions();
  Future<BackgroundTrackingPermissionRequestResult>
      requestBackgroundTrackingPermission();
  Stream<NormalizedLocationReading> locationReadings();
  Future<void> startActiveSessionTracking();
  Future<void> stopActiveSessionTracking();
}

abstract interface class WeatherPort {
  Future<WeatherResponse> fetchCurrentWeather(
    WeatherRequestLocation location, {
    required Duration timeout,
  });
}

abstract interface class QuestGatewayPort {
  Future<QuestGatewayResponse> generateQuest(
    QuestContext context, {
    required Duration timeout,
  });
}

abstract interface class GameStore {
  Future<T> writeTxn<T>(Future<T> Function() action);
  Stream<TrackingState?> watchTrackingState();
  Stream<ScarabBalanceView> watchScarabBalance();
}

final explorationStateProvider =
    StateNotifierProvider<ExplorationStateNotifier, ExplorationViewState>(
  (ref) => ExplorationStateNotifier(
    controller: ref.watch(explorationControllerProvider),
    stateStream: ref.watch(gameStoreProvider).watchTrackingState(),
  ),
);

class IsarGameStore implements GameStore {
  IsarGameStore(this._isar);
  final Isar _isar;

  @override
  Future<T> writeTxn<T>(Future<T> Function() action) => _isar.writeTxn(action);

  // Watch methods map Isar collection watches to immutable domain projections.
}
```

The application layer owns timeout, fallback, and persistence decisions. `WeatherPort` and `QuestGatewayPort` neither write data nor choose a gameplay fallback. `TrackingPlatformPort` publishes readings but cannot award progress.

### Domain transition rules

- `applyLocation` first rejects invalid readings and exact session duplicates. It discovers a cell only after these checks. The first valid reading becomes the anchor; later readings below 50 meters leave the anchor/progress unchanged; an increment of 50 meters or more awards conversion exactly once and replaces the anchor. When a distance, step, or exercise award completes the current stage, `JourneyPolicy` marks it complete, selects the next uncompleted stage, sets `Journey_Progress` to zero, and derives `Remaining_Journey_Progress` from the new stage requirement. It never carries excess progress into the next stage.
- `recordSteps` validates a positive whole-number amount, creates one activity, updates its local-date total, and awards active-session progress once. Non-positive values create no activity or progression.
- On permission revocation during an active session, `ExplorationController` atomically ends the session with the `permissionRevoked` reason and stops new readings. It retains every previously permitted raw reading and all already committed Territory_Cell discoveries, Journey_Progress awards, and Daily_Step_Total increments; it does not roll back or recompute them.
- `deriveModifier` evaluates precipitation first: `>= 2.0` is Seth_Storm; otherwise temperature `>= 32` is Ra_Heat; otherwise precipitation `> 0` is Hapi_Flood; otherwise Ma_at_Balance. `WeatherController` applies this same policy to a Fresh_Weather_Condition and to the temperature and precipitation stored in a valid Weather_Cache_Entry. This gives every normalized input exactly one result.
- A `WeatherCacheEntry` stores the normalized observation time, temperature in degrees Celsius, precipitation rate in millimeters per hour, the modifier derived from those two values, and the successful-fetch time. When it is valid, `WeatherController` reevaluates its stored temperature and precipitation with `deriveModifier`, rather than treating the cached modifier as an independent rule.
- Quest selection persists the selected choice identifier and a reward application identifier in the same transaction before reward application. The ledger refuses a previously applied reward identifier.
- The Scarab ledger derives balance from transactions. Purchase/tithe validation, debit append, and ownership/tithe creation occur in one transaction.
- The daily evaluator inserts a date-unique Heart_Weight only for a completed day below 500 steps. The judgment transaction records the three dates and resets only territory position, journey progress, and heart count, preserving territory discoveries and the ledger.
- While offline, `OfflineReadPolicy` exposes each journey, territory, quest, ledger, heart-weight, and judgment view only when its corresponding locally stored record is available. Missing local data yields an explicit unavailable state, never a fabricated or remotely fetched value.

## Data Models

All data remains on device unless a Player confirms a scoped transmission. Isar is opened only in the app-private documents directory, with Isar schemas generated from collection entities; access outside the app relies on the device platform’s data-protection facilities. The app uses parameterized Isar APIs and keeps provider credentials only in managed backend configuration or platform secure storage, never in an Isar collection, client binary, or logs. If product policy requires an additional at-rest encryption guarantee beyond operating-system protection, it must be supplied by a reviewed storage layer before release rather than assumed from Isar.

| Entity | Key fields | Constraints and relationships |
| --- | --- | --- |
| `ConsentRecord` | `shownAt`, `sharingDecision`, `sharingDecisionAt` | One active local record. A decision may be `allowed` or `declined`. |
| `ExplorationSession` | `id`, `status`, `startedAt`, `endedAt`, `endReason` | Player-started; `status` is active or ended. Only one active session. |
| `TrackingState` | `sessionId`, `territoryProgress`, `journeyStageId`, `journeyProgress`, `distanceAnchor`, `dailyStepTotalDate`, `dailyStepTotal` | Persisted for active/recent session recovery. |
| `ProcessedLocation` | `sessionId`, `timestamp`, `latitude`, `longitude`, `accuracyMeters`, `speedKph` | Unique `(sessionId, timestamp, latitude, longitude)` detects duplicates. Raw coordinates remain local. |
| `TerritoryDiscovery` | `cellId`, `discoveredAt` | Unique `cellId`; retained across judgment. |
| `JourneyStage` | `id`, `ordinal`, `requiredProgress` | Static configuration. `ordinal` is unique and requirements are positive. |
| `StepActivity` | `id`, `localDate`, `amount`, `createdAt` | Amount is positive; contributes once to its date total. |
| `ExerciseActivity` | `id`, `localDate`, `duration`, `progressAwarded` | Duration is positive. |
| `WeatherCacheEntry` | `observationTime`, `temperatureCelsius`, `precipitationMmPerHour`, `modifier`, `successfulFetchAt` | Stores a valid normalized weather observation plus the modifier derived from its stored temperature and precipitation; observation time is used in UI. |
| `QuestCacheEntry` | `id`, `quest`, `selectedChoiceId`, `rewardApplicationId`, `syncState` | `quest` is accepted payload or fallback. Selected choice references a known choice. |
| `ScarabTransaction` | `id`, `amount`, `reason`, `completedAt`, `idempotencyKey` | Nonzero whole amount; idempotency key unique. Sum is balance. |
| `HeartWeight` | `localDate`, `createdAt` | `localDate` is unique. |
| `AnubisJudgment` | `id`, `triggerDates`, `issuedAt` | Exactly three ordered unique dates; unique canonical date-set prevents duplicate cinematic. |
| `PendingSync` | `id`, `kind`, `deduplicationKey`, `requestBody`, `createdAt`, `attemptState` | Unique `(kind, deduplicationKey)` means one pending request. Request body excludes prohibited data. |
| `PrivacyAuditRecord` | `id`, `eventType`, `categorySet`, `recipient`, `purpose`, `completedAt` | Records scope and outcome; never copies sensitive payloads or provider credentials. |

### Isar collection and transaction mapping

Each persisted entity maps to an Isar `@collection` with a generated schema. Isar numeric ids are storage identifiers; externally meaningful ids such as session, quest, transaction, and pending-sync IDs remain immutable strings and receive unique indexes. Composite logical uniqueness that Isar cannot express directly is enforced by an indexed canonical key: `ProcessedLocation` uses `sessionId|timestamp|latitude|longitude`, `HeartWeight` uses `localDate`, `AnubisJudgment` uses its sorted trigger-date set, and `PendingSync` uses `kind|deduplicationKey`.

`IsarGameStore.writeTxn` writes the aggregate snapshot, append-only activity/ledger records, and idempotency record together. For example, recording a player-entered step count persists `TrackingState` and `StepActivity` in one transaction; selecting a quest choice persists `SelectedChoice_State`, reward-application key, and `ScarabTransaction` in one transaction; issuing judgment writes its date-set record and all reset state together. Every command checks its unique key inside the same transaction before applying its effect. Repository watch streams emit mapped immutable domain state only after the transaction commits.

### Value objects and validation

```dart
class ValidLocationSample {
  final DateTime timestamp;
  final double latitude;       // -90 through 90
  final double longitude;      // -180 through 180
  final double accuracyMeters; // 0 through 50
  final double speedKph;       // 0 through 20
}

class GeneratedQuestPayload {
  final String title;                 // 1..120 characters
  final String narrative;             // 1..2000 characters
  final List<QuestChoice> choices;    // 2..4
  final Map<String, int> rewards;     // 1..1000 each
  final double rewardMultiplier;      // 0.1..5.0
  final String contentVersion;        // nonempty
  final WeatherModifier modifier;
}
```

`QuestPayloadValidator` parses JSON into a temporary representation, requires every field, validates bounds and cross-references (one nonempty objective/reward per choice), checks the modifier identifier, and applies `ContentSafetyRules`. It only creates `GeneratedQuestPayload` after all checks pass. Rejection telemetry stores a reason code and request correlation identifier, never generated narrative prose.

`GeneralizedLocationContext` is calculated locally by deterministic grid quantization from a current permitted coordinate. The outbound value is an opaque 1-kilometer cell identifier, never latitude/longitude. `WeatherRequestLocation` is intentionally separate and may contain the minimal current or last stored coordinate needed by the weather request.


## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system-essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

Testing with generated inputs applies to the pure reducers, validators, payload encoders, ledger, scheduler state transitions, and calculation policies. It does not apply to operating-system permissions, background execution, visual rendering, device performance, or remote-service behavior; those use unit, widget, integration, and device tests described below.

### Consolidation review

The prework identified adjacent rules that describe one state transition and consolidates them here to avoid testing the same invariant twice. GPS eligibility and anchor replacement are combined; duplicate and invalid reading preservation are combined; manual-step validation and exact-once persistence are covered by two properties. Stage completion and zero-progress reset are combined. Fresh and cached weather use one exhaustive, mutually exclusive mapping property. Ledger insufficiency, pending-sync deduplication, successful completion, and retry failure each remain separate because each protects a distinct atomicity or recovery guarantee. UI, platform, and remote-service classifications do not become correctness properties.

### Property 1: Valid initial location discovers and anchors without progress

For any active session without a distance anchor and any valid, non-duplicate location sample in an undiscovered territory cell, applying the sample discovers that cell, sets it as the distance anchor, and leaves journey progress unchanged.

**Validates: Requirements 2.1, 2.2**

### Property 2: Eligible GPS distance awards once and advances the anchor

For any active session with a distance anchor and any later, non-duplicate valid location sample at least 50 meters away, applying the sample adds exactly one configured distance conversion, preserves the required stage-transition behavior, and replaces the anchor with the later sample.

**Validates: Requirements 2.3, 2.4**

### Property 3: Short GPS movement preserves progress and anchor

For any active session with a distance anchor and any later, non-duplicate valid location sample less than 50 meters away, applying the sample leaves journey progress and the distance anchor unchanged.

**Validates: Requirements 2.5**

### Property 4: Rejected GPS readings are state preserving

For any exploration state, applying either a duplicate valid location sample or a location reading that fails validity bounds leaves territory discovery, journey progress, and the distance anchor unchanged.

**Validates: Requirements 2.8, 2.9**

### Property 5: Stage completion resets progress and derives remaining progress

For any ordered journey-stage configuration and any progress award that meets or exceeds a current stage requirement, the transition marks that stage complete, selects the next uncompleted stage, sets Journey_Progress to zero without carrying any excess progress forward, and sets Remaining_Journey_Progress to the configured requirement of the new current stage.

**Validates: Requirements 2.6, 2.7**

### Property 6: Non-positive manual step entries create no activity
For any tracking state and zero or negative player-entered step count, the transition creates no Step_Activity and leaves the daily total and journey progress unchanged.
**Validates: Requirements 3.4**
### Property 7: Positive manual step entries record their amount once
For any positive player-entered step count during an active session, recording the count creates exactly one Step_Activity with that amount, adds that exact amount once to the appropriate local-day total, and awards the configured step progress once.
**Validates: Requirements 3.1, 3.2, 3.3**

### Property 8: Valid exercise earns configured progress

For any Exercise_Activity with a positive duration and any valid exercise conversion configuration, recording the activity awards exactly the configured journey progress for that activity.

**Validates: Requirements 3.7**

### Property 9: Fresh weather cache retains measurements and clears unavailable state

For any normalized weather response whose observation time is within the required freshness window, accepting it stores an equivalent Weather_Cache_Entry containing the observation time, temperature, precipitation rate, modifier derived from those values, and successful-fetch time, and clears Weather_Unavailable.

**Validates: Requirements 4.3**

### Property 10: Fresh and cached weather modifier mapping is exhaustive and exclusive

For any normalized temperature and precipitation rate, and for either a Fresh_Weather_Condition or valid Weather_Cache_Entry containing those values, the weather policy yields exactly one identical modifier: Seth_Storm when precipitation is at least 2.0, Ra_Heat when precipitation is lower and temperature is at least 32, Hapi_Flood when temperature is lower than 32 and precipitation is between zero and 2.0, and Ma_at_Balance when precipitation is zero and temperature is lower than 32; resolving a valid cache also clears Weather_Unavailable.

**Validates: Requirements 4.4, 4.5, 4.6, 4.7, 4.8, 4.9**

### Property 11: Weather restrictions affect quest selection and reward correctly

For any candidate quest set, Seth_Storm or Ra_Heat allows only quests without an outdoor Physical_Activity objective; for any valid Hapi_Flood next-quest reward calculation, the result includes the configured Hapi_Flood Scarab bonus exactly once.

**Validates: Requirements 4.10, 4.11**

### Property 12: Quest context is an exact safe projection

For any permitted location, Weather_Modifier, and required gameplay state, creating a quest context yields the locally derived generalized location cell, current modifier, and required state values without a latitude, longitude, activity reading, or direct Player identifier.

**Validates: Requirements 5.1, 8.8, 8.9, 8.10**

### Property 13: Quest payload validation accepts exactly the contract

For any candidate JSON value, the quest validator accepts it if and only if it is an object containing every required Generated_Quest_Payload field with the required type, character/list/numeric bounds, choice objective/reward relationships, recognized weather modifier, nonempty content version, and permitted content safety classification.

**Validates: Requirements 5.4, 5.5, 5.9**

### Property 14: Accepted quest presentation preserves contract data

For any accepted Generated_Quest_Payload, the generated quest presentation model contains the payload title, narrative, complete choice set, objectives, rewards, reward multiplier, content version, and weather modifier identifier without alteration.

**Validates: Requirements 5.6**

### Property 15: Unknown quest choices leave quest state unchanged

For any accepted quest and any choice identifier absent from its choice set, selection leaves the quest objective, rewards, and Selected_Choice_State unchanged.

**Validates: Requirements 5.11**

### Property 16: Scarab balance is the signed transaction sum

For any finite sequence of valid Scarab_Transactions, the derived Player Scarab balance equals the arithmetic sum of their nonzero signed amounts.

**Validates: Requirements 6.1**

### Property 17: Reward grants produce a complete positive ledger entry

For any Valid_Scarab_Amount, nonempty reason, and completion time, granting a reward appends exactly one positive Scarab_Transaction with that amount, reason, and time.

**Validates: Requirements 6.2**

### Property 18: Sufficient purchases and tithes commit atomically

For any ledger balance sufficient for a valid Reward_Catalog_Item price or confirmed Valid_Scarab_Amount tithe, completion creates exactly one matching negative transaction and applies the corresponding ownership or tithe result with no observable partial state.

**Validates: Requirements 6.3, 6.5**

### Property 19: Insufficient funds never mutate the Scarab ledger

For any nonnegative balance lower than a requested catalog price or valid tithe amount, attempting the confirmed transaction leaves the balance and associated ownership/tithe state unchanged and returns a not-completed outcome.

**Validates: Requirements 6.6, 6.7**

### Property 20: Low-step daily evaluation is date-idempotent

For any completed local date with a Daily_Step_Total below 500, evaluating the date creates one Heart_Weight only if it is absent; repeated evaluations preserve the existing Heart_Weight_Count and judgment-date state.

**Validates: Requirements 7.2, 7.3, 7.4**

### Property 21: Sufficient daily steps never create a heart weight

For any completed local date whose Daily_Step_Total is at least 500, evaluating the date creates no Heart_Weight.

**Validates: Requirements 7.5**

### Property 22: The third heart weight causes one complete judgment reset

For any state where three unique triggering Heart_Weight dates reach the judgment threshold and no judgment exists for that date set, issuing the judgment records exactly those dates once, sets Territory_Progress to the nearest outpost using lexicographically lowest identifier as a distance tie-breaker, sets Journey_Progress and Heart_Weight_Count to zero, and preserves discovered territory cells and Scarab balance.

**Validates: Requirements 7.6, 7.7, 7.8, 7.9, 7.10**

### Property 23: Confirmed sensitive sharing is exactly scoped

For any locally stored sensitive category set and any Player-confirmed category subset, the external-sharing request contains exactly the confirmed categories and the local Sharing_Decision is allowed.

**Validates: Requirements 8.3**

### Property 24: Selected sensitive-data deletion is set-exact

For any set of locally stored sensitive records and any selected subset, confirming deletion removes exactly the selected records, preserves every unselected record, and produces a completed-deletion result.

**Validates: Requirements 8.5**

### Property 25: Weather request encoding is minimal

For any Weather_Request_Location and arbitrary associated activity or direct identity data, an encoded weather request contains only the coordinates needed by the weather endpoint and contains no activity reading or Player-identifying field.

**Validates: Requirements 8.6, 8.7**

### Property 26: Offline request enqueueing deduplicates by request

For any equivalent weather or quest request attempted one or more times while offline, enqueueing produces exactly one Pending_Sync for its kind and deduplication key.

**Validates: Requirements 9.5, 9.6**

### Property 27: Connectivity restoration attempts each pending request once

For any collection of uniquely identified Pending_Sync records, one connectivity-restored processing pass invokes exactly one retry for each persisted record.

**Validates: Requirements 9.7**

### Property 28: Successful synchronization atomically replaces pending work with cache

For any pending weather or quest request and its valid successful result, completion updates the associated cache entry and removes that same Pending_Sync within one transaction.

**Validates: Requirements 9.8**

### Property 29: Failed retries retain one same pending request

For any Pending_Sync and failure result during its retry, handling the failure preserves the same persisted work record and does not create another Pending_Sync for it.

**Validates: Requirements 9.9**

### Property 30: Remote failures select safe, deduplicated local outcomes

For any timeout, offline state, or error response from a weather request, the outcome is Ma_at_Balance with Weather_Unavailable and one pending weather request; for any such quest failure, the outcome is a Quest_Fallback with one pending quest request.

**Validates: Requirements 10.2, 10.3**

### Property 31: User-visible remote failures do not leak internals

For any provider credential, internal error-detail string, and remote failure type, the Player-facing error identifies the affected weather or quest feature while excluding those credentials and internal details.

**Validates: Requirements 10.4**

### Property 32: Background-capability loss preserves tracking state

For any valid persisted Tracking_State during an active session, receiving a transition to unavailable background tracking preserves all state recorded before the interruption.

**Validates: Requirements 11.4**

### Property 33: Permission revocation preserves committed tracking data and effects

For any active Exploration_Session with permitted readings and their committed Territory_Cell discoveries, Journey_Progress awards, and Daily_Step_Total increments, revoking a required permission ends the session while retaining every such reading and effect unchanged.

**Validates: Requirements 1.6, 1.7**

### Property 34: Offline views expose exactly available local data

For any offline state and any combination of locally stored journey progress, territory cells, quests, Scarab balance, heart weights, and Anubis judgments, the view policy exposes every available record and returns an unavailable state for every absent record without attempting remote retrieval or creating substitute data.

**Validates: Requirements 9.3**

### Property 35: Restored quest selection is reward-idempotent

For any accepted Quest_Cache_Entry containing a persisted selected choice and reward-application identifier, restoring the entry presents that selected choice and leaves the Scarab ledger and reward application state unchanged, including after repeated restoration.

**Validates: Requirements 5.8**

### Property 36: Quest rejection telemetry excludes rejected prose

For any rejected candidate quest, arbitrary narrative prose, rejection reason, and request correlation identifier, the stored diagnostic record contains the reason and correlation identifier but contains none of the rejected narrative prose.

**Validates: Requirements 5.10**

### Property 37: Invalid tithes create no ledger change

For any Scarab balance and any offered amount that is zero, negative, fractional, or otherwise not a Valid_Scarab_Amount, confirming the tithe creates no Scarab_Tithe, leaves the balance unchanged, and returns a not-completed result.

**Validates: Requirements 6.8**

### Property 38: Offline tracking uses the same local progression rules

For any active offline exploration session and any sequence of permitted normalized GPS readings and player-recorded step activities, applying the sequence produces the same local Territory_Cell discoveries, Journey_Progress awards, and Daily_Step_Total increments as applying that sequence while connected, without requiring a remote request.

**Validates: Requirements 9.1, 9.2**

## Error Handling

All errors become typed, user-safe outcomes. The presentation layer maps them to accessible feature-level messages; diagnostic records use reason codes and correlation IDs rather than secrets, raw provider payloads, or rejected prose.

| Condition | Detection and state change | Player-facing outcome |
| --- | --- | --- |
| Location permission unavailable before start | `TrackingPlatformPort.evaluateCapability` finds required permission missing. No session is created. | Explain which permission is needed and provide a settings route. |
| Permission revoked during a session | Capability monitor event atomically ends the session, stops new tracking, and persists `permissionRevoked` as the end reason without rolling back previously permitted readings or their committed discoveries, journey awards, and daily-step increments. | State that the session ended due to permission revocation. |
| Invalid or duplicate location | Location normalization or session uniqueness check fails. No discovery/progress/anchor mutation. | No disruptive alert; optional unobtrusive status when input remains unavailable. |
| Invalid manual step entry | Record steps rejects zero or negative counts without persisting activity or progress. | Prompt for a positive whole-number count. |
| Weather unavailable, timeout, or provider error | Deadline is 15 seconds; resolve a valid cache by applying the same temperature/precipitation threshold policy as fresh weather, otherwise use safe fallback. Persist one deduplicated request. | Show Ma_at_Balance and an accessible weather-unavailable status. |
| Quest malformed, unsafe, unavailable, timeout, or gateway error | Gateway/client validator rejects candidate; store reason code only, use fallback, preserve/create one pending work record for remote failures. | Present Quest_Fallback and identify quest service availability without internal details. |
| Duplicate reward/choice replay | Unique reward application idempotency key already exists. No new ledger entry. | Restore the selected choice and existing reward state. |
| Insufficient Scarabs/invalid tithe | Ledger validates balance and whole positive amount before transaction. No partial mutation. | Explain that the purchase or tithe was not completed. |
| Duplicate/delayed daily worker execution | Unique local-date Heart_Weight and canonical judgment-date-set constraints reject repeat effects. | Show existing daily/judgment state only. |
| Background capability loss | Adapter reports unavailable capability while preserving state and stops unavailable reading source. | Identify the interrupted location tracking capability. |
| Offline local data unavailable | OfflineReadPolicy finds no corresponding local record. It performs no remote retrieval and creates no substitute data. | Identify that the requested journey, quest, ledger, heart-weight, or judgment data is unavailable offline. |
| Local persistence failure | Database transaction rolls back and controller does not acknowledge state success. Queue a recoverable local error event. | Explain that progress could not be saved and retain the last committed state. |
| Corrupt cache/state | Repository schema validation rejects the corrupt record, quarantines it from use, and favors safe fallback. | Explain content is unavailable; never expose stored sensitive data. |

## Testing Strategy

### Test levels

- **Unit and StateNotifier tests** cover exact examples, branch boundaries, validation errors, user-safe messages, transaction ordering, fallback behavior, immutable view-state transitions, and notifier subscription disposal. They use fake clocks, ports, and an in-memory transactional store.
- **Property-based tests** cover the 38 properties above. Use the Dart package [`glados`](https://pub.dev/packages/glados) rather than implementing generators or shrinking. Each property test runs at least 100 iterations and has one test per numbered design property. Include a preceding comment in this form: `Feature: chronos-of-the-nile, Property N: <property text>`.
- **Widget and semantics tests** cover consent disclosure order/content, journey/weather/ledger/judgment presentation, control names/current state, 44-by-44 logical-pixel targets, safety reminder ordering, and reduced-motion non-animated transitions.
- **Isar repository integration tests** exercise generated schema mappings, unique canonical-key enforcement, `writeTxn` rollback, post-commit watch streams, app restart recovery, offline reads, cache promotion, pending-sync restoration, and sensitive-data deletion. Each test opens Isar in a disposable app-private test directory.
- **Gateway tests** run the callable function against Firebase emulators with a mocked Vertex client. They cover request shape, schema-constrained candidate generation, independent candidate validation, Content_Safety_Rules results, and rejection logs that omit candidate prose.
- **Platform integration tests** run on Android and iOS devices/emulators to exercise permission states, Android foreground service lifecycle/notification, platform background reading behavior, and interruption reporting.
- **Performance tests** execute the defined five-minute scripted release run on every versioned Mid_Range_Test_Device. CI records the percentage of frames at or below 16.67 ms and device-reported battery charge before/after; release acceptance requires at least 95 percent qualifying frames and no more than a two-percentage-point charge reduction.

### Essential example and boundary coverage

- Permission matrix: first run, grant all, deny each required permission, revoke mid-session while asserting every previously permitted reading and committed discovery/progress/daily-total effect remains intact, then end session.
- GPS edges: exactly 50 meters, just below it, accuracy 0/50 and outside bounds, speed 0/20 and outside bounds, exact duplicate identity.
- Journey-stage edges: exact threshold and awards far above the threshold; each transition must select the next stage, reset Journey_Progress to zero, and set Remaining_Journey_Progress to that stage's full requirement without overflow carry.
- Step edges: zero, negative, and positive whole-number entries, duplicate activity identity, local-date rollover, positive exercise duration.
- Weather edges: just before/exactly at/after 21,600 seconds; precipitation 0, just below 2.0, and 2.0; temperature just below 32 and 32; fresh observations and cached entries containing the same measurements must map identically; fresh/cache/missing states; 15-second deadline.
- Quest edges: each required field absent, min/max text/list/reward/multiplier values, bad types, unknown modifier, prohibited content, absent choice, selected-choice restoration.
- Ledger edges: zero/negative/fractional tithe, exact balance, one below required funds, repeated reward identifier, receipt contents.
- Daily judgment edges: 499/500 steps, repeated local worker delivery, third unique heart date, nearest-outpost distance tie, judgment restoration.
- Privacy edges: declined sharing, confirmed subset sharing, selected/unselected deletion, raw-coordinate/activity/direct-identifier exclusion from encoded payloads.
- Offline/recovery edges: each locally stored view type present and absent while offline, no cached quest, cached quest, repeated enqueue, one retry pass, success, repeated failure, and full app reconstruction before completion.

### Traceability and execution

Each test names the requirement clause and, when property-based, the design property number. Tests must not call actual Open-Meteo, Vertex AI, or production Firebase services. Device tests use isolated test projects/credentials and disposable local data. The automated suite runs unit, property, widget, repository, and emulator gateway tests on pull requests; scheduled device-lab runs execute platform/background and performance tests before release.
