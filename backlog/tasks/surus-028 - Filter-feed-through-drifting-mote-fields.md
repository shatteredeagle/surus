---
id: SURUS-028
title: Filter feed through drifting mote fields
status: To Do
assignee: []
created_date: '2026-12-25T21:10:29Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.336Z'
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
The leviathan is a filter feeder, like a whale. Chasing prey is not the activity. Skill is planning a route through dense fields.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Passing through a field with the mouth open eats what the mouth covers
- [ ] #2 Fields differ in density, and dense ones are worth a detour
- [ ] #3 Fields drift and recover slowly, so the best route changes
- [ ] #4 Thousands of motes stay at 60 frames per second on the MacBook
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
