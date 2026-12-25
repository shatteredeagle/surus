---
id: SURUS-029
title: Let the leviathan grow at a price
status: To Do
assignee: []
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-25T22:27:40Z'
field_updated_at:
  content: '2026-12-25T22:27:40.585Z'
labels:
  - leviathan
  - proposed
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
- [ ] #1 Eating as the growth rule describes grows body, mouth and camera distance together, smoothly
- [ ] #2 Hunger rises with size exactly as the hunger rules say
- [ ] #3 The energy display shows how fast energy is falling, so the player sees the trade before it starves them
- [ ] #4 A test shows a small body outlives a large one on a sparse route, and the reverse on a dense route
- [ ] #5 A player can choose not to grow
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
