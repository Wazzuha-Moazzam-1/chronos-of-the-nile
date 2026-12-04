# Implementation Plan: Chronos of the Nile

## Overview

Implement the approved Flutter, offline-first game design in incremental layers: shared local state and adapters first; deterministic domain rules and their executable Dart property tests next; then platform, remote-service, privacy, presentation, and recovery wiring. Each implementation task produces code that is used by a subsequent controller, adapter, or UI integration task. Property tests use `glados`, run at least 100 generated cases, and include the design-required `Feature: chronos-of-the-nile, Property N: ...` comment.

## Tasks

- [x] 1. Establish the Flutter game foundation and local transactional data boundary
  - [x] 1.1 Create the Flutter application modules, Firebase gateway project, shared Dart domain types, encrypted device-local database schema, migrations, secure credential configuration, repository transaction API, and fake implementations for automated tests.
    - Define the entities, unique constraints, and at-rest data handling from the design, including sessions, tracking state, processed locations, discoveries, activities, weather/quest caches, ledger entries, heart weights, judgments, pending sync, consent, and privacy audit records.
    - Keep provider credentials outside source and keep raw sensitive data confined to local persistence.
    - _Requirements: 1.3, 2.8, 3.1, 4.3, 5.7, 6.1, 7.2, 8.1, 9.10_

- [x] 2. Implement consent, permission, and platform tracking lifecycle
  - [x] 2.1 Implement `ConsentController`, local sharing-decision persistence, permission disclosure/request sequencing, and start/end session guards.
    - Require the complete consent disclosure before an operating-system permission request, reject starts with missing permissions, and atomically end an active session with an explicit revoked-permission reason while retaining every permitted reading and every committed discovery, journey award, and daily-step increment recorded before revocation.
    - _Requirements: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7_
  - [x] 2.2 Implement Android and iOS `TrackingPlatformPort` adapters, `BackgroundCapabilityMonitor`, and session-scoped normalized location/step streams.
    - Start and stop the Android foreground tracking service with a system-visible notification; use configured iOS background sources only for an active session; preserve prior tracking state and report background-capability interruptions.
    - _Requirements: 11.1, 11.2, 11.3, 11.4, 11.5, 11.6_
  - [x] 2.3 Write controller and platform integration tests for first-run consent, permission denial, mid-session revocation, Android service lifecycle, iOS capability reporting, and session-end stream shutdown.
    - Use fakes/emulators rather than production platform services.
    - _Requirements: 1.1, 1.4, 1.5, 1.6, 1.7, 11.1, 11.2, 11.3, 11.5, 11.6_
  - [x] 2.4 Write the executable property-based test for **Property 33: Permission revocation preserves committed tracking data and effects** in its own Dart test file.
    - Generate active sessions containing permitted readings and committed territory discoveries, journey awards, and daily-step increments; verify revocation ends the session without changing any prior reading or effect.
    - **Validates: Requirements 1.6, 1.7**

  - [x] 2.5 Implement Android background-location opt-in, application-details settings handoff, resume capability re-evaluation, player-safe status, and automated foreground-gating/data-preservation coverage.
    - Keep background tracking disabled by default and separate from consent and foreground permission. On Android 11+, open application-details settings instead of requesting foreground and background permission together.
    - _Requirements: 11.9, 11.10, 11.11, 11.12, 11.13_

- [x] 3. Implement deterministic exploration, journey, step, and exercise rules
  - [x] 3.1 Implement `ExplorationReducer`, `JourneyPolicy`, territory-cell quantization, configured stage advancement, and controller transaction handling for normalized GPS, player-entered step counts, and exercise inputs.
    - Enforce location validity, duplicate identity, 50-meter anchoring, exactly-once conversion awards, stage completion that resets Journey_Progress to zero without carrying excess progress into the next stage, daily local-date step totals, positive whole-number validation, and positive-duration exercise progression.
    - _Requirements: 2.1, 2.2, 2.3, 2.4, 2.5, 2.6, 2.7, 2.8, 2.9, 2.10, 3.1, 3.2, 3.3, 3.4, 3.5, 3.6, 3.7, 9.1, 9.2, 9.3_
  - [x] 3.2 Write the executable property-based test for **Property 1: Valid initial location discovers and anchors without progress** in its own Dart test file.
    - Generate active sessions without anchors and valid, non-duplicate samples in undiscovered cells; run at least 100 cases.
    - **Validates: Requirements 2.1, 2.2**
  - [x] 3.3 Write the executable property-based test for **Property 2: Eligible GPS distance awards once and advances the anchor** in its own Dart test file.
    - **Validates: Requirements 2.3, 2.4**
  - [x] 3.4 Write the executable property-based test for **Property 3: Short GPS movement preserves progress and anchor** in its own Dart test file.
    - **Validates: Requirements 2.5**
  - [x] 3.5 Write the executable property-based test for **Property 4: Rejected GPS readings are state preserving** in its own Dart test file.
    - **Validates: Requirements 2.8, 2.9**
  - [x] 3.6 Write the executable property-based test for **Property 5: Stage completion resets progress and derives remaining progress** in its own Dart test file.
    - Generate awards at and above the stage requirement; verify the completed stage advances, Journey_Progress resets to zero with no overflow carry, and Remaining_Journey_Progress equals the next stage requirement.
    - **Validates: Requirements 2.6, 2.7**
  - [x] 3.7 Write the executable property-based test for **Property 6: Non-positive manual step entries create no activity** in its own Dart test file.
    - **Validates: Requirements 3.4**
  - [x] 3.8 Write the executable property-based test for **Property 7: Positive manual step entries record their amount once** in its own Dart test file.
    - **Validates: Requirements 3.1, 3.2, 3.3**
  - [x] 3.9 Write the executable property-based test for **Property 8: Valid exercise earns configured progress** in its own Dart test file.
    - **Validates: Requirements 3.7**
  - [x] 3.10 Write unit and repository integration tests for validity boundaries, exact 50-meter movement, journey display values, daily-date rollover, and persistence/recovery of local exploration state.
    - _Requirements: 2.9, 2.10, 3.3, 9.1, 9.2, 9.3, 9.10_

