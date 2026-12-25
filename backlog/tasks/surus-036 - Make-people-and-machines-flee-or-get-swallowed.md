---
id: SURUS-036
title: Make people and machines flee or get swallowed
status: To Do
assignee: []
created_date: '2026-12-25T21:10:32Z'
updated_date: '2026-12-25T22:27:41Z'
field_updated_at:
  content: '2026-12-25T22:27:41.579Z'
labels:
  - leviathan
  - proposed
milestone: m-2
dependencies:
  - SURUS-035
  - SURUS-030
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 36000
workflow_history:
  - at: '2026-12-25T21:10:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Everyone is afraid of you now. People and machines on the surface show the leviathan's power. They are proposed as scenery you swallow by accident. They are not food, so they must never become the best way to live longer.

**In scope:** surface people and machines that hear, flee, make noise and can be swallowed. **Out of scope:** hunters that fight back (SURUS-069), hunters of the hoarder (SURUS-056), final models (SURUS-075).

**Start here:** `src/hoarder/walker.gd` already crosses the surface and makes footstep noises. The hunter in `src/rules/hunter_brain.gd` shows how to react to a heard place. Make a fleeing version of that in `src/rules/flee_brain.gd` (new). The leviathan must itself make noise on the shared bus in `src/rules/noise_bus.gd`, louder with speed.

**Check it by:** `tests/unit/test_flee_brain.gd` (new), a test that swallowing leaves energy unchanged, and captures of a breach near a camp.

**OPEN:** are children among those who can be swallowed? Suggested default: no. In this phase show only adults and machines, and show no gore.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Surface people and machines run away from where they heard the leviathan, not from its live position
- [ ] #2 Those caught in the open mouth are swallowed and give no energy, growth or currency, checked in a test
- [ ] #3 Fleeing makes noise that the leviathan can hear and see
- [ ] #4 They calm down some time after the leviathan has gone quiet
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
