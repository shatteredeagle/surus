---
id: SURUS-095
title: Add sand currents that carry you
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:42Z'
updated_date: '2026-12-25T23:45:28Z'
field_updated_at:
  content: '2026-12-25T23:45:28.416Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-009
  - SURUS-085
priority: medium
type: feature
ordinal: 24930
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
A current is a fast way across the map that you cannot fully control. It carries you fast and in silence, but you can hardly steer.

**Behaviour:** inside a current you are swept along it, and burrowing makes no noise. You can push toward the side and get out.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** currents and streams that carry the player are common in games, but no source was found in a quick search, so this is marked homemade.

**OPEN:** how fast, and how much can you steer? Suggested default: 20 metres per second, with a quarter of your normal push.
**OPEN:** does it carry hunters too? Suggested default: no.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The hoarder is carried faster than its own full speed and makes no burrowing noise there
- [x] #2 The player can always leave a current by pushing to the side, checked in tests
- [x] #3 No current runs through rock, checked in a test
- [x] #4 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #5 The owner has played it and said keep, change or drop
- [x] #6 Inside a current, sand streams around the hoarder in the direction it is carried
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
Three currents, 20 metres per second. They do not move hunters. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.

Owner's first play: keep how it feels to be sucked in while fleeing, and how it looks when scanned. The owner asked for more than the edge glow: visible moving sand in a small circle around the character. Built as 44 streaks, fastest in the middle of the current and slowest at its edge, so the slow side is the way out. Brightness is on a slider, and 0 turns it off. Seen in captured frames. No measurable frame cost on a software renderer. Homemade, drawn with Godot's MultiMesh.
<!-- SECTION:NOTES:END -->
