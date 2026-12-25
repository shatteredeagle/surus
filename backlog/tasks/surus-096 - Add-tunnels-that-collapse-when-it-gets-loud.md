---
id: SURUS-096
title: Add tunnels that collapse when it gets loud
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:42Z'
updated_date: '2026-12-25T23:45:28Z'
field_updated_at:
  content: '2026-12-25T23:45:28.513Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-011
  - SURUS-012
  - SURUS-018
priority: medium
type: feature
ordinal: 24940
workflow_history:
  - at: '2026-12-25T22:58:42Z'
    status: In Progress
  - at: '2026-12-25T23:11:59Z'
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A loud noise near a loose tunnel brings its roof down. That can close your way out, or cut off a hunter that is after you.

**Behaviour:** sneaking through is safe. A ping or a dash close by makes it rumble, and a moment later rock fills the middle. After a while it opens again.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** no source was found in a quick search for noise that brings down a passage, so treat it as homemade. A clear warning first is standard advice for traps.

**OPEN:** how long does it stay closed? Suggested default: 20 seconds, so it can be tried again.
**OPEN:** does it hurt? Suggested default: no. Whoever is inside is pushed to the nearest end.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A ping or dash close by closes the tunnel after a warning sound, and quiet burrowing does not
- [x] #2 Nobody is ever stuck inside the rock, checked in tests with the hoarder and the hunter
- [x] #3 A closed tunnel stops the hunter, and opens again after the set time
- [x] #4 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #5 The owner has played it and said keep, change or drop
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
Two tunnels. One second of rumble, then closed for 20 seconds. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.

Owner's first play: could not find the tunnels or tell what they looked like, even with every other hazard off, then found one and called it a hollow cube. It needs a clearer look and more of a hint where it is. No change was asked for yet.
<!-- SECTION:NOTES:END -->
