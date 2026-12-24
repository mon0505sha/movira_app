# MOVIRA Flutter UI Kit

Production-structured Flutter Material 3 UI code matching the interactive Android prototype in `../ui-prototype/index.html`.

> **Note:** `Common-Template/Source-Code/` was intentionally left empty so `flutter create .` can scaffold cleanly once Flutter SDK is installed on this machine.

## How to Integrate

1. Install Flutter SDK and scaffold inside `Common-Template/Source-Code/`:
   ```powershell
   cd Common-Template\Source-Code
   flutter create . --project-name movira --org com.movira.app --platforms=android,web
   ```
2. Copy the folders inside `flutter-ui/` into `Common-Template/Source-Code/lib/`.
3. Copy `branding/android/res/*` into `Common-Template/Source-Code/android/app/src/main/res/`.
4. Run `flutter analyze`, `flutter test`, and `flutter run`.
