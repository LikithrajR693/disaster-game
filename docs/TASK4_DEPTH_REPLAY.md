# Task 4 — Depth and replay audit

## Already implemented

- Player decisions create score and operational consequences.
- Unsafe decisions increase crisis pressure and delay.
- Mission reports explain the safe doctrine and the selected decision.
- Multiple outcome classifications are recorded.
- Daily Incident provides a deterministic replay challenge.
- Achievements and responder profile provide replay goals.
- Shareable result cards provide a social replay loop.

## Remaining feature

Seeded randomisation of hazards, supplies, and resident positions is not being enabled yet. The current maps have fixed safe-zone routes and fixed interaction coordinates. Moving objectives without a solvability check could create unreachable residents, blocked routes, or impossible hazard requirements.

## Safe implementation design

1. Generate a daily seed from the challenge date and mission ID.
2. Define approved spawn regions per object rather than randomising the full map.
3. Reserve safe-zone and player-spawn exclusion areas.
4. Validate minimum distances between hazards, supplies, residents, and walls.
5. Run a route check from player spawn to every required resident and hazard.
6. Reject and regenerate a seed when any required objective is unreachable.
7. Store the accepted seed in the mission report for deterministic replay.
8. Keep campaign missions fixed until the seeded generator passes automated route tests.

## Current Task 4 status

Implemented: consequences, after-action review, replay, daily challenge, achievements.

UNTESTED: randomized content generator and automated solvability validation. This requires a separate implementation and test pass before it should affect live missions.
