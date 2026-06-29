# MyBill

MyBill is a minimal Flutter application scaffolded with a feature-first structure.

## Requirements

- Flutter 3.41 or newer
- Dart 3.11 or newer
- Android SDK for Android builds

## Project Structure

```text
lib/
  main.dart
  bootstrap.dart
  app/
    app.dart
    di.dart
    router.dart
    not_found_page.dart
  features/
    bills/
      ui/
        bills_page.dart
  ui/core/
    theme/
      app_theme.dart
test/
  app/
  features/
```

The app currently has one feature page, `BillsPage`, rendered at the root route.
Unknown routes render `NotFoundPage`.

## Development

Install dependencies:

```sh
flutter pub get
```

Run tests:

```sh
flutter test
```

Run static analysis:

```sh
flutter analyze
```

Run on an Android device or emulator:

```sh
flutter run -d <device-id>
```

## Android

The Android package id is:

```text
net.tragoedia.my_bill
```

Debug builds can be produced without extra signing configuration:

```sh
flutter build apk --debug
```

Release builds require a local `android/key.properties` file. Start from the template:

```sh
cp android/key.properties.example android/key.properties
```

Then fill in real signing values. `android/key.properties` and keystore files are ignored by git.

## Documentation

- Agent/project architecture rules: [AGENTS.md](AGENTS.md)
- App interfaces and contracts: [docs/interfaces.md](docs/interfaces.md)
