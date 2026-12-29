---
id: SURUS-029
title: Let the leviathan grow at a price
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-29T00:03:31Z'
field_updated_at:
  status: '2026-12-28T23:50:29.129Z'
  assignee: '2026-12-28T23:24:46.869Z'
  labels: '2026-12-28T23:54:57.764Z'
  content: '2026-12-29T00:03:31.518Z'
labels:
  - leviathan
  - proposed
  - homemade
milestone: m-2
dependencies:
  - SURUS-028
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 29000
workflow_history:
  - at: '2026-12-25T21:10:30Z'
    status: To Do
  - at: '2026-12-28T23:24:46Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T23:50:29Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3, 4, 5]}
  - at: '2026-12-29T00:03:31Z'
    checked: {ac: [5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
If bigger is always better, there is no decision to make. Growth is proposed as a real choice: a wider mouth and more reserve, against faster hunger.

**Behaviour:** eating makes the leviathan bigger over time. Body, mouth and camera distance grow together. The player can see that a bigger body burns faster and choose a route, or hold back, to match.

**In scope:** growth rules, visible growth, and a clear sign of the hunger rate. **Out of scope:** bought upgrades (SURUS-037) and the hunger formula itself (SURUS-026).

**Start here:** `src/rules/hunger_clock.gd` (from SURUS-026) already takes size. Add `src/rules/growth.gd` (new) for how eaten food becomes size. Apply the size in `src/leviathan/leviathan.gd` (from SURUS-027) and to the camera distance. Numbers go in `data/leviathan/tuning.tres` (from SURUS-027).

**Check it by:** unit tests with a small and a large body on two set routes, and captures at the smallest and largest size.

**OPEN:** how the player chooses to grow. The design says only that growth is a choice. Suggested default: growth comes from food eaten beyond a full reserve, so a player can stay small by not overeating.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Eating as the growth rule describes grows body, mouth and camera distance together, smoothly
- [x] #2 Hunger rises with size exactly as the hunger rules say
- [x] #3 The energy display shows how fast energy is falling, so the player sees the trade before it starves them
- [x] #4 A test shows a small body outlives a large one on a sparse route, and the reverse on a dense route
- [x] #5 All food adds a little size, food past a full reserve adds a much larger bonus, and a player who never overfills stays small
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Growth rule: food past a full reserve becomes size. Body, mouth, camera and reserve scale with it. The bar shows the next ten seconds of hunger. Scripted lives that grow and that stay small.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
The owner settled how growth is chosen, 2026-12-28: "Only when full". Food eaten past a full reserve becomes size, 0.01 for each energy, up to 2.5. The amounts are defaults to judge.
Hunger now rises with size to the power 1.25, not 0.75: below 1, bigger was always better. At 1.4 growing cost too much, and at 1.1 almost nothing.
Set routes, average of 6 layouts, size 1 against size 2: sparse 122 and 109 seconds, dense 305 and 361. On still denser food both stay full and old age ends both.
Scripted lives at thrust 0.75, slowing to listen. Eats everything (8 lives): 309 seconds, 3003 motes, size 2.3. Shuts its mouth at three quarters full (5 lives): 383 seconds, about 1220 motes, size 1.0. Shutting it at 90 percent is too late: one bite overfills, and it reached size 2.0.
The lives check in tools/check.sh now uses the player that slows to listen. The old one, which never slows and always overeats, fell from 185 to about 138 seconds and no longer passed; the pass mark is unchanged.
Homemade: the amber end of the energy bar, which marks what hunger takes in the next ten seconds.

Changed by the owner, 2026-12-28, replacing "only when full": all food makes the leviathan grow a little, and food beyond a full energy meter gives a growth bonus. Criterion 5 was "A player can choose not to grow" and is reworded to fit.
Defaults to judge: 0.0005 size for each energy eaten, and 0.01 more for each energy past full. Both have sliders.
Scripted lives under the new rule, 8 each, thrust 0.75, slowing to listen. Eats everything: 292 seconds, 2625 motes, size 2.06. Shuts its mouth at three quarters full: 370 seconds, 1446 motes, size 1.30. These replace the figures above.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Every meal makes the leviathan a little larger, and food past a full reserve much more: body, mouth, view and reserve together, with faster hunger. Overeating eats far more, holding back lives longer.
<!-- SECTION:FINAL_SUMMARY:END -->
