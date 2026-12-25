---
id: SURUS-055
title: Merge the hoarders into the leviathan
status: To Do
assignee: []
created_date: '2026-12-25T21:10:39Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.379Z'
labels:
  - hoarder
  - leviathan
milestone: m-5
dependencies:
  - SURUS-052
  - SURUS-053
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 55000
workflow_history:
  - at: '2026-12-25T21:10:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided: the phase ends when the hoarders come together, and the hunger clock starts at that moment. It is the turning point from prey to power.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The player can see how close the merge is
- [ ] #2 The merge is a player-triggered moment, not a surprise cut
- [ ] #3 The leviathan's hunger clock starts exactly at the merge
- [ ] #4 The number of merged hoarders affects the starting reserve
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
