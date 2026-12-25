---
id: SURUS-036
title: Make people and machines flee or get swallowed
status: To Do
assignee: []
created_date: '2026-12-25T21:10:32Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.345Z'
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
Everyone is afraid of you now. They show the leviathan's power and are not food, so they must not become the best way to live longer.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Surface people and machines run when they hear the leviathan
- [ ] #2 Those caught in the open mouth are swallowed and give no energy
- [ ] #3 Fleeing makes noise that the leviathan can hear
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
