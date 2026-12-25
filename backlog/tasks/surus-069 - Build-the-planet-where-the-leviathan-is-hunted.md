---
id: SURUS-069
title: Build the planet where the leviathan is hunted
status: To Do
assignee: []
created_date: '2026-12-25T21:10:44Z'
updated_date: '2026-12-25T22:28:11Z'
field_updated_at:
  content: '2026-12-25T22:28:11.822Z'
labels:
  - planets
  - leviathan
milestone: m-6
dependencies:
  - SURUS-068
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 69000
workflow_history:
  - at: '2026-12-25T21:10:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner's example of a later planet: relaxed early phases, then the leviathan must escape while still finding food. Losing power only stings once you have had it, so this planet has to come late.

**Behaviour:** hunters above and in the sand follow the leviathan's noise. Speed gets you away but makes you loud and deaf. Slowing down now also hides you.

**In scope:** one planet file, and hunters of the leviathan. **Out of scope:** weapons or fighting for the player, and changes to other planets.

**Start here:** `src/rules/hunter_brain.gd` already chases only heard places. Give it a second set of numbers in `data/leviathan/hunters/` (new), and a body in `src/leviathan/leviathan_hunter.gd` (new). The leviathan's own noise grows with speed (from SURUS-036). The planet file is `data/planets/hunted.tres` (new), made as in SURUS-064 and SURUS-068.

**Check it by:** `tests/unit/test_hunter_brain.gd` with the new numbers, a scripted leviathan that charges all the time against one that slows down, and captures of a chase.

**OPEN:** what a catch costs. Suggested default: a large bite of energy, so that hunger stays the only way a run ends. **OPEN:** which planet number this is. Suggested default: the third.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The mote and hoarder phases are more relaxed than on the first planet, with the scripted numbers in the notes
- [ ] #2 Hunters track the leviathan only by its noise, and a test shows one loses a leviathan that slowed down and turned
- [ ] #3 Escaping always leaves a way to food: a scripted careful player lives at least half as long as on the first planet
- [ ] #4 A catch costs what the data says and ends the run at most through hunger
- [ ] #5 The planet cannot be reached before the second planet is finished
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
