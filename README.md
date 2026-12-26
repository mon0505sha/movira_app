# MOVIRA — Discover, Learn & Experience Traditional Folk Dances

**MOVIRA** is a full-featured, production-ready Android mobile application and Node.js/MongoDB backend dedicated to discovering, learning, and experiencing traditional folk dances from India and around the world.

- **Package ID:** `com.movira.folk`
- **Version:** `1.0.5+5`
- **Tech Stack:** Flutter (Dart), `webview_flutter` (direct in-app YouTube video playback), `url_launcher`, Node.js, Express.js, MongoDB, GitHub Actions CI/CD (signed APK & Play Store AAB)

---

## Key Features

- **Brand Identity & Animated Splash:** Custom purple/violet/gold dancing silhouette emblem, Android adaptive icons, animated splash screen (`Discover • Learn • Experience Culture`), and 3-screen onboarding.
- **Authentication & Guest Mode:** Login, Sign Up, Forgot Password, OTP verification, Google Sign-In, form validation, and guest exploration.
- **Home, Explore & Global Search:** Personalized greetings, grid/list toggles, instant search across dance names, states, countries, costumes, instruments, and categories with recent & popular searches.
- **29+ Authentic Folk Dances (India & World):**
  - **India:** Garba, Bhangra, Ghoomar, Bihu, Karagattam, Thiruvathira, Lavani, Dandiya Raas, Kalbelia, Theyyam, Kummi, Kolattam, Chhau, Rouf, Dollu Kunitha, Fugdi.
  - **World:** Flamenco (Spain), Kpanlogo (Ghana), Bon Odori (Japan), Ballet Folklórico (Mexico), Ceilidh (Scotland), Samba (Brazil), Irish Step Dance (Ireland), Hula (Hawaii), Tango (Argentina), Dragon Dance (China), Hopak (Ukraine), Haka (New Zealand), Dabke (Levant).
- **Direct In-App Video Playback:** Embedded YouTube WebView player (`MoviraEmbeddedYoutubePlayer`) streaming real folk dance performances and tutorials directly inside the app, with unique real thumbnails for every dance, playback speed controls, volume controls, and synchronized subtitles.
- **Interactive Practice, Quizzes & AI Assistant:** Step-by-step Beginner/Intermediate/Advanced practice studio, timed cultural quizzes with badges, and an AI Learning Assistant with curated cultural knowledge.
- **Collections, Progress, Community, Offline & Sharing:** Custom collections, learning analytics dashboard, notification center, community posts with moderation, offline downloads, and branded share cards.

---

## Android APK & Play Store AAB

