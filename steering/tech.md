# Technology

## Current repository stack

- The mobile client in `chronos_of_the_nile` uses Flutter and Dart 3.3+.
- It uses Riverpod/state_notifier, Isar local storage, AES-GCM through `cryptography`, and platform secure storage.
- The current remote boundary is Firebase Callable Functions in `firebase_gateway/functions`, written in TypeScript for Node.js 20. It uses Firebase Admin and Firebase Functions.
- The existing client is offline-first. Keep provider credentials out of the client and do not add API keys, service-account JSON, player identities, raw coordinates, or activity readings to the repository.

## Declared product architecture

- The intended product integrations are Flutter (frontend), Supabase (backend), Mapbox (maps), and OpenAI (AI).
- These integrations are not currently configured in this repository. Do not assume they exist or add direct client calls or credentials without an explicit implementation request.
- Keep provider integrations behind service or gateway boundaries. New features must not duplicate business logic, directly couple to provider APIs, or bypass services.

## Commands

Run Flutter commands from `chronos_of_the_nile`:

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
```

Run gateway commands from `firebase_gateway/functions`:

```powershell
npm20 install
npm20 test
```

Run the local Functions emulator from `firebase_gateway`:

```powershell
firebase emulators:start --only functions
```

After the emulator is ready, run `npm20 run test:emulator` from `firebase_gateway/functions`.
