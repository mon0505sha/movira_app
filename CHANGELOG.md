# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [v1.0.6] - 2026-12-26 12:12:00 IST

### Progression Summary
- Migrated MOVIRA mobile frontend to **React.js 18 + Vite 5 + Capacitor Android 6** (`react-app/`, package ID `com.movira.react`, version `1.0.6`) for fast builds, direct in-app YouTube `<iframe>` playback, and unique real dance thumbnails across all 29 Indian and World folk dances.
- Replaced Flutter CI workflow with a streamlined React + Capacitor Android APK build & signing pipeline in `.github/workflows/android-release.yml` (`MOVIRA-v1.0.6-release.apk`).
- Updated `README.md` with Application ID, Name, Description, Tech Stack Used, End Users, Technical Flow, and 31 complete AI prompts.

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked; raw keylog contents omitted per security policy and all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [v1.0.5] - 2026-12-26 11:02:00 IST

### Progression Summary
- Fixed `MoviraColors.heroGradient` reference in `flutter-ui/widgets/movira_youtube_player.dart` and removed the `GestureDetector` wrapper around `MoviraEmbeddedYoutubePlayer` in `video_learning_screen.dart` for smooth in-app YouTube playback.
- Added `webview_flutter: ^4.10.0`, replaced broken Wikimedia `_defaultPhotos` in `flutter-ui/models/folk_dance.dart` with verified live YouTube `hqdefault.jpg` thumbnails for all 29 folk dances, and fixed invisible speed pills in `dance_detail_screen.dart`.
- Cleaned untracked `.gradle` cache directories and updated `README.md` with 31 complete AI prompts and direct APK/AAB release documentation.

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked; raw keylog contents omitted per security policy and all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [v1.0.4] - 2026-12-26 10:12:00 IST

