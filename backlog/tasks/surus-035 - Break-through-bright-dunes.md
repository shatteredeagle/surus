---
id: SURUS-035
title: Break through bright dunes
status: To Do
assignee: []
created_date: '2026-12-25T21:10:32Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.344Z'
labels:
  - leviathan
  - sand
milestone: m-2
dependencies:
  - SURUS-027
references:
  - 'Design doc section: How to represent the sand'
priority: medium
type: feature
ordinal: 35000
workflow_history:
  - at: '2026-12-25T21:10:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Going from near darkness to bright dunes that bulge and collapse is the leviathan's big moment. Terrain3D may hold the dune shapes, but the cost of changing them every frame is unknown and must be measured first.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The leviathan can break the surface and dive again without a loading pause
- [ ] #2 Dunes bulge before the breach and collapse after it
- [ ] #3 A measured comparison of Terrain3D and a plain displaced mesh on Godot 4.8 is recorded as a decision
- [ ] #4 Hearing works differently above ground, as agreed in the notes
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
