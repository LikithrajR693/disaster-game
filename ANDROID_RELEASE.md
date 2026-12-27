# Android release checklist

## Local build prerequisites

- Install the Android SDK, platform tools, build tools, and Java/JDK supported by the installed Godot version.
- Configure the Android SDK path in Godot Editor Settings.
- Create a release keystore outside the repository.
- Configure the keystore in Godot's Android export settings.
- Never commit the keystore, passwords, Firebase service-account keys, or signing files.

## Build commands

From the project root:

```text
godot --headless --path . --editor --quit
godot --headless --path . --export-release Android build/android/ready-or-not.aab
```

The first command validates the project. The second requires the Android SDK and release signing configuration.

## Pre-Play checks

- Test the AAB on low-, mid-, and high-performance Android devices.
- Verify touch movement, interaction, pause, safe-area layout, haptics, audio, and screen rotation behavior.
- Confirm the game maintains a stable frame rate during crisis effects.
- Confirm guest progress and account-linking behavior before enabling cloud sync.
- Add a public privacy policy URL and in-app privacy-policy link.
- Complete Play Console Data Safety, target audience, content rating, ads, and app-access declarations.
- Provide an account-deletion path if account creation is enabled.
- Upload store screenshots, feature graphic, app icon, short description, full description, and support email.

## Release identity

- Package: `com.likithraj.readyornot`
- Display name: `Ready or Not - The Last 10 Minutes`
- Initial version: `1.0.0` / version code `1`
- Orientation: landscape