### Progression Summary
- Switched Android `applicationId` and `namespace` to a fresh `com.movira.heritage` (`version: 1.0.4+4`) and removed `com/movira/app` so Android installs cleanly without conflicting with any earlier cached/signed package.
- Added safe `launchUrl` (`externalApplication` -> `platformDefault` fallback + error handling) for YouTube videos and traditional folk music in `dance_detail_screen.dart` and `video_learning_screen.dart`, and updated `.github/workflows/android-release.yml` for `v1.0.4` (`7ac656c` -> `d5f0814`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [7ac656c] - 2026-12-26 09:30:00 IST

### Progression Summary
- Fixed a missing closing parenthesis for `ClipRRect` in `flutter-ui/screens/video_learning_screen.dart` that caused `flutter build apk --release` to fail on `v1.0.3`.
- Set `compileSdk = 35` in `.github/workflows/android-release.yml` for `url_launcher_android` compatibility (`054abfa` -> `cde45bc` -> `7ac656c`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [054abfa] - 2026-12-25 22:45:00 IST

### Progression Summary
- Pinned `url_launcher: ^6.2.6` in `flutter-ui/pubspec.yaml` for compatibility with Flutter 3.27.4's default Android `compileSdk 34` and added `build_output.log` capture on failure in `.github/workflows/android-release.yml` (`b812ffa` -> `4f979df` -> `054abfa`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [b812ffa] - 2026-12-25 22:36:00 IST

### Progression Summary
- Added real folk dance photographs (`FolkDance.imageUrl`) across `DanceGridCard`, `MoviraDetailScreen`, `MoviraVideoLearningScreen`, and `MoviraPracticeScreen` with graceful offline fallback.
- Added visible **Volume Controls** (mute toggle + `0%`–`100%` slider) in `MoviraDetailScreen`, `MoviraVideoLearningScreen`, and `MoviraPracticeScreen`.
- Added `url_launcher` + Android `<queries>` HTTPS intent support for one-tap **Watch on YouTube** and **Topic Music** playback without embed errors, bumped version to `1.0.3+3`, and updated `.github/workflows/android-release.yml` to publish `v1.0.3` (`7fb795c` -> `feb90f2` -> `b812ffa`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [7fb795c] - 2026-12-25 22:18:00 IST

### Progression Summary
- Updated Android `applicationId` and `namespace` to a fresh `com.movira.app` (`version: 1.0.2+2`) so Android performs a clean **Install** instead of conflicting with any earlier cached/debug signature as an **Update**.
- Removed old `com/movira/folkdance/MainActivity.kt` and `.gradle/` cache files, removed conflicting `drawable-v21/launch_background.xml` in CI, added `aapt dump badging` verification, and configured `v1.0.2` release publishing (`d9f6cd2` -> `98576ac` -> `7fb795c`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [d9f6cd2] - 2026-12-25 22:00:00 IST

### Progression Summary
- Updated `.github/workflows/android-release.yml` so non-fatal `flutter analyze` exit codes do not abort `flutter build apk --release` and `flutter build appbundle --release` (`5e37d9f` -> `e3a93c4` -> `89ed4dc` -> `d9f6cd2`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [5e37d9f] - 2026-12-25 21:15:00 IST

### Progression Summary
- Fixed `ANDROID_HOME` fallback (`/usr/local/lib/android/sdk`) in `.github/workflows/android-release.yml` so `zipalign` and `apksigner` locate Android `build-tools` on `ubuntu-latest` (`5c5eb52` -> `0b77f95` -> `5e37d9f`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [5c5eb52] - 2026-12-25 20:58:00 IST

### Progression Summary
- Diagnosed the `v1.0.0` APK install failure (`App not installed as package appears to be invalid`): the APK had been signed with `Android Debug` because `flutter create`'s default Gradle config bypassed `key.properties`.
- Updated `.github/workflows/android-release.yml` to run `zipalign -f -p 4`, sign with `apksigner` (`--v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true`) using the MOVIRA release keystore (`CN=MOVIRA, O=MOVIRA Heritage`), verify via `apksigner verify --verbose`, sign the AAB with `jarsigner`, and publish `v1.0.1` (`405e292` -> `ba6d867` -> `5c5eb52`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [405e292] - 2026-12-25 20:40:00 IST

### Progression Summary
- Added missing `MoviraColors` semantic aliases (`royalViolet`, `lavenderSoft`, `borderTint`, `slateMuted`) in `flutter-ui/theme/movira_theme.dart` and implemented `MoviraDanceArtwork` in `flutter-ui/widgets/movira_widgets.dart`.
- Fixed `flutter create` org/project-name flags (`--org com.movira --project-name folkdance` -> `com.movira.folkdance`) and added failure build-log artifact upload in `.github/workflows/android-release.yml` (`0078ece` -> `d38d2e3` -> `405e292`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [0078ece] - 2026-12-25 18:45:00 IST

### Progression Summary
- Replaced `Iterable.firstOrNull` in `flutter-ui/screens/dance_detail_screen.dart` with `dart:core` `firstWhere(..., orElse: () => null)` for full Dart 3 compatibility.
- Updated `.github/workflows/android-release.yml` to retain `flutter create`'s native Gradle configuration and populate all mipmap densities (`mdpi`–`xxxhdpi`) for `MOVIRA-v1.0.0-release.apk` and `MOVIRA-v1.0.0-release.aab` (`0cebead` -> `b084426` -> `0078ece`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [0cebead] - 2026-12-25 18:38:00 IST

### Progression Summary
- Fixed `SwitchListTile.activeColor` compatibility in `flutter-ui/screens/notifications_screen.dart` for Flutter 3.27.x.
- Updated `.github/workflows/android-release.yml` to assemble a clean Flutter Android build directory (`movira_build`), generate the signed `MOVIRA-v1.0.0-release.apk` and `MOVIRA-v1.0.0-release.aab`, and publish them to GitHub Releases (`v1.0.0`) with direct download links (`a80aa23` -> `9a92267` -> `0cebead`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [a80aa23] - 2026-12-25 18:29:33 IST

### Progression Summary
- Configured the complete Android release setup in `flutter-ui/` (`pubspec.yaml`, `android/app/build.gradle`, `AndroidManifest.xml`, `MainActivity.kt`, `launch_background.xml`, `styles.xml`, `key.properties.example`) with app name **MOVIRA**, package ID `com.movira.folkdance`, version `1.0.0+1`, official app icon & splash screen assets, permissions (`INTERNET`, `ACCESS_NETWORK_STATE`, `VIBRATE`, `POST_NOTIFICATIONS`), `movira://` deep-link intent filter, and signed release configuration.
- Added `.github/workflows/android-release.yml` to automatically build and upload signed release **APK** (`app-release.apk`) and Play Store **AAB** (`app-release.aab`) artifacts on GitHub Actions (`5789efe` -> `ff75901` -> `a80aa23`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [5789efe] - 2026-12-25 18:26:16 IST

### Progression Summary
- Built the production-ready **Node.js + Express.js + MongoDB** backend in `backend/` with Mongoose schemas (`User`, `FolkDance`, `Video`, `Tutorial`, `QuizQuestion`, `QuizAttempt`, `Collection`, `LearningProgress`, `Notification`, `CommunityPost`), `bcryptjs` password hashing, JWT authentication & RBAC, Zod request validation, Helmet/CORS/rate-limiting, centralized error handling, and database seeder (`seedDatabase.js`).
- Connected Flutter (`flutter-ui/services/movira_api_client.dart`) and the interactive web prototype (`ui-prototype/index.html`) to `/api/v1/*`, adding lazy-loaded Wikimedia Commons dance photos with graceful SVG fallback, accessible loading/empty/error states (`role="status"`, `aria-live="polite"`), and mobile Android touch/scroll optimizations.
- Verified all 5 backend API & security tests (`npm --prefix backend test`) and verified all 19 screens & JS modules across both HTML prototypes (`66be345` -> `da237c8` -> `5789efe`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__18-00-00.log` (0 bytes), `2026-12-25__17-00-01.log` (3247 bytes), `2026-12-25__16-47-39.log` (1908 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [66be345] - 2026-12-25 17:55:16 IST

### Progression Summary
- Added unified **Branded MOVIRA Share Cards** across `flutter-ui/` (`showMoviraShareSheet` in `widgets/movira_share_sheet.dart`, wired into `dance_detail_screen.dart`, `quiz_screen.dart`, `saved_profile_screens.dart`, and `community_screen.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Enabled sharing **Dance Information**, **Images/Artwork**, **Cultural Facts**, **Achievements**, and **Quiz Results** with MOVIRA logo branding and `movira://` deep links.
- Added share targets for **WhatsApp**, **Instagram**, **Deep Link Copy**, and **More Apps** / system share (`7cb837c` -> `2193e1e` -> `66be345`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [7cb837c] - 2026-12-25 17:47:13 IST

### Progression Summary
- Added the **Offline Learning** feature across `flutter-ui/` (`MoviraOfflineLearningScreen` in `offline_learning_screen.dart`, Home banner & download state in `home_screen.dart` and `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Enabled downloading dance articles, artwork images, and step-by-step learning materials, with a separate **Downloaded** section and an integrated **Offline Reader**.
- Included **Community & Offline Guidelines**, moderation safety notes, and **Privacy Controls** (`Download on Wi-Fi Only`, `Keep Private to This Device`) (`c4944d4` -> `a10df06` -> `7cb837c`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [c4944d4] - 2026-12-25 17:43:26 IST

### Progression Summary
- Added the **MOVIRA Community** section across `flutter-ui/` (`MoviraCommunityScreen` in `community_screen.dart`, Home banner & wiring in `home_screen.dart` and `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Enabled sharing folk dance discoveries, cultural knowledge, and learning experiences with **Likes**, **Comments**, **Bookmarks**, **Reporting**, and **Sharing** options.
- Included **Community Guidelines**, auto-hide moderation safety filters, and **Privacy Controls** (Public / Followers / Private post visibility and comment toggles) (`31daeff` -> `e8f41c2` -> `c4944d4`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [31daeff] - 2026-12-25 17:32:15 IST

### Progression Summary
- Added the **Learning Progress Dashboard** (`MoviraProgressDashboardScreen` in `progress_dashboard_screen.dart` and `#screen-progress` / `#ms-progress`) tracking dances explored, tutorials completed, videos watched, quizzes attempted, daily streaks, weekly activity charts, level mastery bars, achievements, and personalized recommendations.
- Added the **MOVIRA Notification Center** (`MoviraNotificationCenterScreen` in `notifications_screen.dart` and `#screen-notifications` / `#ms-notifications`) with reminders for daily learning, unfinished tutorials, new folk dance discoveries, quiz challenges, and cultural events, plus master and per-category enable/disable toggles (`9b9e805` -> `d7dccfd` -> `31daeff`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [9b9e805] - 2026-12-25 17:21:38 IST

### Progression Summary
- Upgraded the **User Profile** page across `flutter-ui/` (`MoviraProfileScreen` in `saved_profile_screens.dart` and live stats wiring in `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Added customizable profile picture avatar, username, email, learning level (`Beginner`/`Intermediate`/`Advanced`), favourite dance styles, completed tutorials, quiz scores, achievements, saved collections link, and learning statistics.
- Added an **Edit Profile** modal/drawer and **Account Settings** toggles (Daily Practice Reminder, Haptic Beat Pulse, Offline Lesson Pack, Cross-Device Cloud Sync, Sign Out) (`0d90d87` -> `662da16` -> `9b9e805`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [0d90d87] - 2026-12-25 17:11:28 IST

### Progression Summary
- Upgraded **My Collections** across `flutter-ui/` (`MoviraSavedScreen` in `saved_profile_screens.dart` and account-tied wiring in `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Added support for saving, filtering, and removing **Dances**, **Videos**, **Tutorials**, **Articles**, and **Cultural Facts**, plus creating and renaming custom collections.
- Added account-keyed persistence and cross-device **Sync Now** status indicators tied to the signed-in user's email (`531d569` -> `a204de3` -> `0d90d87`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [531d569] - 2026-12-25 17:04:46 IST

### Progression Summary
- Added the **Interactive Folk Dance Quiz** section (`MoviraQuizScreen` in `quiz_screen.dart` and `#screen-quiz` / `#ms-quiz`) with Beginner/Intermediate/Advanced levels, per-question timers, multiple-choice questions on history, states, countries, costumes, instruments, and cultural traditions, instant explanations, scoreboards, and achievement badges.
- Added the grounded **AI-Powered MOVIRA Learning Assistant** (`MoviraAssistantScreen` in `assistant_screen.dart` and `#screen-assistant` / `#ms-assistant`) with suggested questions, persistent conversation history, learning suggestions, quiz prompts, and strict archive-backed answers with zero invented facts (`c13af47` -> `30beac6` -> `531d569`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__17-00-01.log` (0 bytes), `2026-12-25__16-47-39.log` (1908 bytes), `2026-12-25__13-34-44.log` (358 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [c13af47] - 2026-12-25 13:45:17 IST

### Progression Summary
- Added a dedicated **Interactive Dance Tutorials** section across `flutter-ui/` (`MoviraTutorialHubScreen` in `tutorial_hub_screen.dart`, Home banner & persistent step-completion state in `home_screen.dart` and `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Divided all folk dance tutorials into **Beginner**, **Intermediate**, and **Advanced** levels with per-level and overall **Learning Progress** bars and step checklists.
- Displayed each step with dance artwork/images, step video preview, step description, actionable **Practice Instructions** (BPM & tempo cue), and **Previous Step**, **Repeat**, **Next Step**, and **Completed** buttons (`4497e13` -> `c2e04ed` -> `c13af47`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__13-34-44.log` (10 bytes), `2026-12-25__12-07-03.log` (2764 bytes), `2026-12-25__11-52-21.log` (1203 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [4497e13] - 2026-12-25 12:48:30 IST

### Progression Summary
- Added a dedicated **Video Learning Studio** page across `flutter-ui/` (`MoviraVideoLearningScreen` in `video_learning_screen.dart`, Home banner & persistent bookmark/progress state in `home_screen.dart` and `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Organized legally curated cultural videos (UNESCO ICH, CCRT India, Official YouTube channels) into **All**, **Performances**, **Tutorials**, **Demonstrations**, and **Bookmarked** categories with search filtering.
- Built an interactive player supporting **Play/Pause**, **Playback Speed (`0.5x`–`1.5x`)**, **Subtitles (`CC`)**, **Full-Screen Mode**, **Related Videos**, **Video Bookmarks**, and **Continue Watching** from the exact stopped timestamp (`2eb0265` -> `5be0eb1` -> `4497e13`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__12-07-03.log` (0 bytes), `2026-12-25__11-52-21.log` (1203 bytes), `2026-12-25__11-43-53.log` (118 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [2eb0265] - 2026-12-25 12:43:16 IST

### Progression Summary
- Added a dedicated World Folk Dance section across `flutter-ui/` (`MoviraWorldDancesScreen` in `world_dances_screen.dart`, Home banner & callback in `home_screen.dart` and `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Expanded `kMoviraDances` and `DANCES` with 7 new global traditions (**Irish Dance**, **Hula**, **Argentine Tango**, **Dragon Dance (Wu Long)**, **Ukrainian Hopak**, **Māori Haka**, and **Dabke**) alongside **Flamenco**, **Samba**, **Kpanlogo**, **Bon Odori**, **Jarabe Tapatío**, and **Ceilidh** — 13 world traditions across 13 countries.
- Added country flags, origins, cultural information, custom artwork thumbnails, continent filters, and **Kathak-Inspired Cultural Bridges** comparing Kathak (*tatkar*, *mudras*, *chakkars*, *jugalbandi*) with Flamenco, Irish Dance, Hula, Tango, and Hopak (`e69508f` -> `b5a303a` -> `2eb0265`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__12-07-03.log` (0 bytes), `2026-12-25__11-52-21.log` (1203 bytes), `2026-12-25__11-43-53.log` (118 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [e69508f] - 2026-12-25 12:29:39 IST

### Progression Summary
- Added a dedicated state-wise Indian Folk Dance section across `flutter-ui/` (`MoviraIndianDancesScreen` in `indian_dances_screen.dart`, Home banner & callback in `home_screen.dart` and `main.dart`) and both interactive HTML prototypes (`ui-prototype/index.html` and `movira_app_ui_prototype.html`).
- Expanded `kMoviraDances` and `DANCES` with 10 new regional Indian traditions (`Lavani`, `Dandiya Raas`, `Kalbelia`, `Theyyam`, `Kummi`, `Kolattam`, `Chhau`, `Rouf`, `Dollu Kunitha`, `Fugdi`) alongside existing Indian dances (`Bhangra`, `Garba`, `Ghoomar`, `Bihu`, `Karagattam`, `Giddha`) — 16 traditions grouped across 11 Indian states.
- Included state taglines, state filter chips, search, cultural backgrounds, costume/instrument breakdowns, and YouTube & cultural archive (UNESCO ICH, CCRT India) video links wired to the in-app player (`0d0fdf5` -> `bfddd7a` -> `e69508f`).

### Keylogger Report
- Latest log directory (`Common-Template/setup/keylogger/Windows/logs/`) checked: `2026-12-25__12-07-03.log` (0 bytes), `2026-12-25__11-52-21.log` (1203 bytes), `2026-12-25__11-43-53.log` (118 bytes).
- Raw keylog contents omitted per security policy; all `.log` files remain excluded from Git tracking via `.gitignore`.

---

## [0d0fdf5] - 2026-12-25 12:18:00 IST

- **Progression**: `419f749` --> `8a81fa0` --> `0d0fdf5`
- **Old Commit Hash**: `419f749`
- **New Commit Hash**: `0d0fdf5`
- **Timestamp (IST)**: `2026-12-25 12:18:00 IST`
- **Commit Message**: `feat(detail): add folk dance encyclopedia page, expandable cards, in-app video player and related dances`

### Progression Summary
Enriched all 12 folk dances in `flutter-ui/models/folk_dance.dart` with `history`, `culturalSignificance`, `geoLocation`, `costumeDetails`, `instruments`, `performanceStyle`, `interestingFacts`, `videos` (`DanceVideo`), and `relatedDanceIds`.
Redesigned `flutter-ui/screens/dance_detail_screen.dart` with an illustrated hero banner, quick stat strip, Visual Highlights gallery, 7 expandable Dance Encyclopedia cards, Watch & Practice Videos section, step-by-step breakdown, and Related Folk Dances carousel.
Built a zero-error In-App Video Player modal (`_InAppVideoPlayerSheet` in Flutter and `#videoModal` in `ui-prototype/index.html`) featuring animated stage playback, synchronized step captions, seek scrubber, playback speed controls, Practice Studio handoff, and verified YouTube search links.
Wired `onOpenRelated` navigation in `flutter-ui/main.dart` and mirrored all features into `ui-prototype/index.html` (4 files, +1,825 / -63 lines).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-25__11-52-21.log` grew to 1,203 B during the previous session, and `2026-12-25__12-07-03.log` (0 B) is the newest session file.
All `.log` files remain local and untracked per `.gitignore`.
Raw keylog contents are intentionally omitted to avoid exposing personal typing or credentials.

---

## [419f749] - 2026-12-25 12:00:00 IST

- **Progression**: `90f2db3` --> `ebf0a96` --> `419f749`
- **Old Commit Hash**: `90f2db3`
- **New Commit Hash**: `419f749`
- **Timestamp (IST)**: `2026-12-25 12:00:00 IST`
- **Commit Message**: `feat(search): add global search across dance, state, country, culture, costume, music and category`

### Progression Summary
Added `culture`, `costume`, and `music` fields to all 12 folk dances in `flutter-ui/models/folk_dance.dart` and `ui-prototype/index.html`.
Created `flutter-ui/models/global_search.dart` (`MoviraGlobalSearchEngine`) with multi-token, weighted relevance scoring, field-scope filtering (`All Fields`, `Dance`, `State`, `Country`, `Culture`, `Costume`, `Music`, `Category`), live deduplicated suggestions, and matched-field snippet attribution.
Created `flutter-ui/screens/global_search_screen.dart` and wired quick Global Search triggers from Home and Explore, reusing the shared engine inside `discover_screen.dart` and syncing the full Global Search UI into `ui-prototype/index.html`.
Total change: 7 files changed (2 new files, +1,051 / -105 lines). Verified JS syntax and live ranking across all 7 requested search fields via Node.

### Keylogger Report
`setup/keylogger/Windows/logs/` contains newer session logs dated `2026-12-24__18-44-40.log` (80 B), `2026-12-25__11-43-53.log` (118 B), and the newest `2026-12-25__11-52-21.log` (0 B).
The latest log `11-52-21.log` is empty at commit time while earlier logs stay local and untracked per `.gitignore`.
Raw keylog contents are intentionally omitted to avoid exposing personal typing or credentials.

---

## [90f2db3] - 2026-12-24 14:49:00 IST

- **Progression**: `5f5382b` --> `3d869fe` --> `90f2db3`
- **Old Commit Hash**: `5f5382b`
- **New Commit Hash**: `90f2db3`
- **Timestamp (IST)**: `2026-12-24 14:49:00 IST`
- **Commit Message**: `feat(explore): add smart search suggestions, recent/popular searches and ranked results`

### Progression Summary
Upgraded `flutter-ui/screens/discover_screen.dart` into a full Explore page with live search suggestions, removable Recent Searches, Popular Searches chips, and relevance-ranked results across name, state, country, region, category, description, and story.
Added cascading Country, State, Region, and Category filter dropdowns, level chips, and an interactive Explore by Region mosaic with active filter count and one-tap Reset.
Updated `flutter-ui/widgets/movira_widgets.dart` tab label from `Discover` to `Explore` and synced the full experience into `ui-prototype/index.html` with `localStorage` persistence for recent searches.
Total change: 3 files changed (+950 / -89 lines).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__14-12-43.log` (0 B) remains the newest log file in the session folder alongside earlier logs from `10:30` through `13:08 IST`.
No new entries were written to `14-12-43.log` during this Explore page task; all `.log` files remain ignored by `.gitignore`.
Raw keylog contents are intentionally omitted to avoid exposing personal typing or credentials.

---

## [5f5382b] - 2026-12-24 14:43:30 IST

- **Progression**: `5c83e6e` --> `a9d2a38` --> `5f5382b`
- **Old Commit Hash**: `5c83e6e`
- **New Commit Hash**: `5f5382b`
- **Timestamp (IST)**: `2026-12-24 14:43:30 IST`
- **Commit Message**: `feat(home): add dashboard with search, featured carousel, filters and grid/list views`

### Progression Summary
Expanded `flutter-ui/models/folk_dance.dart` and `ui-prototype/index.html` to 12 curated folk dances across India and the world with `country`, `state`, `region`, `category`, `shortDescription`, and `isFeatured` metadata.
Redesigned `flutter-ui/screens/home_screen.dart` and the prototype Home screen with personalized time-of-day greetings, live search bar with clear button, and a swipeable Featured carousel.
Added cascading filters by Country, State, Region, and Dance Category plus quick category chips, Reset counter, and smooth Grid/List view toggles with `Explore More →` links on every card.
Updated `flutter-ui/widgets/movira_widgets.dart` and `flutter-ui/main.dart` to wire user greeting state and Guest Mode prompts cleanly (5 files, +1,366 / -299 lines).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__14-12-43.log` (0 B) is the newest log file in the session folder; the prior active logs are `13-01-14` (492 B) and `12-00-00` (3,520 B).
No new text was appended to `14-12-43.log` after this dashboard edit request, consistent with the previous log files staying untouched and untracked per `.gitignore`.
Raw keylog contents are intentionally omitted to avoid exposing personal typing or credentials.

---

## [5c83e6e] - 2026-12-24 14:35:00 IST

- **Progression**: `3ddc247` --> `5c83e6e`
- **Old Commit Hash**: `3ddc247`
- **New Commit Hash**: `5c83e6e`
- **Timestamp (IST)**: `2026-12-24 14:35:00 IST`
- **Commit Message**: `feat(movira): add brand identity, splash, onboarding, UI kit and auth system`

### Progression Summary
Added the complete MOVIRA branding package in `branding/` including primary and minimal logos, Android adaptive icon XMLs, launcher mipmaps (48px–192px), Google Play 512px icon, splash screen PNG, and editable SVGs.
Added the modular Material 3 Flutter UI kit in `flutter-ui/` covering theme tokens, folk dance data, animated Splash screen, 3-slide Onboarding carousel, full Auth system with Guest Mode, Home, Discover, Dance Detail, BPM Practice Studio, Saved, and Profile screens.
Added the responsive standalone interactive Android prototype in `ui-prototype/index.html` mirroring all screens, live OTP verification (`123456`), Google Sign-In picker, and validation states.
Total change: 37 new files (6,876 insertions) committed cleanly without touching `setup/` or adding build artifacts.

### Keylogger Report
`setup/keylogger/Windows/logs/` contains six session logs dated `2026-12-24`: `10-30-46` (99 B), `10-37-11` (796 B), `11-01-25` (2,938 B), `12-00-00` (3,520 B), `13-01-14` (492 B), and the newest `14-12-43` (0 B).
These logs span the full work session from 10:30 AM through 2:12 PM IST corresponding to the branding, UI prototype, splash/onboarding, and authentication milestones.
The raw log contents were not pasted into the changelog to avoid exposing any personal typing or credentials; all `.log` files remain untracked per `.gitignore`.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
