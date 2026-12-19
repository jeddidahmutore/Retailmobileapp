# Retail Mobile App (project scaffold)

[![CI](https://github.com/jephtahmutore/Retailmobileapp/actions/workflows/ci.yml/badge.svg)](https://github.com/jephtahmutore/Retailmobileapp/actions/workflows/ci.yml)

This repository holds the starting configuration of a Flutter retail app, created under the working name `firefire`. Only the project files were uploaded: there is no `lib/` folder, no screens and no tests yet, so the app cannot be built or run from this repository in its current state.

## What is here

| File | What it sets up |
| --- | --- |
| `pubspec.yaml` | Flutter project `firefire` with Firebase Core, Cloud Firestore, GetX (state management and routing) and dropdown_button2, plus json_serializable and build_runner for model code generation |
| `firebase.json` | FlutterFire registration of the app with the Firebase project `firefire-9bb20` for Android, iOS, macOS, web and Windows |
| `analysis_options.yaml` | Recommended Flutter lints |
| `pubspec.lock` | Locked dependency versions |

The Firebase project `firefire-9bb20` is the same one used by the [footwear-appication-](https://github.com/jephtahmutore/footwear-appication-) client app, so the two repositories appear to be planned parts of the same shop system.

## Screenshots

None yet. There is no app code to render.

## Planned tech stack

* Flutter and Dart
* Firebase Core and Cloud Firestore
* GetX
* json_serializable with build_runner

## How to continue the project

```bash
git clone https://github.com/jephtahmutore/Retailmobileapp.git
cd Retailmobileapp
flutter pub get
```

Then add the app source under `lib/` (starting with `lib/main.dart`) and regenerate `lib/firebase_options.dart` with `flutterfire configure`.

## Continuous integration

`.github/workflows/ci.yml` checks that the dependencies resolve and that the project analyses cleanly. Test, web build and screenshot steps should be added once app code is committed.

## Author

Jeddidah Mutore Jephtah, software engineer, Zimbabwe. [github.com/jephtahmutore](https://github.com/jephtahmutore)

## License

MIT. See [LICENSE](LICENSE).
