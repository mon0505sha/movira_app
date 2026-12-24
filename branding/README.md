# MOVIRA Brand Assets

Brand identity package for **MOVIRA** (*Rhythm of Every Culture*) — traditional folk dance discovery and learning app for Android / Flutter.

## Folder Structure

- `images/` — High-resolution PNG brand visuals:
  - `movira-primary-logo.png` — Primary heritage folk dancer logo
  - `movira-primary-logo-minimal.png` — Alternate minimal ribbon dancer logo
  - `movira-app-icon-1024.png` — Full-bleed 1024×1024 app icon master
  - `movira-splash-screen-1080x1920.png` — Full-screen Android splash screen
  - `movira-brand-identity-board.png` — Brand guidelines overview sheet
  - `movira-android-showcase.png` — Dual Android device mockup
- `android/` — Android & Google Play ready assets:
  - `playstore-icon-512.png` — Google Play Store upload icon
  - `android-circle-preview-512.png` — Circular launcher crop preview
  - `res/mipmap-*/ic_launcher.png` — All launcher DPIs (48–192px)
  - `res/mipmap-anydpi-v26/ic_launcher.xml` — Adaptive icon definition
  - `res/drawable/ic_launcher_foreground.xml` & `ic_launcher_background.xml` — Adaptive icon vector layers
- `flutter/movira_theme.dart` — Material 3 light & dark color theme tokens
- `*.svg` — Editable vector source marks & seamless cultural pattern tile

## Integrating Into Flutter (`Common-Template/Source-Code/`)

Once the Flutter project is scaffolded inside `Common-Template/Source-Code/`:

1. Copy `android/res/*` into `Common-Template/Source-Code/android/app/src/main/res/`.
2. Copy `images/movira-splash-screen-1080x1920.png` and `images/movira-primary-logo.png` into `Common-Template/Source-Code/assets/branding/` and register them in `pubspec.yaml`.
3. Copy `flutter/movira_theme.dart` into `Common-Template/Source-Code/lib/theme/`.