- [ ] 4. Checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

- [ ] 5. Implement weather refresh, caching, and modifier-driven quest constraints
  - [x] 5.1 Implement `WeatherPort`, provider-response normalization, `WeatherPolicy`, encrypted cache repository, 21,600-second refresh scheduler, and weather controller fallback behavior.
    - Apply the 15-second request deadline; validate observation freshness; store observation time, temperature, precipitation rate, derived modifier, and successful-fetch time in each cache entry; derive exactly one modifier by applying the same precipitation-first thresholds to fresh and cached measurements; show cache observation time; use Ma_at_Balance and Weather_Unavailable when neither fresh data nor valid cache exists.
    - _Requirements: 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7, 4.8, 4.9, 4.12, 4.13, 10.1, 10.2, 10.4_
  - [x] 5.2 Write the executable property-based test for **Property 9: Fresh weather cache retains measurements and clears unavailable state** in its own Dart test file.
    - Generate fresh normalized weather responses and verify the cache stores equivalent observation time, temperature, precipitation, derived modifier, and successful-fetch time while clearing Weather_Unavailable.
    - **Validates: Requirements 4.3**
  - [x] 5.3 Write the executable property-based test for **Property 10: Fresh and cached weather modifier mapping is exhaustive and exclusive** in its own Dart test file.
    - Generate normalized temperature and precipitation values for both fresh conditions and valid cache entries; verify both paths apply the same threshold result exactly once.
    - **Validates: Requirements 4.4, 4.5, 4.6, 4.7, 4.8, 4.9**
  - [ ] 5.4 Implement the weather-aware quest eligibility and Hapi_Flood next-reward bonus policy for use by quest selection and reward calculation.
    - Exclude outdoor Physical_Activity objectives under Seth_Storm and Ra_Heat, and add the configured Hapi_Flood bonus exactly once.
    - _Requirements: 4.10, 4.11_
  - [ ] 5.5 Write the executable property-based test for **Property 11: Weather restrictions affect quest selection and reward correctly** in its own Dart test file.
    - **Validates: Requirements 4.10, 4.11**
  - [ ] 5.6 Write unit tests for launch/interval scheduling, freshness boundaries, valid cache restoration, the 15-second deadline, provider errors, and player-safe weather failure messages.
    - _Requirements: 4.1, 4.2, 4.3, 4.4, 4.12, 4.13, 10.1, 10.2, 10.4_

- [ ] 6. Implement safe quest context, generation gateway, validation, and choice restoration
  - [x] 6.1 Implement device-local generalized 1-kilometer location context, sanitized quest request encoding, the Firebase callable Quest_Generation_Gateway, candidate acquisition, contract validation, content-safety filtering, and reason-code-only rejection logging.
    - Accept only complete, bounded payloads with valid choice/objective/reward relationships and a recognized modifier. Never retain rejected narrative prose or send precise locations, activity data, direct identifiers, or provider credentials.
    - _Requirements: 5.1, 5.2, 5.3, 5.4, 5.5, 5.9, 5.10, 8.8, 8.9, 8.10_
  - [x] 6.2 Implement `QuestController` cache/fallback handling, payload presentation mapping, selected-choice persistence-before-reward behavior, invalid-choice no-op behavior, and restart restoration.
    - _Requirements: 5.6, 5.7, 5.8, 5.11, 9.4, 10.1, 10.3, 10.4_
  - [-] 6.3 Write the executable property-based test for **Property 12: Quest context is an exact safe projection** in its own Dart test file.
    - **Validates: Requirements 5.1, 8.8, 8.9, 8.10**
  - [-] 6.4 Write the executable property-based test for **Property 13: Quest payload validation accepts exactly the contract** in its own Dart test file.
    - **Validates: Requirements 5.4, 5.5, 5.9**
  - [-] 6.5 Write the executable property-based test for **Property 14: Accepted quest presentation preserves contract data** in its own Dart test file.
    - **Validates: Requirements 5.6**
  - [-] 6.6 Write the executable property-based test for **Property 15: Unknown quest choices leave quest state unchanged** in its own Dart test file.
    - **Validates: Requirements 5.11**
  - [x] 6.7 Write gateway emulator and controller tests for malformed/unsafe candidates, field-boundary failures, fallback selection, selected-choice reward idempotency, and feature-level failures without internal details.
    - _Requirements: 5.3, 5.7, 5.8, 5.9, 5.10, 10.1, 10.3, 10.4_

