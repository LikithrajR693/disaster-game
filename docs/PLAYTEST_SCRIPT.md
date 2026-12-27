# New-player playtest script

Run with consent. Do not collect names, email addresses, or personal data. Record only anonymous observations and timestamps.

## Setup

- Test one fresh install on a six-inch Android device when available.
- Use a fresh local save.
- Record device model, OS version, build version, and whether the tester uses touch or keyboard.
- Do not coach the player unless they are completely blocked for 60 seconds.

## Tasks

1. Start the game and explain what you think the game is about.
2. Complete the field orientation without assistance.
3. Choose the first emergency response.
4. Move to the first visible objective.
5. Inspect a hazard.
6. Assist and escort one civilian.
7. Open pause, map/objectives, and inventory.
8. Reach the safe zone or intentionally fail the mission.
9. Read the after-action report and copy the result card.
10. Return to the responder profile and identify one replay goal.

## Log

Record timestamp and category for each issue:

- `CONFUSION`: player does not understand a goal or control.
- `STUCK`: player cannot progress or cannot find a route.
- `SOFT_LOCK`: game state prevents progress without restart.
- `QUIT`: player voluntarily exits and the last observed action.
- `BUG`: incorrect behavior, visual issue, audio issue, or crash.

## Pass criteria

- First objective understood within 60 seconds.
- No soft lock or progress loss.
- Every major input produces visible or audible feedback quickly.
- Text and controls are readable on a six-inch screen.
- Player can complete or intentionally fail the first mission.
- Player can explain why they would replay.

## Review after each round

Fix the three highest-impact issues by frequency multiplied by severity. Re-run the same script on a fresh save and record what changed.
