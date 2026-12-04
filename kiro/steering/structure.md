# Project Structure

- `chronos_of_the_nile/` contains the Flutter client.
  - `lib/domain/` contains game types, policies, reducers, and pure game rules.
  - `lib/application/` coordinates use cases and defines ports for external capabilities.
  - `lib/data/` implements local persistence, encryption, schema migrations, and Isar entities. Do not edit generated `isar_entities.g.dart` directly.
  - `lib/remote/` implements application ports for remote services, including the Firebase quest gateway.
  - `lib/weather/` contains weather ports, caching, refresh scheduling, and controllers.
  - `lib/platform/` holds platform-specific ports and implementations.
  - `lib/presentation/` contains Flutter UI and presentation controllers.
  - `test/` mirrors the application areas. Add focused unit, widget, integration, or property tests alongside behavior changes.
- `firebase_gateway/` is the Firebase Functions boundary.
  - `functions/src/` contains the callable endpoint, quest context and payload validation, quest gateway logic, and provider adapters.
  - `firebase.json` configures the Functions emulator.
- `third_party/` contains vendored compatibility dependencies, including the local Isar generator override.
- `.kiro/steering/` contains repository-local instructions for AI assistants.

## Architecture rules

Follow the dependency direction: presentation/platform/remote/data implementations depend on application and domain abstractions; domain logic must remain independent of UI, storage, and network providers. Reuse the existing quest and story mechanisms. Route external calls through ports, service implementations, or the gateway rather than calling providers directly from features.