- [ ] 7. Implement Scarab ledger transactions, purchases, and tithes
  - [x] 7.1 Implement `ScarabLedger` over the transactional repository, append-only idempotent rewards, balance derivation, atomic purchase ownership, atomic tithes, and player receipt view models.
    - Validate positive whole amounts and funds before mutation; preserve state and return not-completed results on invalid or insufficient requests.
    - _Requirements: 6.1, 6.2, 6.3, 6.4, 6.5, 6.6, 6.7, 6.8, 6.9_
  - [-] 7.2 Write the executable property-based test for **Property 16: Scarab balance is the signed transaction sum** in its own Dart test file.
    - **Validates: Requirements 6.1**
  - [-] 7.3 Write the executable property-based test for **Property 17: Reward grants produce a complete positive ledger entry** in its own Dart test file.
    - **Validates: Requirements 6.2**
  - [-] 7.4 Write the executable property-based test for **Property 18: Sufficient purchases and tithes commit atomically** in its own Dart test file.
    - **Validates: Requirements 6.3, 6.5**
  - [-] 7.5 Write the executable property-based test for **Property 19: Insufficient funds never mutate the Scarab ledger** in its own Dart test file.
    - **Validates: Requirements 6.6, 6.7**
  - [-] 7.6 Write unit and repository integration tests for invalid tithe amounts, exact-balance debit, duplicate idempotency keys, purchase receipts, and transaction history display.
    - _Requirements: 6.4, 6.8, 6.9_

- [ ] 8. Implement daily inactivity evaluation and Anubis judgment
  - [x] 8.1 Implement `LocalMidnightScheduler`, date-idempotent daily evaluation, nearest-outpost selection with lexicographic distance-tie resolution, atomic judgment issuance, and judgment restoration state.
    - Evaluate the preceding device-local date once, create only qualifying heart weights, issue exactly one judgment for three triggering dates, reset only the required progress values, and preserve discoveries and Scarabs.
    - _Requirements: 7.1, 7.2, 7.3, 7.4, 7.5, 7.6, 7.7, 7.8, 7.9, 7.10, 7.11_
  - [-] 8.2 Write the executable property-based test for **Property 20: Low-step daily evaluation is date-idempotent** in its own Dart test file.
    - **Validates: Requirements 7.2, 7.3, 7.4**
  - [-] 8.3 Write the executable property-based test for **Property 21: Sufficient daily steps never create a heart weight** in its own Dart test file.
    - **Validates: Requirements 7.5**
  - [-] 8.4 Write the executable property-based test for **Property 22: The third heart weight causes one complete judgment reset** in its own Dart test file.
    - **Validates: Requirements 7.6, 7.7, 7.8, 7.9, 7.10**
  - [-] 8.5 Write scheduler and repository tests for delayed/repeated midnight runs, 499/500 boundaries, three-date display restoration, and nearest-outpost distance ties.
    - _Requirements: 7.1, 7.3, 7.5, 7.11_

- [ ] 9. Implement privacy controls and narrowly scoped remote encoders
  - [x] 9.1 Implement `PrivacyController` confirmation models, selected-record local deletion, explicit sharing/backup transmission, local-default behavior, scoped privacy audit records, and weather request encoding.
    - Require a confirmation that names categories, recipient, and purpose. Transmit only confirmed categories, preserve unselected records, and omit activity/direct identity data from weather requests.
    - _Requirements: 8.1, 8.2, 8.3, 8.4, 8.5, 8.6, 8.7_
  - [-] 9.2 Write the executable property-based test for **Property 23: Confirmed sensitive sharing is exactly scoped** in its own Dart test file.
    - **Validates: Requirements 8.3**
  - [-] 9.3 Write the executable property-based test for **Property 24: Selected sensitive-data deletion is set-exact** in its own Dart test file.
    - **Validates: Requirements 8.5**
  - [-] 9.4 Write the executable property-based test for **Property 25: Weather request encoding is minimal** in its own Dart test file.
    - **Validates: Requirements 8.6, 8.7**
  - [-] 9.5 Write controller and repository tests for declined sharing, unconfirmed sharing prevention, confirmation content, local-default retention, deletion reporting, and generalized-location derivation.
    - _Requirements: 8.1, 8.2, 8.4, 8.5, 8.8_

- [ ] 10. Checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