Signed Android builds are automatically generated and published via `.github/workflows/android-release.yml` on [GitHub Releases](https://github.com/mon0505sha/movira_app/releases):
- **Direct APK Download:** `https://github.com/mon0505sha/movira_app/releases/latest/download/MOVIRA-v1.0.5-release.apk`
- **Play Store AAB:** `MOVIRA-v1.0.5-release.aab` (attached to each release)

---

## 30+ Complete AI Prompts Used to Build MOVIRA

1. **Prompt 1 — Brand Identity & Logo Design:**  
   Create a unique, premium, and memorable logo for a mobile application named MOVIRA focused on discovering and learning traditional folk dances from different cultures. Design a creative dancing human silhouette combined with elegant cultural patterns using purple, violet, gold, and white colors. Create an app icon, splash screen logo, and full brand identity optimized for Android devices.

2. **Prompt 2 — App Icon & Adaptive Android Assets:**  
   Generate high-resolution Android adaptive app icons (`mipmap-mdpi` through `mipmap-xxxhdpi`), Play Store 512px icon, and circular launcher previews for MOVIRA with balanced padding and crisp heritage gold accents.

3. **Prompt 3 — Premium Mobile UI System:**  
   Design a premium mobile application UI for MOVIRA using a modern purple and violet gradient theme with white backgrounds, elegant typography, smooth animations, rounded cards, custom illustrations, and responsive Android layouts.

4. **Prompt 4 — Animated Splash Screen & Onboarding:**  
   Create an animated MOVIRA splash screen with the official logo and tagline *"Discover, Learn, Experience Culture"*. Add three onboarding screens explaining how users can discover folk dances, learn their history, and explore cultural traditions with smooth transitions, Skip, and Get Started buttons.

5. **Prompt 5 — Complete Authentication System:**  
   Build a complete authentication system with Login, Sign Up, Forgot Password, OTP Verification, and Google Sign-In options. Include name, email, and password fields, password visibility toggles, form validation, clear error messages, and guest exploration mode.

6. **Prompt 6 — MOVIRA Home Dashboard:**  
   Create an attractive MOVIRA Home Dashboard featuring personalized greetings, search bar, featured folk dances from India and around the world, organization by country, state, region, and category, image cards, short descriptions, Explore More links, and grid/list views with filters.

7. **Prompt 7 — Cultural Explore Page:**  
   Create an Explore page featuring traditional folk dances from India and around the world organized by country, state, region, and dance category with fast filtering and relevant results.

8. **Prompt 8 — Powerful Global Search:**  
   Build a global search feature allowing users to search by dance name, state, country, culture, costume, music, and category. Include live search suggestions, recent searches, popular searches, and instant filter chips.

9. **Prompt 9 — Detailed Folk Dance Information Page:**  
   Create a detailed information page for every folk dance displaying origin, history, cultural significance, geographical location, traditional costumes, instruments, performance styles, interesting facts, images, related dances, and expandable information cards.

10. **Prompt 10 — Dedicated Indian Folk Dance Section:**  
    Create a dedicated Indian Folk Dance section including Bhangra, Garba, Ghoomar, Lavani, Bihu, Dandiya Raas, Kalbelia, Theyyam, Karagattam, Kummi, Kolattam, Chhau, Rouf, Dollu Kunitha, Fugdi, and Thiruvathira organized state-wise with authentic cultural backgrounds and videos.

11. **Prompt 11 — World Folk Dance Section:**  
    Create a World Folk Dance section featuring Flamenco, Irish Dance, Hula, Tango, Samba, Dragon Dance, Ukrainian Hopak, Haka, Dabke, Kpanlogo, Bon Odori, Ballet Folklórico, and Ceilidh with country flags, origins, and cultural comparisons.

12. **Prompt 12 — In-App Video Learning Page:**  
    Build a Video Learning page where users can watch folk dance performances, tutorials, and demonstrations directly inside the app with embedded playback, categories, playback speed, full-screen mode, synchronized subtitles, bookmarking, and resume-watching support.

13. **Prompt 13 — Interactive Dance Tutorial Hub:**  
    Create an interactive dance tutorial section divided into Beginner, Intermediate, and Advanced levels displaying steps with images, videos, step descriptions, practice instructions, Next/Previous/Repeat/Complete buttons, and progress tracking.

14. **Prompt 14 — Practice Studio with Audio & Tempo Controls:**  
    Build an interactive Practice Studio screen with step-by-step rhythm guidance, tempo speed selector (`0.75x`, `1.0x`, `1.25x`), volume/mute slider, and direct video reference playback.

15. **Prompt 15 — Interactive Folk Dance Quiz Section:**  
    Create an interactive Folk Dance Quiz section with multiple-choice questions on dance history, states, countries, costumes, instruments, and cultural traditions across Beginner, Intermediate, and Advanced levels with timers, scoreboards, explanations, and achievement badges.

16. **Prompt 16 — AI-Powered MOVIRA Learning Assistant:**  
    Integrate an AI-powered MOVIRA Learning Assistant where users can ask questions about folk dances, cultural traditions, costumes, instruments, and history using verified reference material, suggested questions, conversation history, and quiz prompts.

17. **Prompt 17 — My Collections Page:**  
    Create a My Collections page allowing users to save favorite dances, videos, tutorials, articles, and cultural facts, create and rename custom collections, remove saved items, and synchronize across devices.

18. **Prompt 18 — User Profile & Settings Page:**  
    Create a professional User Profile page displaying profile picture, username, email, learning level, favorite dance styles, completed tutorials, quiz scores, achievements, saved collections, learning statistics, profile editing, and account settings.

19. **Prompt 19 — Learning Progress Dashboard:**  
    Build a complete Learning Progress Dashboard tracking dances explored, tutorials completed, videos watched, quizzes attempted, and daily streaks with progress charts, weekly activity, achievements, and personalized recommendations.

20. **Prompt 20 — Notification Center & Preferences:**  
    Create a Notification Center for MOVIRA sending reminders for daily learning, unfinished tutorials, new folk dance discoveries, quiz challenges, and cultural events, with customizable user notification toggles.

21. **Prompt 21 — Cultural Community Section:**  
    Create a Community section where users can share folk dance discoveries, cultural knowledge, and learning experiences with likes, comments, bookmarks, reporting, sharing, community guidelines, moderation, and privacy controls.

22. **Prompt 22 — Offline Learning Feature:**  
    Build an Offline Learning feature allowing users to download supported dance articles, images, and learning materials for offline access with a dedicated downloaded content manager.

23. **Prompt 23 — Branded Sharing & Deep Links:**  
    Add sharing functionality throughout MOVIRA so users can share dance info, images, cultural facts, achievements, and quiz results to WhatsApp, Instagram, and other apps with branded MOVIRA share cards and `movira://` deep links.

24. **Prompt 24 — Production Node.js, Express & MongoDB Backend:**  
    Develop a complete production-ready backend for MOVIRA using Node.js, Express.js, and MongoDB with secure APIs for authentication, profiles, dances, videos, tutorials, quizzes, collections, notifications, and learning progress, including validation, password hashing, JWT access control, and database seeding.

25. **Prompt 25 — Full Frontend-to-Backend Integration:**  
    Connect every Flutter frontend feature to the production REST API client (`MoviraApiClient`) with graceful offline fallback, token refresh handling, and consistent state synchronization.

26. **Prompt 26 — Comprehensive Testing & QA Audit:**  
    Perform complete application testing across every screen, button, navigation route, search filter, API endpoint, authentication flow, and database operation; add loading, empty, and error states for production readiness.

27. **Prompt 27 — Signed Android APK & Play Store AAB Release Pipeline:**  
    Configure MOVIRA for Android release with the official app icon, splash screen, permissions, deep-link intent filters, and a GitHub Actions pipeline generating a `zipalign`-ed and `apksigner`-signed APK and AAB.

28. **Prompt 28 — Resolve Android Package & Signature Conflicts:**  
    Debug Android installation errors (`package appears to be invalid` / `package conflicts with an existing package`) by standardizing a clean `applicationId`, v1+v2+v3 APK signing, and deterministic `MainActivity.kt` package paths.

29. **Prompt 29 — Real Dance Thumbnails for All 29 Categories:**  
    Replace broken fallback URLs with verified live YouTube `hqdefault.jpg` thumbnails for all 29 Indian and World folk dances so every card, detail hero, video card, and practice screen displays authentic dance imagery.

30. **Prompt 30 — Direct In-App Embedded YouTube Video Playback:**  
    Implement `MoviraEmbeddedYoutubePlayer` using `webview_flutter` so users watch folk dance performances and tutorials directly inside the MOVIRA app without being forced out to an external YouTube browser tab.

31. **Prompt 31 — UI Contrast, Repo Cleanup & Documentation:**  
    Fix speed-pill contrast (`0.75x`, `1.0x`, `1.25x`), remove build caches and stray temporary files from the repository, verify zero Dart syntax errors, and maintain clean `CHANGELOG.md` and `README.md` documentation.
