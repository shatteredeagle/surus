---
id: SURUS-094
title: Add clay sand that soaks up sound
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:41Z'
updated_date: '2026-12-25T23:45:28Z'
field_updated_at:
  content: '2026-12-25T23:45:28.207Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-012
  - SURUS-013
  - SURUS-018
  - SURUS-085
priority: medium
type: feature
ordinal: 24920
workflow_history:
  - at: '2026-12-25T22:58:42Z'
    status: In Progress
  - at: '2026-12-25T23:11:59Z'
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
  - at: '2026-12-25T23:45:28Z'
    checked: {ac: [6]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Wet clay sand is a hiding place that costs you your sense. Pings barely spread in it, and hunters lose you in it. You can swim through it.

**Behaviour:** any noise made inside carries only a quarter as far. A hunter also has to come closer than usual to feel you.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** soft, sound-swallowing ground is an established stealth tool, such as carpet in Thief. Muffling the player's own sense at the same time is our own twist.

**OPEN:** how much sound gets out? Suggested default: a quarter of the distance.
**OPEN:** does it slow you down? Suggested default: no.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A ping made in clay reaches about a quarter as far, checked in tests
- [x] #2 A hunter that would hear a dash in open sand does not hear the same dash from inside clay
- [x] #3 The view is not blocked from inside
- [x] #4 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #5 The owner has played it and said keep, change or drop
- [x] #6 The hoarder moves slower in clay, with the share on a slider
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Three patches. Sound carries a quarter as far and a hunter feels you at half the usual distance. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.

The owner asked for clay to slow you down as well, which settles that open question. Starts at 60 percent of normal speed, dashes included. Hunters are not slowed. Checked in tests. 192 bot games show no clear change in catches or water.
<!-- SECTION:NOTES:END -->