- [ ] 11. Implement offline-first pending synchronization and safe remote recovery
  - [ ] 11.1 Implement `SyncCoordinator`, `OfflineReadPolicy`, unique pending-work enqueue/claim records, connectivity-restored retry processing, transactional cache promotion/removal, retry retention, application restart restoration, and remote-failure UI outcome models.
    - Retain one stable request per kind/deduplication key, retry each pending request once per restoration pass, preserve local progress, expose offline journey, territory, quest, ledger, heart-weight, and judgment data only when the respective local record is available, return an explicit unavailable state when it is absent, and select required weather/quest fallbacks on timeout, offline, or error.
    - _Requirements: 9.3, 9.5, 9.6, 9.7, 9.8, 9.9, 9.10, 10.1, 10.2, 10.3, 10.4_
  - [ ] 11.2 Write the executable property-based test for **Property 26: Offline request enqueueing deduplicates by request** in its own Dart test file.
    - **Validates: Requirements 9.5, 9.6**
  - [ ] 11.3 Write the executable property-based test for **Property 27: Connectivity restoration attempts each pending request once** in its own Dart test file.
    - **Validates: Requirements 9.7**
  - [ ] 11.4 Write the executable property-based test for **Property 28: Successful synchronization atomically replaces pending work with cache** in its own Dart test file.
    - **Validates: Requirements 9.8**
  - [ ] 11.5 Write the executable property-based test for **Property 29: Failed retries retain one same pending request** in its own Dart test file.
    - **Validates: Requirements 9.9**
  - [ ] 11.6 Write the executable property-based test for **Property 30: Remote failures select safe, deduplicated local outcomes** in its own Dart test file.
    - **Validates: Requirements 10.2, 10.3**
  - [ ] 11.7 Write the executable property-based test for **Property 31: User-visible remote failures do not leak internals** in its own Dart test file.
    - **Validates: Requirements 10.4**
  - [x] 11.8 Write restart, conditional offline-read, timeout, cache/fallback, retry, and transaction-rollback integration tests with fake network ports.
    - Verify each offline view exposes the corresponding locally stored record when present and reports it unavailable without remote retrieval or fabricated data when absent.
    - _Requirements: 9.1, 9.3, 9.4, 9.10, 10.1, 10.2, 10.3_
  - [ ] 11.9 Write the executable property-based test for **Property 34: Offline views expose exactly available local data** in its own Dart test file.
    - Generate combinations of present and absent locally stored journey, territory, quest, ledger, heart-weight, and judgment data; verify the policy exposes present records and returns unavailable for absent records without remote retrieval or substitute data.
    - **Validates: Requirements 9.3**

- [ ] 12. Implement accessible, safe, and state-driven Flutter presentation
  - [ ] 12.1 Implement presentation controllers and Flutter screens for consent, safety reminder, exploration status/map semantics, journey progress, weather/cache state, quests/choice outcomes, Scarab ledger, privacy controls, background interruption, and Anubis judgment.
    - Render only committed application state, display journey stage/completed/remaining progress and weather observation time, and show feature-level service failure messages.
    - _Requirements: 2.10, 4.13, 6.4, 6.9, 7.11, 10.4, 11.5, 12.1_
  - [ ] 12.2 Implement the accessibility presenter, semantic state labels, 44-by-44 logical-pixel control sizing, text alternatives, and reduced-motion transition policy including the Anubis transition.
    - _Requirements: 12.2, 12.3, 12.4, 12.5, 12.6_
  - [ ] 12.3 Write widget and semantics tests for the safety reminder appearing before initial tracking, interactive names/current state, text alternatives, touch targets, state presentation, and reduced-motion transitions.
    - _Requirements: 12.1, 12.2, 12.3, 12.4, 12.5, 12.6_
  - [ ] 12.4 Write the executable property-based test for **Property 32: Background-capability loss preserves tracking state** in its own Dart test file.
    - **Validates: Requirements 11.4**
  - [ ] 12.5 Add release-build rendering and battery-conscious implementation safeguards around map updates, stream subscriptions, animation reduction, and tracking lifecycle cleanup.
    - Keep the critical exploration path compatible with the specified mid-range-device frame-time and five-minute battery limits.
    - _Requirements: 11.7, 11.8_

- [ ] 13. Wire all controllers, adapters, schedulers, and persistence into the application lifecycle
  - [ ] 13.1 Compose production dependencies and application lifecycle handlers so consent gates tracking, normalized inputs invoke the reducers, local commits update presentation state, launch triggers eligible weather refresh, and connectivity restoration invokes one pending-sync pass.
    - Ensure closed/reopened applications restore local sessions, ledger, caches, judgments, and pending work without replaying applied rewards or completed remote work.
    - _Requirements: 1.3, 1.4, 1.7, 4.1, 5.8, 6.1, 7.11, 9.7, 9.8, 9.10, 11.1, 11.6_
  - [ ] 13.2 Write end-to-end automated integration tests using fake ports and Firebase emulators for consent-to-session tracking, offline exploration/restart/recovery, weather-to-quest constraints, quest-choice reward persistence, and judgment reset preservation.
    - Do not call production OpenWeatherMap, Vertex AI, or Firebase services.
    - _Requirements: 1.4, 2.3, 4.10, 5.7, 5.8, 6.2, 7.6, 9.1, 9.7, 9.10_

- [ ] 14. Final checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

## Mystery Case Implementation (Requirements 13–16)

