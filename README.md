# Chronos of the Nile

> **Walk. Discover. Investigate. Build a theory. Solve the case.**

**Chronos of the Nile** is an offline-first Flutter fitness and exploration RPG for Android and iOS. Players become investigators in Anubis's service, turning consented movement into an Egyptian-mythology case file: travel to unlock discoveries, investigate clues, assemble a theory, and resolve a mystery.

The project treats player safety and privacy as gameplay requirements, not afterthoughts. Precise location and activity data stay on the device by default. Remote services receive only the minimum context required for weather and story generation.

## Inspiration & problem

Fitness apps can reduce movement to a number, while exploration games can forget that players are moving through real places with real safety and privacy constraints. Chronos of the Nile connects the two without asking players to trade away control of their location or activity data.

We wanted a game in which a walk has narrative purpose, but a player never needs to follow an unsafe route, disclose precise coordinates to an AI provider, or lose progress when connectivity disappears. Egyptian mythology gave the experience a strong narrative frame: Anubis, Thoth, Ra, and Set each shape a distinct kind of investigation.

## What it does

- Starts only player-controlled exploration sessions after clear consent and permission checks.
- Converts valid GPS distance, recorded steps, and exercise into journey progress while rejecting duplicate, inaccurate, or implausible readings.
- Runs an **Anubis Case Files** loop: discover evidence, investigate, choose a theory, and resolve Egyptian-mythology mysteries.
- Applies weather states such as **Seth Storm**, **Ra Heat**, **Hapi Flood**, and **Ma'at Balance** to narrative and activity choices.
- Keeps game state available offline with local persistence, encrypted sensitive record payloads, cache/fallback behavior, and idempotent recovery paths.
- Uses an append-only Scarab ledger for rewards, purchases, and offerings so game-currency changes remain explainable.
- Gives players explicit controls for consent, sharing, and selected sensitive-data deletion.

## How it is built

| Area | Approach |
| --- | --- |
| Client | Flutter and Dart 3.3+ for Android and iOS |
| State and UI | Riverpod and `StateNotifier` with immutable feature state |
| Game rules | Pure Dart reducers and policies, separated from widgets and hardware integrations |
| Local data | Isar, transactional writes, migrations, and AES-GCM protection for sensitive payloads |
| Device integration | Platform ports for tracking, permissions, and scheduling; Android foreground-service support for an active exploration session |
| Remote boundary | Firebase Callable Functions validate story/case candidates before the app accepts them; provider credentials stay outside the client |
| Weather | Open-Meteo current-weather adapter with normalized, bounded inputs and cached fallbacks |
| Verification | Focused unit, integration, widget, and property-based tests, with fakes for platform and remote dependencies |

The architecture deliberately follows this dependency direction:

```text
Flutter presentation → application controllers → domain rules
                                      ↓
                         storage / platform / remote ports
                                      ↓
                  Isar, Android/iOS APIs, weather, Firebase gateway
```

That separation lets the game test its movement, reward, privacy, and case rules without a live device, location feed, or provider account.

---

# How Kiro was used

Kiro was used as a **requirements-first development workspace**, rather than only as a code generator. The project uses Kiro artifacts to keep narrative constraints, privacy rules, architecture boundaries, task scope, and test expectations visible while features are implemented incrementally.

## Kiro workflow at a glance

| Kiro capability | How it was used | Why it mattered |
| --- | --- | --- |
| **Specs** | A requirements-first Kiro spec defines the glossary, user stories, acceptance criteria, technical design, correctness properties, and an implementation plan. | It turned a broad “fitness RPG” idea into testable behavior. Sensitive flows such as consent, permission revocation, offline recovery, safe location handling, and reward idempotency have explicit acceptance criteria instead of vague intent. |
| **Steering docs** | Product, structure, and technology steering documents constrain future work. | They keep generated and hand-written changes aligned with the Egyptian investigation theme, the clean Flutter layering, offline-first storage, and the rule that credentials and raw player data never enter the client repository. |
| **Task planning** | The Kiro task plan breaks the design into dependent, checkable slices: local data first, then tracking, deterministic progression, weather, gateway validation, privacy, recovery, cases, and presentation. | It avoids building UI around assumptions that later violate the data or safety model. Each task links back to the requirements it satisfies and identifies the appropriate test type. |
| **Agent hooks** | The workspace contains Kiro hooks for safety checks, migration checks, permission reviews, test reminders, README/task synchronization, and accessibility prompts. | Hooks demonstrate the intended development practice: attach repeatable review prompts to file-save or task-completion events so important checks are not left to memory. |
| **Vibe sessions and iterative implementation** | Kiro was used to reason through the domain model, port boundaries, validation rules, controller behavior, and tests in small, reviewable increments. | This let the project explore the product rapidly while retaining explicit constraints around device permissions, data minimization, and deterministic game rules. |

