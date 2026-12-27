# Task 2 — Correctness and release audit

## Automated checks run

- Godot 4.7.2 headless editor import/scan: PASS.
- Global class registration: PASS.
- Project script parse scan: PASS.
- `git diff --check`: PASS.
- Mission controller references reviewed for start, completion, failure, replay, pause, timeout, and return-to-menu paths.

## Critical flow review

| Flow | Result | Evidence / notes |
|---|---|---|
| New campaign start | PASS | Resets campaign state and loads mission 1. |
| Mission start | PASS by code review | Creates map, player, HUD, atmosphere, radio, crisis director, hazards, supplies, and residents. |
| Opening decision | PASS by code review | Blocks movement until resolved and records decision score. |
| Mission completion | PASS by code review | Safe-zone signal checks resident and hazard requirements, records report, opens debrief. |
| Mission failure | PASS by code review | Timer reaching zero calls `_complete_mission(false)`. |
| Replay/retry | PASS by code review | Reloads current scene and clears modal/pause state. |
| Pause/resume | PASS by code review | Pause state controls movement and modal input. |
| Campaign continuation | PASS by code review | Daily Incident is excluded from campaign continuation and unlocks. |
| Mission lock enforcement | PASS by code review | Locked mission buttons are disabled and callbacks re-check unlock state. |
| Daily challenge isolation | PASS by code review | Daily scores and campaign reports are separated. |
| Save loading | PASS by code review | Mission IDs, boolean arrays, report IDs, and report types are validated. |
| Firebase web sign-in | UNTESTED live | Bridge startup queue is implemented; Firebase Authorized Domains and live popup still require browser verification. |
| Touch joystick + INTERACT overlap | UNTESTED | Requires a physical touchscreen device. |
| Android background/resume | UNTESTED | Requires a physical Android build. |

## Bug table

| ID | Severity | Area | Status | Reproduction / cause | Fix or next action |
|---|---|---|---|---|---|
| T2-01 | Medium | Web export | Blocked | Local export cannot run because Godot 4.7.2 Web templates are not installed. | Install matching Web export templates, then export and smoke-test live URLs. |
| T2-02 | Medium | Firebase | Untested | Live domain authorization and popup behavior cannot be verified by headless Godot. | Add Render domain to Firebase Authorized Domains and test Google sign-in. |
| T2-03 | Medium | Android input | Untested | Joystick/INTERACT simultaneous touch needs physical hardware. | Test on a six-inch device; record touch IDs, overlap, and safe-area behavior. |
| T2-04 | Low | Audio shutdown | Known warning | Godot reports an `AudioStreamGeneratorPlayback` leak at headless shutdown. Gameplay launch has no script exception. | Recheck on exported runtime; investigate engine teardown if present during player sessions. |

## Task 2 conclusion

No new reproducible script or progression defect was found in the automated/code-review pass. Physical-device and live-web checks remain explicitly untested rather than claimed as complete.