This section adds the Anubis Case Files loop as a parallel feature. It keeps the existing `GeneratedQuestPayload`, `QuestController`, `QuestCacheEntry`, and `generateQuest` callable contract unchanged. Case-specific data, validation, persistence, remote calls, and presentation use separate types and a distinct `generateMysteryCase` callable; only established shared primitives such as weather modifiers, safe generalized-location cells, `GameStore.writeTxn`, encrypted envelopes, and append-only Scarab transactions may be reused.

- [ ] 15. Implement the deterministic Mystery Case domain model and rules
  - [x] 15.1 Add only the shared case-facing state needed across features to `lib/domain/game_types.dart`.
    - Add `PendingSyncKind.case`, the monotonic accepted GPS-distance counter on `TrackingStateSnapshot`, and `GameSnapshot` fields for the optional active case, offered case cache, and closed-case metadata. Do not add case prose, coordinates, activity readings, or provider data to shared plaintext types.
    - _Requirements: 14.3, 14.4, 15.8, 16.3, 16.4, 16.11, 16.12_
  - [x] 15.2 Create `lib/domain/mystery_case.dart` with immutable case value objects and a strict case-candidate validator.
    - Define the four `CaseSource` values, bounded category and difficulty values, ordered `DiscoveryStep`, evidence, theories, final resolution, `CaseXpTier`, fixed XP amounts, Scarab reward configuration, `MysteryCase`, `ActiveCase`, resolved archive record, fallback, offered-cache entry, and rejection result containing only a reason code.
    - Require an exact candidate schema, 5–30 minute duration, 2–4 unique contiguous discovery steps, theory/evidence cross-references, exactly one valid correct theory, 1–1,000 whole Scarab rewards, a matching weather modifier, and thresholds of 100–1,000 whole meters.
    - _Requirements: 13.1, 13.2, 13.3, 14.1, 14.2, 14.6, 14.7, 15.1, 15.2, 15.3, 15.4, 16.6, 16.7, 16.8, 16.9_
  - [x] 15.3 Implement case-safe content rules, bounded personalization projection, and the whitelist-only case request encoder in `lib/domain/mystery_case.dart`.
    - Permit only Egyptian mythology and the assigned divine-source domain. Require generic, publicly accessible location wording, reject named destinations, raw coordinates, highways, rail tracks, private property, unsafe directions, non-Egyptian themes, and prohibited content. Reject outdoor steps for `sethStorm` and `raHeat`.
    - Project only source/category counts from the latest 10 closed cases, one difficulty in 1–3, and resolved/abandoned counts from the latest 20 closed cases. Encode only the existing safe quest-context fields plus this bounded personalization object; exclude case prose, identifiers, timestamps, precise locations, activity data, player identity, and credentials.
    - _Requirements: 13.2, 14.6, 14.7, 16.1, 16.2, 16.3, 16.4, 16.5, 16.6, 16.7, 16.8, 16.9_
  - [x] 15.4 Implement the pure `MysteryCaseReducer` in `lib/domain/mystery_case.dart`.
    - Enforce zero-or-one active case; capture the accepted-distance baseline at start; expose indoor steps immediately; gate each outdoor step on active-session accepted GPS distance minus its baseline; complete evidence only through `Investigate`; hide theories until all evidence exists; resolve only on the correct theory; and abandon without a resolution or completion reward.
    - Use deterministic case reward identities for each clue and completion. Award only 50, 100, 250, or 500 case XP as applicable, retain case-only XP, and never calculate or expose an account-wide XP total.
    - _Requirements: 13.4, 13.5, 13.6, 13.7, 13.8, 13.9, 14.3, 14.4, 14.5, 15.1, 15.2, 15.3, 15.4, 15.7, 15.9_
  - [x] 15.5 Update `ExplorationReducer` and `ExplorationController` only to persist accepted GPS-distance meters after existing active-session, validity, and duplicate checks.
    - Keep the numeric counter independent from `JourneyProgress`, step/exercise conversion, stage resets, raw coordinates, and destination selection. Do not move exploration rules into the case reducer.
    - _Requirements: 14.3, 14.4, 14.5, 16.10_

- [ ] 16. Add encrypted local case storage, archive metadata, and migration support
  - [x] 16.1 Extend `lib/data/game_store.dart` transaction and read APIs for the active case singleton, offered case cache, resolved archive, closed-case metadata projection, and case-aware pending-sync promotion.
    - Keep case reads and mutations behind `GameStore`/`GameStoreTransaction`; make the operations usable by application controllers without direct Isar dependencies.
    - _Requirements: 13.4, 13.5, 15.5, 15.6, 15.8, 15.9, 15.10, 16.3, 16.10, 16.11, 16.12_
  - [x] 16.2 Add annotated case entities in `lib/data/isar_entities.dart` and map them in `lib/data/isar_game_store.dart`.
    - Persist one fixed-key encrypted active-case envelope, encrypted offered-case/fallback cache entries, and encrypted resolved archive records. Index only the stable case ID and minimal non-sensitive closure metadata needed to sort and aggregate source, category, difficulty, closure kind, and closed time. Keep prose, evidence, theories, resolution, reward receipts, and pending request bodies in AES-GCM envelopes.
    - Register the new schemas, safely decode invalid/corrupt envelopes to player-safe unavailable/fallback results, and retain the existing quest-cache mapping and schema unchanged.
    - _Requirements: 13.4, 15.5, 15.6, 15.8, 15.9, 15.10, 16.3, 16.4, 16.9, 16.10, 16.11, 16.12_
  - [x] 16.3 Add a forward-only case migration in `lib/data/migration_runner.dart`, regenerate Isar output, and commit only generated schema output.
    - Introduce the collections without decrypting or rewriting unrelated historic records. Map absent new records to no active case, an empty archive, and a case fallback; never manufacture a case from `QuestCacheEntry` and never edit `isar_entities.g.dart` manually.
    - _Requirements: 15.8, 15.10, 16.3, 16.9, 16.10_