## Why the steering docs were important

The Kiro steering documents made the project’s non-negotiables available in every development context.

### Product steering

The product steering defines the Anubis Case Files tone and the core loop:

```text
Walk → Discover → Investigate → Build Theory → Solve Case → Gain XP
```

It also prevents narrative drift. New content must stay within Egyptian mythology, use the defined divine sources, place quests roughly 100 m to 1 km away with a 5–30 minute duration, and prioritize publicly accessible, safe locations. This gave Kiro a concrete creative boundary instead of asking it to infer the game’s tone from scattered code.

### Structure steering

The structure steering records where each concern belongs: pure rules in `lib/domain`, use cases and ports in `lib/application`, local persistence and encryption in `lib/data`, adapters in `lib/platform` and `lib/remote`, and UI state in `lib/presentation`. It also states the dependency direction and requires targeted tests alongside behavioral changes.

This matters because a location-driven game can become tightly coupled quickly. The steering rules keep a map widget, a location API, and a reward calculation from becoming one untestable feature.

### Technology steering

The technology steering fixes the actual stack and security boundary: Flutter/Dart, Riverpod, Isar, AES-GCM, secure storage, and a Firebase Functions gateway. It explicitly blocks direct client-side provider credentials, raw coordinate uploads for story generation, and assumptions about unconfigured services.

That guidance shaped a key strategic choice: the client computes a generalized 1 km location cell locally for generated content, while precise location remains on the device except for the minimal weather request.

## Why the Kiro specs were important

The Kiro spec is more than a feature list. It separates intent, design, and execution:

1. **Requirements** define terms such as `Exploration_Session`, `Valid_Location_Sample`, `Pending_Sync`, and `Case_Safety_Rules`, then attach observable acceptance criteria to them.
2. **Design** records architecture decisions and trade-offs, including local-first persistence, a Firebase gateway instead of direct AI access, transaction boundaries, and safe fallback behavior.
3. **Tasks** convert those decisions into an ordered implementation plan and pair risk-prone behaviors with property, unit, widget, integration, emulator, or device tests.

This was especially valuable for edge cases that are easy to miss during rapid prototyping:

- A revoked permission ends tracking but preserves already permitted, committed progress.
- Distance awards happen once, only for valid non-duplicate readings at least 50 meters from the anchor.
- A selected quest reward is persisted before it is applied, preventing duplicate rewards after a restart.
- Cached weather and fresh weather use the same mutually exclusive modifier policy.
- Unsafe, malformed, or overbroad generated case content falls back to a local, player-safe outcome.
- A judgment resets only the specified progress values while preserving discoveries and Scarabs.

The plan includes property-based test tasks for these invariants, using generated inputs rather than relying only on a few example cases.

## Hooks: what we learned and how we used them responsibly

The workspace hook set was treated as a workflow safety net, not as a substitute for review. Its prompts cover privacy, migrations, authorization, tests, task/README synchronization, and accessibility. The important lesson was that a hook is only effective when its trigger and matcher fit the repository.

Several existing hooks are aimed at Python/Django files from another workspace project, so they do **not** automatically run for this Flutter client. Rather than claiming coverage that does not exist, we used that mismatch as a concrete workflow check: Flutter-specific validation remains explicitly called out in Kiro steering and specs, and should be backed by Flutter-targeted hooks before relying on automation for client edits.

The `PostTaskExec` synchronization hook also needs its path updated to this project’s spec before it can automatically maintain this README and its task checklist. This is a deliberate, visible improvement opportunity, and it demonstrates why hooks need to be reviewed as part of the development strategy rather than copied unchanged.

## Kiro-driven decisions that changed the implementation

