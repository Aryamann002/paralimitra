# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

KisanSaaf (brand name **ParaliMitra**) — a Flutter Android app that helps Punjab farmers sell surplus straw instead of burning it. Features phone-OTP login, a straw marketplace, a farm-machine rental marketplace, and live air-quality + weather data.

## Commands

```bash
flutter pub get          # Install dependencies
flutter run              # Run on connected device/emulator
flutter test             # Run all tests
flutter test test/widget_test.dart   # Run a single test file
flutter analyze          # Static analysis (uses flutter_lints via analysis_options.yaml)
dart format lib test     # Format Dart sources
flutter build apk        # Release APK

# Regenerate localization Dart files from ARB sources
flutter gen-l10n

# Regenerate launcher icon / native splash (only after assets/images/logo.png changes)
flutter pub run flutter_launcher_icons
flutter pub run flutter_native_splash:create
```

Dart SDK constraint: `>=3.0.0 <4.0.0` (per `pubspec.yaml`). Flutter version is not pinned — use a recent stable channel.

If Gradle errors occur: `cd android && ./gradlew clean && cd .. && flutter run`

To get the SHA-1 key needed for Firebase Phone Auth on a real device: `cd android && ./gradlew signingReport`

## Architecture

**Entry point:** `lib/main.dart`
- Initializes Firebase via `FutureBuilder`, then uses a `StreamBuilder` on `FirebaseAuth.authStateChanges()` to gate between `PhoneAuthScreen` and `MainNav`.
- `MainNav` (defined in `lib/main.dart`) hosts a `BottomNavigationBar` with four tabs: Air Quality (`screens/aq_screen.dart`), Straw Marketplace (`screens/marketplace_screen.dart`), Machine Rental (`screens/rental_screen.dart`), and Profile (`screens/profile_screen.dart`). Auth flow lives under `lib/screens/auth/`.
- Theme (dark/light) and locale (en/hi/pa) are persisted in `SharedPreferences` and managed at the root widget level, passed down to `ProfileScreen` via callbacks.

**Air Quality screen:** Uses `geolocator` (with runtime permission via `permission_handler`) to obtain device coordinates, then fetches PM2.5 from a network API via `http`. The `INTERNET` and `ACCESS_*_LOCATION` permissions are already declared in `android/app/src/main/AndroidManifest.xml`.

**Services (singletons accessed via `.instance`):**
- `lib/services/auth_service.dart` — Wraps Firebase Phone Auth (send OTP → verify OTP → create Firestore `users/{uid}` document on first login).
- `lib/services/firestore_service.dart` — All Firestore reads and writes. Every mutating operation (`create`, `update`, `delete`) automatically appends to a `logs` subcollection on the document. Also handles the buyer-application flow (`deal_requests` collection), deal completion, and a transactional rating system (`user_ratings` collection).

**Models (`lib/models/`):**
Each model is a pure Dart class with:
- `fromFirestore(DocumentSnapshot)` factory
- `toFirestore()` / `toUpdateMap()` — `toFirestore` is for creates (includes `createdAt`); `toUpdateMap` is for updates (omits ownership fields).
- `diffFrom(old)` — returns a `{field: {from, to}}` map used by `FirestoreService` for change-log entries.
- `copyWith(...)` for immutable updates.

**Localization (`lib/l10n/`):**
- Source files: `app_en.arb`, `app_hi.arb`, `app_pa.arb`.
- The `app_localizations.dart`, `app_localizations_en.dart`, etc. are **generated** — never edit them directly. Edit the `.arb` files and run `flutter gen-l10n`.
- Access strings via `AppLocalizations.of(context)!.someKey`.

**Firestore data model:**
```
users/{uid}
straw_listings/{id}
  └── logs/{logId}         ← immutable, rules deny updates/deletes
machine_rentals/{id}
  └── logs/{logId}
deal_requests/{listingType}_{listingId}_{buyerUid}
deals/{id}
  └── reviews/{raterUid}
user_ratings/{uid}         ← updated via transaction when rating is submitted
```

Composite indexes required (Firebase creates them from the error-link in logs):
- `straw_listings`: `userId ASC, createdAt DESC`
- `machine_rentals`: `userId ASC, createdAt DESC` and `machineType ASC, createdAt DESC`

**Change-log invariants** (enforced in `firestore.rules`):
- Every create / update / delete on `straw_listings/*` and `machine_rentals/*` writes a doc into the parent's `logs/` subcollection via `FirestoreService`.
- Log documents are **immutable**: rules deny `update` and `delete` on `logs/{logId}`. Do not introduce code paths that try to mutate them.
- Logs are world-readable (transparency); any authenticated user can `create` a log entry.
- The `changes` field on each log is produced by the model's `diffFrom(old)` method.

## Firebase Setup (required before running)

1. Create a Firebase project, enable Phone Authentication, and add a test phone number (+91XXXXXXXXXX → OTP 123456).
2. Add an Android app with package `com.yourname.kisansaaf` and place `google-services.json` in `android/app/`. Note: `com.yourname.kisansaaf` is the placeholder id used in this repo — whatever id is configured in `android/app/build.gradle` must match the Firebase Android app exactly.
3. Add SHA-1 fingerprint to the Firebase Android app (from `./gradlew signingReport`).
4. Create Firestore in asia-south1 and deploy `firestore.rules`.

## Key Conventions

- Screens never access Firestore directly — all database calls go through `FirestoreService.instance`. Only files under `lib/services/` may import `cloud_firestore` or `firebase_auth`.
- `AuthService.instance.uid` is the source of truth for the current user's identity.
- The app title is "ParaliMitra" (displayed in UI); the package/project name is "kisansaaf".
- Strings must not be hardcoded in widgets — add them to the `.arb` files and regenerate.
- Use `intl` for number/date formatting and `timeago` for relative timestamps; don't hand-roll formatters. Use `pinput` for OTP-style fields.

## Git Workflow

Never push directly to `main`. Branch (`feat/...` or `fix/...`), commit, push with `-u`, then open a PR via `gh pr create`.
