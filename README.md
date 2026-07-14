# MIITGuide

Final year project for UniKL MIIT — an AR-based campus navigation and information app, combining a Flutter mobile app with a Unity augmented-reality indoor navigation module.

![MIITGuide AR navigation demo](./miitguide-demo.gif)

## Structure

This repo has two parts, matching the actual architecture of the project:

```
flutter_app/   The mobile app: campus directory, academic info, admin-managed content, Firebase backend
unity_ar/      The Unity project: indoor AR navigation environment, embedded into the Flutter app
```

## flutter_app/

- `lib/` — the Dart application: pages, widgets, services, and auth/database logic
- `assets/` — images and media used by the app (staff directory photos, logo, demo video)
- `functions/`, `admin-function/` — Firebase Cloud Functions used for backend logic
- `firebase-admin-script/` — a one-off script for managing admin roles

Built with Flutter, Firebase (Auth, Firestore, Cloud Functions), and the `flutter_unity_widget` plugin to embed the AR module below.

## unity_ar/

- `Assets/Scripts/` — C# navigation and interaction logic
- `Assets/Scenes/` — the indoor environment used for AR wayfinding

Built with Unity and AR Foundation, developed as the navigation engine embedded inside the Flutter app.

## Note on this repo

Generated/cache folders (Flutter's `build/`, `.dart_tool/`; Unity's `Library/`, `obj/`, build outputs) are intentionally excluded — they're regenerated automatically by their respective toolchains and don't belong in version control. Firebase service account keys and `lib/firebase_options.dart` (real Firebase project config) have also been excluded for security — see `lib/firebase_options.example.dart` for the expected shape, and regenerate a real one via `flutterfire configure` if running this locally.