| Decision | Alternative considered | Why this project chose the current approach |
| --- | --- | --- |
| Keep gameplay rules in pure reducers | Put calculation logic in widgets or platform callbacks | Pure reducers support repeatable tests for distance, rewards, weather, and judgments without a device. |
| Store sensitive gameplay records locally by default | Send richer player data to a backend | Local-first storage reduces exposure and allows core play without a network connection. |
| Send a generalized cell to story generation | Send precise coordinates or activity history | A 1 km cell supplies local flavor without exposing raw coordinates or player identity. |
| Validate generated content at the gateway and client boundary | Render provider output directly | Generated narrative is untrusted. Schema, bounds, cross-reference, and safety checks protect the player experience. |
| Use explicit fallbacks and idempotency records | Assume the network is always available | Mobile connectivity and app lifecycles are unreliable; state must survive restarts and retries without double rewards. |

Kiro’s value here was not only speed. It helped preserve the reasoning behind those choices in artifacts that can be reviewed, challenged, and reused when the implementation changes.

---

## Challenges we addressed

### Making real-world movement safe

GPS data is noisy, permissions can change mid-session, and users should never be directed toward unsafe places. The design validates reading accuracy and speed, deduplicates samples, keeps sessions player-controlled, and uses generic public-location language for case steps. The narrative rules explicitly forbid highways, rail tracks, private property, and unsafe directions.

### Building for privacy without removing the magic

Location makes the game meaningful, but precise location is sensitive. The project keeps sensitive records on the device by default, uses secure local storage boundaries, separates weather coordinates from story context, and has a gateway boundary for provider-backed content. A player must confirm any sharing or backup scope.

### Keeping an offline game coherent

The design assumes a request may time out, a phone may restart, and the operating system may delay background work. Local state, transaction boundaries, cached weather/content, pending-sync records, and idempotency keys make the recovery path part of the product rather than a later patch.

## Accomplishments we are proud of

- A game concept with a clear, culturally focused story loop rather than generic fitness rewards.
- A privacy-first technical design that minimizes the data leaving the device.
- A clean port-and-adapter structure that separates game rules from Flutter widgets, storage, network providers, and device APIs.
- Detailed Kiro artifacts that tie implementation work and tests back to explicit requirements.
- A candid hook review that identifies which automations apply to Flutter and which need retargeting before they can be trusted.

## What we learned

A useful AI-assisted workflow needs durable context. Steering documents carry product and architecture decisions forward. Specs turn ambiguity into acceptance criteria. Hooks help enforce repeatable habits only when their triggers target the code that actually changes.

We also learned that offline-first and privacy-first choices are architectural choices. They influence data models, service boundaries, error handling, testing, and what the player can reasonably expect from the app. Designing those constraints early made the implementation plan clearer and made Kiro’s assistance more reliable.

## What is next

- Retarget the workspace hooks to Flutter/Dart paths and this spec so test, accessibility, and documentation checks run automatically for this client.
- Complete the remaining planned feature slices, including weather-aware quest eligibility, offline synchronization, full presentation flows, and end-to-end emulator coverage.
- Add device-level performance and battery validation for active exploration sessions.
- Add screenshots and a short demo video showing consent, an active case, the investigation flow, and offline recovery.
- Conduct a release security/privacy review before any production backend or provider credentials are configured.

## Local setup

### Prerequisites

- Flutter and a Dart SDK compatible with [`pubspec.yaml`](pubspec.yaml)
- Android Studio/Xcode as appropriate for the target platform

### Run the client

```bash
git clone https://github.com/Wazzuha-Moazzam-1/chronos-of-the-nile.git
cd chronos-of-the-nile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter run
```

Copy [`.env.example`](.env.example) only for non-secret local settings. Provider credentials belong in managed Firebase/Google Cloud configuration, platform secure storage, or another approved secret store. Never commit credentials, service-account JSON, raw player coordinates, activity readings, or player identities.

## Built with

- Flutter
- Dart
- Kiro
- Riverpod / StateNotifier
- Isar
- AES-GCM cryptography
- Firebase Callable Functions
- Open-Meteo
- Android and iOS platform APIs

## Repository

[github.com/Wazzuha-Moazzam-1/chronos-of-the-nile](https://github.com/Wazzuha-Moazzam-1/chronos-of-the-nile)

