---
id: SURUS-097
title: Add rock shelves that echo too loudly
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:42Z'
updated_date: '2026-12-25T23:12:00Z'
field_updated_at:
  content: '2026-12-25T23:12:00.107Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-012
  - SURUS-013
  - SURUS-018
priority: medium
type: feature
ordinal: 24950
workflow_history:
  - at: '2026-12-25T22:58:43Z'
    status: In Progress
  - at: '2026-12-25T23:12:00Z'
    checked: {ac: [1, 2, 3], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Some places punish a careless ping. A ping near one of these rock shelves bounces back so loudly that it gives you away to hunters far off.

**Behaviour:** the shelf looks different from other rock when a ping shows it. A ping close to it sets off a second, much louder noise at the shelf.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** loud surfaces are established in stealth games, such as metal floors in Thief. An echo that answers your own sonar is our own twist.

**OPEN:** how close, and how far is it heard? Suggested default: within 10 metres of the shelf, heard for 70 metres.
**OPEN:** does a dash set it off too? Suggested default: no, only a ping.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A ping near a shelf makes a second noise that a hunter 50 metres away hears, and a ping farther off does not
- [x] #2 A shelf can be told from ordinary rock in captured frames
- [x] #3 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #4 The owner has played it and said keep, change or drop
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
Four shelves. Only a ping sets one off. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.
<!-- SECTION:NOTES:END -->
