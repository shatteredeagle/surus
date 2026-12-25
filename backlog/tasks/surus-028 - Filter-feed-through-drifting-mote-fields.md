---
id: SURUS-028
title: Filter feed through drifting mote fields
status: To Do
assignee: []
created_date: '2026-12-25T21:10:29Z'
updated_date: '2026-12-25T22:28:11Z'
field_updated_at:
  content: '2026-12-25T22:28:11.307Z'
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
- [ ] #1 Passing through a field with the mouth open eats only what the mouth covers, and leaves a visible gap
- [ ] #2 With the mouth closed nothing is eaten
- [ ] #3 Fields differ in density, and a test shows a detour through a dense one extends life more than a straight sparse route
- [ ] #4 Fields drift and recover slowly, at rates set in the data file, so the best route changes
- [ ] #5 At least 5,000 motes are drawn without one node each, and the frame time in a scripted run is recorded in the notes
- [ ] #6 The player can always see how much energy is left
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