- [ ] 17. Implement the Mystery Case application controller and atomic command behavior
  - [x] 17.1 Add `lib/application/case_gateway_port.dart` and `lib/application/mystery_case_controller.dart` as case-specific application boundaries.
    - Keep `QuestGatewayPort` and `QuestController` unchanged. The controller owns request, restore, start, investigate, select-theory, resolve, abandon, and archive-read use cases, with player-safe result types that contain no rejected provider prose or internal details.
    - _Requirements: 13.4, 13.5, 13.6, 13.7, 13.8, 13.9, 15.7, 15.9, 15.10, 16.1, 16.9, 16.10_
  - [x] 17.2 Implement each mutable case command through one `GameStore.writeTxn` using a fresh active-case/tracking-state read.
    - Start only when no active case exists. Investigate recomputes the local distance gate, persists completed evidence and deterministic case XP/Scarab identities, and reuses the existing idempotent Scarab ledger append rather than duplicating ledger logic. Correct resolution atomically records the final resolution, completion rewards, archive record, closure metadata, and active-case removal. Abandon writes closure metadata and clears only the active case.
    - _Requirements: 13.4, 13.5, 13.6, 13.9, 14.3, 14.4, 14.5, 15.1, 15.2, 15.3, 15.4, 15.5, 15.6, 15.8, 15.9_
  - [x] 17.3 Wire the controller through `lib/application/app_composition.dart` and committed-change notifications.
    - Build the request context from existing safe quest-context values, current weather modifier, and the bounded local profile. Keep an offered result separate from the active case; a successful retry or new response must not auto-start or displace an active investigation.
    - _Requirements: 16.1, 16.2, 16.3, 16.4, 16.10, 16.11, 16.12_

- [ ] 18. Add case-file presentation state, controls, and lifecycle wiring
  - [x] 18.1 Extend `lib/presentation/presentation_ports.dart` and `lib/presentation/presentation_controller.dart` with narrow case projections and commands.
    - Add read/request/start/investigate/select-theory/confirm-abandon/archive operations. Load committed case state with the existing snapshot, weather, quest, and judgment views, while keeping raw persistence objects, profile aggregates, GPS data, and gateway payload details out of presentation state.
    - _Requirements: 13.4, 13.5, 13.6, 13.7, 13.8, 13.9, 14.3, 14.4, 14.5, 15.7, 15.10, 16.10_
  - [x] 18.2 Implement a dedicated case-file and archive interaction in `lib/presentation/chronos_app.dart`.
    - Render source, duration, ordered clue availability/completion, evidence, theory choices only after all evidence, final resolution for archived cases, case-only XP, and recorded Scarab rewards. Add an explicit abandonment confirmation that names the case and states that no resolution or completion reward will be granted. Preserve the legacy story-quest UI and actions.
    - _Requirements: 13.2, 13.3, 13.6, 13.7, 13.8, 13.9, 14.6, 15.7, 15.9, 15.10_
  - [ ] 18.3 Apply the existing accessibility conventions to every case control and state.
    - Provide semantic names and current state for Request case, Start case, Investigate, each theory, Abandon case, and Open case archive; retain at least 44-by-44 logical-pixel targets and reduced-motion non-animated evidence, resolution, and archive transitions. Case instructions must display only accepted generic public-area language and never resolve a route or destination.
    - _Requirements: 12.2, 12.3, 12.4, 12.5, 12.6, 14.6, 15.7_

- [ ] 19. Add the Flutter case gateway adapter and offline pending-sync recovery
  - [x] 19.1 Create a separate Firebase callable adapter in `lib/remote/` that implements `CaseGatewayPort` and calls `generateMysteryCase` with the caller-provided 15-second timeout.
    - Serialize only `CaseGenerationContext` through the strict case encoder. Reuse the existing callable client, timeout mapper, emulator configuration, and safe error mapping, but do not reuse the normal quest payload or request decoder.
    - _Requirements: 16.1, 16.2, 16.4, 16.5, 16.7_
  - [x] 19.2 Extend `lib/application/sync_coordinator.dart` and `lib/remote/pending_sync_remote_port.dart` with a distinct `PendingSyncKind.case` branch.
    - Decode the encrypted stored request body through an exact per-kind whitelist, recreate only safe case context, call the case gateway, independently validate a returned candidate, and return a typed offered-case promotion result. Retain existing weather and story-quest branches unchanged.
    - _Requirements: 16.2, 16.4, 16.7, 16.8, 16.11, 16.12_
  - [ ] 19.3 Implement new-case offline, timeout, callable-error, rejection, and retry behavior in `MysteryCaseController` and the transaction store.
    - Save or retain a `CaseFallback` plus exactly one encrypted canonical case pending request. On a successful retry, atomically replace the fallback with a validated offered case and remove that same pending row. On failure/rejection, retain the same row and fallback; preserve locally completable active cases without a network call.
    - _Requirements: 16.8, 16.9, 16.10, 16.11, 16.12_

