---
id: SURUS-089
title: Hide patches of sand that ring out when touched
status: To Do
assignee: []
created_date: '2026-12-25T22:39:21Z'
updated_date: '2026-12-25T22:42:41Z'
field_updated_at:
  content: '2026-12-25T22:42:41.696Z'
labels:
  - hoarder
milestone: m-1
dependencies:
  - SURUS-013
  - SURUS-018
  - SURUS-024
  - SURUS-085
priority: medium
type: feature
ordinal: 24900
workflow_history:
  - at: '2026-12-25T22:39:21Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Moving without thinking should have a price. The owner wants patches of a special sand that are easy to blunder into when you are not paying attention. Touching one makes a sound that carries very far and alerts every hunter around you.

**Behaviour:** a patch is invisible until a ping shows it, and then only faintly. Moving into it sets off one very loud noise at that spot. Hunters that hear it come, and come fast (SURUS-085).

**In scope:** a few patches in the prototype, their noise, how they look under a ping, and their settings. **Out of scope:** using a patch on purpose as a lure, patches in other phases, final sound (SURUS-076).

**Start here:** `src/hoarder/water_field.gd` and `src/hoarder/water_pocket.gd` already place things in the sand and make noise when used. Noise goes through `src/rules/noise_bus.gd` with a new kind in `src/rules/noise_event.gd`. Brightness under a ping is set in `src/sound/echo_body.gd`.

**All hunters:** the prototype has one hunter. More than one needs SURUS-056. Send the noise through the noise system, so any number of hunters can hear it, and do not call hunters directly.

**Check it by:** unit tests for placing and setting off a patch, `tools/soak.sh` for how often a patch leads to a catch, and `tools/capture.sh` frames of a patch before, during and after a ping.

**Practice:** surfaces that give you away are established: Thief makes metal and tile floors loud and carpet and grass quiet, according to search excerpts. Thief's floors are plain to see, so hiding the surface is our own twist. Trap design advice says to always leave a clue, which is why a ping must show it.

**OPEN:** its name in the game. The owner's word for the idea comes from Dune, so it cannot be used. Suggestions: ringing sand, bell sand, hollow sand. Suggested working name: ringing sand.
**OPEN, values to tune:** how faint it is, how far the noise carries, how many patches there are and how big. Suggested start: a quarter as bright as rock, 80 metres, 8 patches, 4 metres across.
**OPEN:** can a patch ring again? Suggested default: yes, 5 seconds after you leave it.
**OPEN:** which phases have it? Suggested default: only the hoarder's, until the owner has played it.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A patch cannot be seen without a ping, and a ping shows it clearly fainter than rock but still visible in captured frames
- [ ] #2 Moving into a patch makes one very loud noise at that spot, and a hunter in range goes there, checked in tests
- [ ] #3 The noise goes through the noise system, and a test with two listeners shows that both hear it
- [ ] #4 Patches never overlap the starting place, a water pocket or rock
- [ ] #5 Number, size, faintness and reach are in the data file, and faintness and reach are on sliders in the tuning panel
- [ ] #6 No Dune name appears in code, files or the game, and the chosen name is recorded on this card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Card only. It is not approved for building ahead of the play verdict.
<!-- SECTION:NOTES:END -->
