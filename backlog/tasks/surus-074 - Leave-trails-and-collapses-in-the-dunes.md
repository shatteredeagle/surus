---
id: SURUS-074
title: Leave trails and collapses in the dunes
status: To Do
assignee: []
created_date: '2026-12-25T21:10:46Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.414Z'
labels:
  - art
  - sand
milestone: m-7
dependencies:
  - SURUS-073
references:
  - 'Design doc section: How to represent the sand'
priority: medium
type: feature
ordinal: 74000
workflow_history:
  - at: '2026-12-25T21:10:47Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Established method: a trail texture records how far sand is pushed, with a detailed mesh near the player only. It replaces the simple bulge from the prototype.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The leviathan and hoarder leave trails that settle over time
- [ ] #2 Trails persist beyond the camera's view for at least a minute
- [ ] #3 The cost per frame is measured on the MacBook and recorded
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