- [ ] 20. Add the Firebase Mystery Case callable boundary and managed provider contract
  - [x] 20.1 Add `case_context.ts` in `firebase_gateway/functions/src/` with an exact safe parser for `CaseGenerationContext`.
    - Accept only generalized location cell, weather modifier, journey stage/progress, and the bounded personalization object. Reject extra fields, raw coordinates, activity readings, player identifiers, timestamps, case prose, invalid aggregates, and unsupported enum values before any provider invocation.
    - _Requirements: 16.1, 16.2, 16.3, 16.4, 16.5_
  - [x] 20.2 Add `case_payload.ts` with an independently strict `CaseCandidate` validator and case safety rules.
    - Validate exact keys, all type/range/cross-reference constraints, Egyptian source-domain content, duration, step ordering/count, theory correctness, weather match inputs, reward bounds, safe generic public-location language, outdoor-distance boundaries, and Seth/Ra outdoor-step rejection. Return rejection codes only, never candidate prose.
    - _Requirements: 13.1, 13.2, 13.3, 14.1, 14.2, 14.6, 14.7, 16.5, 16.6, 16.8_
  - [x] 20.3 Add `case_gateway.ts`, `vertex_case_candidate_provider.ts`, and callable registration in `firebase_gateway/functions/src/index.ts`.
    - Follow the thin-controller and managed-identity pattern of the existing quest gateway. The provider owns a versioned Egyptian case-generation instruction and JSON response schema. The gateway logs only opaque correlation ID plus rejection code, maps failures to player-safe callable errors, and never returns or logs rejected case prose or provider credentials.
    - _Requirements: 16.5, 16.6, 16.8, 16.9_

- [ ] 21. Add focused Mystery Case automated coverage
  - [ ] 21.1 Add Dart domain/property tests under `chronos_of_the_nile/test/domain/` for Properties 39–43.
    - Cover the one-active-case invariant; evidence/theory gating; 100/200/500/1,000-meter outdoor boundaries and monotonic distance availability; deterministic 50/100/250/500 XP awards; reward idempotency; archive round-trip; all four sources; Egyptian/source safety; named/coordinate/unsafe-location rejection; Seth/Ra outdoor rejection; exact safe request encoding; and 10/20-record personalization windows. Use `glados`, at least 100 iterations per property, and the required `Feature: chronos-of-the-nile, Property N: ...` comments.
    - _Requirements: 13.1, 13.2, 13.3, 13.4, 13.5, 13.6, 13.7, 13.8, 13.9, 14.1, 14.2, 14.3, 14.4, 14.5, 14.6, 14.7, 15.1, 15.2, 15.3, 15.4, 15.5, 15.6, 15.7, 15.8, 16.1, 16.2, 16.3, 16.4, 16.6, 16.7, 16.8, 16.9_
  - [ ] 21.2 Add Flutter application/data/remote integration tests under the matching `test/application/`, `test/data/`, and `test/remote/` directories.
    - Test encrypted active/cache/archive persistence, pre-case database migration, restart restoration, transaction rollback, no second active case, exact-once ledger reward reuse, abandonment without archive/completion reward, offline active-case completion, one pending case request, retry failure retention, and atomic retry promotion without auto-starting the offered case.
    - _Requirements: 13.4, 13.5, 13.9, 15.5, 15.6, 15.8, 15.9, 15.10, 16.10, 16.11, 16.12_
  - [ ] 21.3 Add widget and semantics tests under `chronos_of_the_nile/test/presentation/`.
    - Verify case lifecycle command wiring, ordered clue state descriptions, theory visibility gate, safe distance-gate feedback, abandonment confirmation, archive presentation, case-only XP display, control names/current states, 44-pixel targets, generic-location-only copy, and reduced-motion resolution/archive changes.
    - _Requirements: 12.2, 12.3, 12.4, 12.5, 12.6, 13.6, 13.7, 13.8, 14.3, 14.4, 14.5, 14.6, 15.7, 15.9, 15.10_
  - [ ] 21.4 Add TypeScript unit tests beside the new Firebase source files and emulator callable tests.
    - Use fake providers to test strict context parsing, candidate schema boundaries, each source domain, safe-location rejection, weather restrictions, provider instruction/JSON schema use, reason-code-only logs, safe callable error mapping, and accepted `generateMysteryCase` responses. Do not use production Firebase, Vertex AI, or provider credentials.
    - _Requirements: 13.1, 13.2, 13.3, 14.1, 14.2, 14.6, 14.7, 16.5, 16.6, 16.8, 16.9_
  - [ ] 21.5 Add the executable property-based test for **Property 44: Offline case completion and pending promotion** in its own Dart test file.
    - Verify locally eligible case transitions complete with connectivity unavailable, equivalent failed requests enqueue one case pending record, a successful retry atomically promotes its validated offered case and removes that record, and a failed retry retains it.
    - **Validates: Requirements 16.10, 16.11, 16.12**

