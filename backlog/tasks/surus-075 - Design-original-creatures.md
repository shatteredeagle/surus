---
id: SURUS-075
title: Design original creatures
status: To Do
assignee: []
created_date: '2026-12-25T21:10:47Z'
updated_date: '2026-12-25T22:27:47Z'
field_updated_at:
  content: '2026-12-25T22:27:47.733Z'
labels:
  - art
milestone: m-7
dependencies:
  - SURUS-063
  - SURUS-071
references:
  - 'Design doc section: Lore check and names'
priority: medium
type: feature
ordinal: 75000
workflow_history:
  - at: '2026-12-25T21:10:47Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The game needs its own creatures, above all its own leviathan. It must not be modelled on the worms from the books or films. A creature people can recognise by its outline also helps in the dark.

**In scope:** models, movement and stand-in replacements for the mote, hoarder, leviathan and both kinds of hunter. **Out of scope:** the names (SURUS-071), sounds (SURUS-076), sand and rock (SURUS-072 to SURUS-074).

**Start here:** the present shapes are built in code, in `src/hoarder/hoarder.gd` and `src/hoarder/hunter.gd`, and in the leviathan and mote scenes. New models go in `assets/creatures/` (new). They are drawn through `src/sound/echo_body.gd`, so they must read well when lit only by an echo. Record sources in `assets/CREDITS.md` (new).

**Check it by:** captures of each creature as a black outline, lit by an echo, and in motion.

**OPEN:** the design of each creature. Suggested default: three outline sketches for each, and the owner picks one on this card before any modelling. **Suggested direction:** build the leviathan around filter feeding, with a wide, soft mouth like a whale's and no ring of teeth.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The owner has picked an outline for each creature, and the choice is recorded on this card
- [ ] #2 The mote, hoarder, leviathan and both hunters have original models and movement, and no stand-in shapes remain
- [ ] #3 The leviathan's outline differs clearly from the film and book-cover worms, compared side by side, and the owner agrees
- [ ] #4 Each creature can be told apart in a capture lit only by an echo
- [ ] #5 Sources and licences are recorded for everything not made here
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
