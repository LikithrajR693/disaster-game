# Task 5 and Task 6 release audit

## Task 5 — Reach and accessibility

Implemented:

- English, Hindi, and Kannada localization foundation.
- Persistent language selector in System Settings.
- Classroom mode setting that does not require sign-in.
- Offline-first campaign, achievements, daily challenge, and performance saves.
- No advertising SDK or tracking SDK is included.
- Reduced screen shake, haptics toggle, high-contrast alerts, and performance profiles.
- Mobile joystick and contextual interaction control.

Remaining localization work: existing mission doctrine and long-form dialogue are still authored directly in GDScript. Full string-table extraction is planned before translation review.

## Task 6 — Release

Prepared:

- Android export preset and release checklist in `ANDROID_RELEASE.md`.
- Play Store listing package in `PLAY_STORE_LISTING.md`.
- Public privacy policy in `privacy-policy.html`.
- Account deletion path for signed-in web users.
- Landscape orientation and safe-area-aware touch layout.
- Low/Balanced/High performance profiles.
- Data Safety and Play Console preparation notes.

Required external verification:

- `UNTESTED`: Android SDK and signed AAB export.
- `UNTESTED`: API 36 target verification in the installed Godot/Android toolchain.
- `UNTESTED`: low-, mid-, and high-range physical Android frame-rate, thermal, battery, and touch results.
- `UNTESTED`: Firebase Authorized Domains and Google popup sign-in on the live Render domain.
- `UNTESTED`: account deletion with a recently authenticated Firebase account.
- `UNTESTED`: closed testing track and Play Console review.

## Data Safety draft

- Account creation: optional Google/Firebase authentication.
- Data collected when sign-in is used: Firebase user ID, display name, and email supplied by Google.
- Purpose: authentication and future account-based progress synchronization.
- Sharing: Firebase/Google service processing.
- Local gameplay: settings, campaign reports, achievements, daily scores, and performance preference remain in `user://` local storage.
- Ads: none included.
- Sensitive device permissions: none requested for contacts, location, camera, microphone, SMS, or phone calls.
- Account deletion: available in web System Settings and through developer support.

## Definition-of-done status

- Project imports without script errors: PASS.
- Main menu/autoload scan: PASS.
- Critical mission logic review: PASS by code review.
- Web export: BLOCKED locally because matching Godot Web templates are not installed.
- Physical Android test: UNTESTED.
- Live Firebase test: UNTESTED.
