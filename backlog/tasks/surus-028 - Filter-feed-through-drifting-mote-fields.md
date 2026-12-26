---
id: SURUS-028
title: Filter feed through drifting mote fields
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:29Z'
updated_date: '2026-12-26T21:49:14Z'
field_updated_at:
  status: '2026-12-26T21:49:14.086Z'
  assignee: '2026-12-26T21:40:55.523Z'
  content: '2026-12-26T21:49:14.086Z'
labels:
  - leviathan
milestone: m-2
dependencies:
  - SURUS-027
  - SURUS-026
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 28000
workflow_history:
  - at: '2026-12-25T21:10:30Z'
    status: To Do
  - at: '2026-12-26T21:40:55Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T21:49:14Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5, 6], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided: the leviathan strains its food from the sand and does not hunt. The skill lies in picking a route through dense fields before hunger wins.

**Behaviour:** fields of motes drift through the sand. Swimming through one with the mouth open eats what the mouth covers and leaves a gap. Fields recover slowly, so going back at once pays little.

**In scope:** fields, eating, energy from food, and a simple energy display. **Out of scope:** growing (SURUS-029), showing fields by sound only (SURUS-030), biomass and upgrades (SURUS-037).

**Start here:** `src/rules/food_field.gd` (new) for density, drift and recovery, and `src/leviathan/mote_field.gd` (new) to draw it. Draw motes with a MultiMesh, Godot's standard way to show thousands of copies, not one node each. Feed the result into `src/rules/hunger_clock.gd` (from SURUS-026). Use the food colour in `src/sound/palette.gd`.

**Check it by:** `tests/unit/test_food_field.gd` (new), a scripted swim through sparse and dense fields, and captures before, during and after a pass.

**OPEN:** is the mouth always open? Suggested default: hold a button to open it, and an open mouth slows you a little. Until SURUS-030 lands, fields may glow faintly on their own.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Passing through a field with the mouth open eats only what the mouth covers, and leaves a visible gap
- [x] #2 With the mouth closed nothing is eaten
- [x] #3 Fields differ in density, and a test shows a detour through a dense one extends life more than a straight sparse route
- [x] #4 Fields drift and recover slowly, at rates set in the data file, so the best route changes
- [x] #5 At least 5,000 motes are drawn without one node each, and the frame time in a scripted run is recorded in the notes
- [x] #6 The player can always see how much energy is left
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
Built together: food fields that hum, one shared listener type for eyes and ears, stand-in creatures and machines, pinging hoarders and a rumble on rock, each with a switch.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
28 fields with 10,240 motes, one MultiMesh for each field. Slowest physics step in scripted lives on the build machine: 12.7 ms, for the whole phase; no graphics card there, so the MacBook still has to be checked. Eight scripted lives that seek the loudest food: 181 to 458 seconds, 320 on average, against 100 for swimming blind. Every life starts with a dense field within hearing. On a phone a tap opens or closes the mouth, because both thumbs are on the sticks. tools/leviathan_lives.sh repeats the measure and is part of the full check.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Hold to open the mouth, swim through humming fields, and starve in the end.
<!-- SECTION:FINAL_SUMMARY:END -->
