# READY OR NOT — Engineering Analysis

## Project scope

This is a Godot 2D disaster-response game with three campaign operations: earthquake, flood, and residential fire. The player inspects hazards, collects supplies, assists civilians, and escorts them to a safe zone under a ten-minute response window.

## Entry flow

`project.godot` starts `scenes/main_menu.tscn`.

The menu exposes campaign deployment, mission selection, preparedness handbook, responder profile, daily incident, settings, privacy policy, and Google sign-in. Mission selection transitions to `scenes/mission.tscn`, whose `mission.gd` creates the town, player, HUD, atmosphere layer, radio communications, crisis director, hazards, supplies, and residents.

## Autoloads

- `GameConfig`: shared gameplay, camera, feedback, and audio tuning values.
- `InputSetup`: gamepad mappings.
- `Campaign`: mission metadata, progress, reports, settings, and local persistence.
- `SoundManager`: procedural ambience and sound effects.
- `FeedbackManager`: hit-stop, particles, flashes, and score popups.
- `SceneTransition`: guarded fade transitions and scene reloads.
- `Achievements`: persistent local achievement evaluation.
- `PerformanceManager`: low, balanced, and high frame-rate profiles.
- `DailyChallenge`: deterministic date-based daily mission and score storage.

## Gameplay systems

- `mission.gd`: mission lifecycle, timers, objectives, scoring, safe-zone completion, debriefs, and campaign progression.
- `player.gd`: movement, collision, proximity detection, interaction, escort registration, and mobile controls.
- `town_map.gd`: mission geometry, visual map, and safe-zone signal.
- `hazard.gd`: inspectable hazards and visual/audio warning effects.
- `supply_item.gd`: collectible emergency supplies.
- `resident.gd`: waiting, following, and safe states with panic, trust, injury, and escort movement.
- `hud.gd`: objectives, timer, counters, map, inventory, pause, settings, and interaction panels.
- `decision_dialog.gd`: safety decisions and score consequences.
- `debrief.gd`: mission grade, outcome, quiz, replay, continue, and share-card actions.
- `crisis_director.gd`: escalation severity and timed mission events.
- `radio_comms.gd`: dispatch message queue and live incident banners.
- `onboarding.gd`: first-session field-orientation briefing.
- `profile.gd`: campaign history and achievement display.

## Persistence

Local files are stored under `user://`:

- `settings.cfg`
- `campaign.cfg`
- `achievements.cfg`
- `daily_challenge.cfg`
- `performance.cfg`

Campaign saves use a version field and validate boolean-array sizes before loading. Atomic replacement and corruption recovery are future hardening work.

## Verification completed

- Godot 4.7.2 headless editor scan.
- Main menu scene load.
- Autoload creation and global class registration.
- Script parse validation after each implementation batch.
- Git working tree diff checks.
- Local `main` and `origin/main` synchronization.

## Known untested or external items

- Signed Android AAB export requires Android SDK and release keystore configuration.
- Physical-device frame-rate, thermal, battery, touch, and haptic testing is pending.
- Firebase Google sign-in requires the deployed domain to be added to Authorized Domains.
- Firebase cloud progression is not enabled; current progression is local-first.
- Account deletion needs live Firebase reauthentication testing.
- Web deployment must be smoke-tested after the latest Firebase bridge commit.

## Recommended next engineering work

1. Run a signed Android build on low-, mid-, and high-range devices.
2. Verify live Firebase sign-in and deletion on the deployed domain.
3. Add automated save corruption/recovery tests.
4. Add crash reporting and performance telemetry only after consent and Data Safety review.
5. Expand mission-specific consequence events and content.
