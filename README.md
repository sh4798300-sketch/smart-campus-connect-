# Smart Campus Connect (updated)

## Run the project
1. Install Flutter and confirm `flutter doctor` has no blocking errors.
2. Open a terminal in this project folder (the folder containing `pubspec.yaml`).
3. Run `flutter pub get`.
4. Run `flutter run -d chrome` (or select an available emulator/device).

## Demo login
- Registration number: `SP24-BCS-035`
- Password: `Campus@123`

These credentials are hardcoded for a classroom demonstration. This is **not production authentication**: there is no backend, database, password hashing, account provisioning, or secure session management. Replace the demo check in `lib/main.dart` with your university's authenticated API before using real student accounts.

## Data persistence
Events added from the Add Event page are shared between pages while the app is running, but are stored only in memory. They reset when the application restarts. Connect a database or backend if permanent storage is required.

## Main changes
- Added a login screen with required-field/registration-number validation, password visibility toggle, valid/invalid credential handling, and logout.
- Kept the four original pages and the existing navy/teal visual identity.
- Added bottom navigation between Home, Events, Details, and Add Event.
- Added sample campus statistics and richer event descriptions.
- Implemented event search and event detail selection.
- Implemented Add Event validation and in-session event creation.
- Made the registration-information button open an explanatory dialog.
- Added a subtle image background with a readability overlay and improved image sizing/error fallbacks.
- Updated widget tests for login validation and demo login behavior.
