# ParaliMitra — Android Studio Setup Guide

## What's in this version
- Phone number OTP login (Firebase Auth)
- Real Firestore database — all listings persist across devices
- Edit & delete your own listings (others cannot touch them)
- Full change log on every listing — who changed what and when
- Machine availability toggle (tap to mark unavailable)
- Profile screen with display name and owned-listings summary
- Firestore security rules — enforced server-side

---

## File structure

```
paralimitra/
├── pubspec.yaml
├── firestore.rules                    ← Deploy to Firebase console
├── lib/
│   ├── main.dart                      ← App entry, auth stream, nav
│   ├── models/
│   │   ├── app_user.dart
│   │   ├── straw_listing.dart
│   │   ├── machine_rental.dart
│   │   └── change_log.dart
│   ├── services/
│   │   ├── auth_service.dart          ← Phone OTP auth wrapper
│   │   └── firestore_service.dart     ← All CRUD + change logs
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── phone_auth_screen.dart
│   │   │   └── otp_screen.dart
│   │   ├── aq_screen.dart
│   │   ├── marketplace_screen.dart
│   │   ├── rental_screen.dart
│   │   └── profile_screen.dart
│   └── widgets/
│       └── change_log_sheet.dart      ← Reusable history bottom sheet
```

---

## Step 1 — Android Studio setup

1. Download Android Studio: https://developer.android.com/studio
2. During install, also install the Android SDK (default option)
3. Open Android Studio → New Flutter Project → Flutter
4. SDK path: wherever you have Flutter installed (e.g. C:\flutter)
5. Name: `paralimitra`, Package: `com.yourname.paralimitra`
6. Copy all files from this folder into the project, replacing the generated ones

---

## Step 2 — Firebase project

### 2a. Create project
1. Go to: https://console.firebase.google.com
2. Add project → name: "paralimitra" → Create
3. Disable Google Analytics (optional, not needed)

### 2b. Enable Phone Authentication
Firebase console → Authentication → Sign-in method → Phone → Enable → Save

### 2c. Add your test phone number (important for development!)
Firebase console → Authentication → Sign-in method → Phone
→ Phone numbers for testing → Add number
→ Enter: +91XXXXXXXXXX → Test OTP: 123456
This prevents real SMS being sent while testing.

### 2d. Add Android app
Firebase console → Project settings (gear icon) → Add app → Android
- Package name: `com.yourname.paralimitra` (must match exactly)
- App nickname: ParaliMitra Android
- Download `google-services.json`
- Place `google-services.json` in: `android/app/google-services.json`

---

## Step 3 — Android Gradle configuration

### android/build.gradle — add to dependencies block:
```gradle
dependencies {
    classpath 'com.android.tools.build:gradle:8.1.0'
    classpath 'com.google.gms:google-services:4.4.0'   ← ADD THIS
}
```

### android/app/build.gradle — add at the very bottom:
```gradle
apply plugin: 'com.google.gms.google-services'
```

### android/app/build.gradle — inside android { defaultConfig { ... } }:
Ensure minSdk is at least 21:
```gradle
minSdk 21
```

---

## Step 4 — AndroidManifest.xml permissions

File: `android/app/src/main/AndroidManifest.xml`
Add these lines INSIDE `<manifest>`, BEFORE `<application>`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.CALL_PHONE" />
```

---

## Step 5 — Create Firestore database

1. Firebase console → Firestore Database → Create database
2. Start in TEST MODE (we'll add proper rules in a moment)
3. Region: asia-south1 (Mumbai — closest to Punjab)

### Deploy security rules
1. Go to Firestore → Rules tab
2. Replace everything with the contents of `firestore.rules` in this folder
3. Click Publish

---

## Step 6 — Install packages and run

```bash
cd paralimitra
flutter pub get
flutter run
```

If you see a Gradle error, try:
```bash
cd android
./gradlew clean
cd ..
flutter run
```

---

## Step 7 — SHA-1 key for Firebase (required for Phone Auth on device)

In Android Studio, open Terminal and run:
```bash
cd android
./gradlew signingReport
```

Copy the SHA-1 key from the output.
Firebase console → Project settings → Your Android app → Add fingerprint → Paste SHA-1 → Save

---

## Firestore indexes needed

Firebase will prompt you with a link in the console logs if an index is missing.
The main composite indexes you'll need:

Collection: `straw_listings`
- Fields: `userId ASC`, `createdAt DESC`

Collection: `machine_rentals`
- Fields: `userId ASC`, `createdAt DESC`
- Fields: `machineType ASC`, `createdAt DESC`

Click the link in the error log to auto-create them.

---

## How the auth + ownership system works

1. User opens app → sees Phone login screen
2. Enters phone → receives OTP → verifies → logged in
3. Firebase creates a `users/{uid}` document automatically
4. Every listing stores `userId` = the creator's Firebase UID
5. Firestore security rules enforce: only the creator can edit/delete
6. The app UI shows Edit/Delete buttons only to the owner (client-side)
7. Even if someone bypasses the UI, the server rules block unauthorized writes

## How change logs work

Every create / edit / delete triggers a write to a `logs` subcollection:
```
straw_listings/{id}/logs/{logId}
  userId: "who did it"
  userPhone: "+91XXXXXXXXXX"
  action: "created" | "edited" | "deleted"
  changes: { "pricePerTonne": { "from": 800, "to": 950 } }
  timestamp: serverTimestamp
```
Logs are immutable — the rules deny all updates/deletes on log documents.
Anyone can read logs (transparency).

---

## Testing checklist

- [ ] App opens → shows phone login screen
- [ ] Enter +91XXXXXXXXXX → OTP arrives (or use test number 123456)
- [ ] After login → main app with 4 tabs
- [ ] Air Quality tab → shows PM2.5 for your location
- [ ] Straw Market → "Sell straw" → fill form → listing appears
- [ ] Machine Rental → "List my machine" → listing appears
- [ ] Edit a listing → verify the change is reflected immediately
- [ ] View history → see "Created listing" and "Edited listing" entries
- [ ] Log out → log in with a different test phone → cannot edit first user's listing
- [ ] Sign out from Profile → returns to login screen
