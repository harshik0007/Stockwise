# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## StockWise local authentication

The Android app stores verified owners and their salted password hashes in the local SQLite file `stockwise.db`. Supabase Auth handles email codes for registration, email changes, and password recovery. Local login after registration works offline.

1. In your Supabase project, enable email sign-in and allow new email identities. Configure a sender for delivery to your users. In the Magic Link and Confirm Signup email templates, include `{{ .Token }}` and select six-digit email codes.
2. Copy `otp.example.json` to `otp.local.json` if the local file is missing. Fill in the HTTPS project URL and the **publishable** project key. Enter SMTP host, port, username, password, and authorized sender address in Supabase's custom SMTP settings. Only the two public values belong in the Flutter configuration.
3. From this directory, run `flutter pub get` and launch the Android app:

```sh
flutter run --dart-define-from-file=otp.local.json
```

Alternatively, open the Stockwise repository root in VS Code, select an Android device, and run the StockWise launch configuration. Fully stop and relaunch the app after editing the JSON file.

The email provider receives the address during verification. Passwords, shop profiles, and local records stay on the device. Configure email delivery before the first signup. A reset applies to an existing account on this installation.

### Chrome and Edge

From the repository root in VS Code, select **StockWise Web (Chrome)** and start debugging. Its setup task resolves the packages and installs the SQLite worker and WebAssembly file in `web/`. To run Edge from this Flutter project directory:

```sh
flutter pub get
dart run sqflite_common_ffi_web:setup
flutter run -d edge --web-port=7357 --dart-define-from-file=otp.local.json
```

Use the same browser profile and localhost port on subsequent runs to reopen the same database. Run the setup command before a standalone web build as well.