- [ ] 22. Mystery Case test checkpoints
  - [ ] 22.1 After changing annotated Isar case entities or migrations, run `dart run build_runner build --delete-conflicting-outputs` from `chronos_of_the_nile`, inspect only the generated schema changes, and run `flutter test` from `chronos_of_the_nile`.
    - _Requirements: 15.8, 16.3_
  - [ ] 22.2 Before Flutter test execution, run `flutter pub get` from `chronos_of_the_nile`; then run the complete `flutter test` suite from the same directory after domain, data, application, remote, and presentation case work is integrated.
    - _Requirements: 13.1–13.9, 14.1–14.7, 15.1–15.10, 16.1–16.12_
  - [ ] 22.3 Before Firebase Function verification, run `npm20 install` and `npm20 test` from `firebase_gateway/functions`.
    - _Requirements: 16.5, 16.6, 16.8, 16.9_
  - [ ] 22.4 Start `firebase emulators:start --only functions` from `firebase_gateway`; once ready, run `npm20 run test:emulator` from `firebase_gateway/functions` to verify the case callable with emulator-only infrastructure.
    - _Requirements: 16.5, 16.6, 16.8, 16.9_
  - [ ] 22.5 Final Mystery Case checkpoint - Ensure all prescribed Flutter and gateway tests pass.
    - Run the checkpoint commands in order, confirm no production remote service was called, and ask the user if questions arise.

## Notes

- Tasks marked with `*` are optional verification work and can be skipped only for a constrained MVP. The required implementation tasks remain incremental and fully wired.
- Every property task maps to exactly one numbered correctness property in the approved design and must be implemented with `glados` in Dart, with at least 100 generated cases.
- Test tasks use fakes, emulators, and disposable local data. They must never call production OpenWeatherMap, Vertex AI, or Firebase services.
- The plan intentionally contains no deployment, manual user-acceptance, documentation, or operational performance-measurement task. Requirement 11 performance limits inform the implementation safeguards in task 12.5.

## Task Dependency Graph

```json
{
  "waves": [
    { "id": 0, "tasks": ["1.1"] },
    { "id": 1, "tasks": ["2.1", "2.2", "3.1", "5.1", "6.1", "7.1", "8.1", "9.1"] },
    { "id": 2, "tasks": ["2.3", "2.4", "3.2", "3.3", "3.4", "3.5", "3.6", "3.7", "3.8", "3.9", "3.10", "5.2", "5.3", "6.2", "6.3", "6.4", "6.5", "6.6", "7.2", "7.3", "7.4", "7.5", "7.6", "8.2", "8.3", "8.4", "8.5", "9.2", "9.3", "9.4", "9.5"] },
    { "id": 3, "tasks": ["4"] },
    { "id": 4, "tasks": ["5.4"] },
    { "id": 5, "tasks": ["5.5", "5.6", "6.7"] },
    { "id": 6, "tasks": ["10"] },
    { "id": 7, "tasks": ["11.1", "12.1", "12.2"] },
    { "id": 8, "tasks": ["11.2", "11.3", "11.4", "11.5", "11.6", "11.7", "11.8", "11.9", "12.3", "12.4", "12.5"] },
    { "id": 9, "tasks": ["13.1"] },
    { "id": 10, "tasks": ["13.2"] },
    { "id": 11, "tasks": ["14"] },
    { "id": 12, "tasks": ["15.1"] },
    { "id": 13, "tasks": ["15.2", "15.3"] },
    { "id": 14, "tasks": ["15.4", "15.5"] },
    { "id": 15, "tasks": ["16.1"] },
    { "id": 16, "tasks": ["16.2"] },
    { "id": 17, "tasks": ["16.3"] },
    { "id": 18, "tasks": ["17.1"] },
    { "id": 19, "tasks": ["17.2"] },
    { "id": 20, "tasks": ["17.3"] },
    { "id": 21, "tasks": ["18.1", "19.1", "20.1"] },
    { "id": 22, "tasks": ["18.2", "19.2", "20.2"] },
    { "id": 23, "tasks": ["18.3", "19.3", "20.3"] },
    { "id": 24, "tasks": ["21.1", "21.2", "21.3", "21.4", "21.5"] },
    { "id": 25, "tasks": ["22.1"] },
    { "id": 26, "tasks": ["22.2"] },
    { "id": 27, "tasks": ["22.3"] },
    { "id": 28, "tasks": ["22.4"] },
    { "id": 29, "tasks": ["22.5"] }
  ]
}
```
