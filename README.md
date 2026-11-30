# CareerVerse

CareerVerse is a Flutter app (Android / iOS) that helps students discover technology careers through interactive career labs. Users take real question-based simulations, get computed scores, and receive career recommendations based on their results and interests.


## Features

- **Accounts (Firebase Auth)**: register and log in with email and password, **Google Sign-In**, and password reset by email. The session persists between launches, forms are validated, and Firebase errors are translated (wrong password, email already used, network...). On platforms without Firebase (desktop, tests) the app falls back to local accounts stored on the device (salted SHA-256).
- **Cloud sync (Cloud Firestore)**: profile, lab results, recommendation history and notifications are saved to the user's Firestore document, so logging in on another device restores everything.
- **Editable profile**: name, photo (gallery or camera), study level, university, specialty, bio and interests. The profile screen shows how complete it is, your stats and your top skills.
- **Country-based salary display**: select a supported country in the profile to convert the app's France-based euro ranges into local currency using current EUR exchange rates from a public API. Rates are cached for offline use and refreshed every 24 hours. With no country selected, salaries remain in euros. Converted values are labelled as France-based currency conversions, not local-market salaries. Supported choices include Tunisia (DT), Algeria, Morocco, Egypt, France, Germany, United States, Canada, United Kingdom, Switzerland, UAE, Saudi Arabia, India, Japan, Australia and Senegal.
- **Career explorer**: search, category tabs (Infrastructure / Development / Security) and detail pages (Hero animation) covering salary, education, outlook, typical day and tools.
  - The 9 CareerVerse careers have curated courses and interactive labs. Searching also queries the European Commission's multilingual ESCO API for additional occupations; their official descriptions, occupation codes and essential/optional skills are displayed in a separate profile. Search results are paginated. Existing career discovery and simulations remain available offline.
- **Real simulations**: each career has 3 labs (Beginner → Advanced) of real scenario questions (single and multi-select). The flow is: select answers → *Check answer* → feedback with explanation → *Next question* / *Finish lab*. A timer runs, and there is an exit confirmation.
- **Real results**: Lottie animation (success / keep practicing), score ring, correct answers, time, comparison with your previous best, per-skill scores and the updated career match.
  - **Next Lab** opens the next lab of the same career. When a career is finished, it moves on to the best-matching unfinished career.
- **Recommendations**: the top match, all matches with explanations, and a history of past recommendations.
- **Progress & learning path**: completed labs per career, skill averages, full attempt history and a timeline for each career.
- **Courses before every lab**: each step of the learning path is *Course → Lab*. The 27 courses (FR/EN/AR) have an introduction, 3 lessons (explanation, key points and a code or command example) and a summary. "Finish and start the lab" marks the course as read and opens the lab. The course can be reopened from the career detail or the results screen. Read courses are saved offline (Hive) and in Firestore (`users/{uid}/courses`).
- **Notifications center**: finishing a lab creates "Your recommendations are ready!". Tapping it opens the matching results. Notifications can be marked as read or cleared.
- **Push notifications (firebase_messaging)**: received in the foreground (shown as a local notification) and in the background. Finishing a lab also shows a system notification; tapping any notification opens the related results screen. Push can be turned off in Settings.
- **Settings**: light/dark theme, FR / EN / AR languages with RTL support, reset progress and logout. All of these are saved with SharedPreferences.
- **Fully translated (FR / EN / AR)**: every interface string, plus all career content: titles, descriptions, labs, questions, answers, explanations, skills and levels. Switching the language in Settings updates the whole app instantly. Arabic is displayed right to left.
- **Offline database (Hive)**: profile, lab results, recommendation history and notifications are stored per user in Hive boxes. Results and history can be consulted without network. Data saved by older versions (SharedPreferences) is migrated automatically.
- **Premium subscription (Stripe test mode)**: Advanced labs are locked (padlock) for free users; opening one shows a paywall. Premium (4.99 € / 30 days) is paid with the Stripe Payment Sheet, then the lab unlocks immediately. A new payment extends the current period. Every payment is saved offline (Hive) and in Firestore (`users/{uid}/transactions`), and the Premium screen (drawer or Settings) shows the status and transaction history.
- **Ads (AdMob, test IDs only)**: an adaptive banner at the bottom of the Home and Explore tabs, and an interstitial after each finished simulation, before the results. If no ad is ready, the results open immediately.
- **Career assistant (chatbot)**: open it with the *Assistant* button (Home and Explore) or from the drawer. It answers in FR / EN / AR about careers (salary, skills, studies, outlook, typical day), your progress and your next course or lab, and recommends careers from your profile and results. Answers come with buttons that open the career, the course, the lab or the recommendations. The engine is hybrid:
  - **Gemini (AI)** when a `GEMINI_API_KEY` is configured. The assistant sends your profile, your career matches and the catalog as context.
  - **Offline assistant** (keyword-based, no network) otherwise, or automatically when Gemini fails. Such answers are labelled as offline.
  - Conversations are saved on the device per user (last 60 messages) and can be cleared.

## Run locally

```bash
flutter pub get
flutter run
```

## Validate

```bash
flutter analyze
flutter test
flutter build apk --debug   # build/app/outputs/flutter-apk/app-debug.apk
```
