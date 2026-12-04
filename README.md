# Chronos of the Nile client

This is the Flutter client foundation. It uses app-private Isar storage for game records and encrypts sensitive record payloads with AES-GCM keys held in platform secure storage. Provider credentials are never bundled into the client.

## Local setup

1. Install Flutter and a Dart SDK compatible with `pubspec.yaml`.
2. From this directory, run `flutter pub get`.
3. Generate Isar schemas: `dart run build_runner build --delete-conflicting-outputs`.
4. Run tests: `flutter test`.

Copy `.env.example` only for non-secret local settings. Remote provider credentials belong in Firebase/Google Cloud managed configuration.
