---
id: SURUS-027
title: Move a huge leviathan with momentum and wide turns
status: To Do
assignee: []
created_date: '2026-12-25T21:10:29Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.335Z'
labels:
  - leviathan
milestone: m-2
dependencies:
  - SURUS-024
references:
  - 'Design doc section: Sand'
  - view and graphics
priority: high
type: feature
ordinal: 27000
workflow_history:
  - at: '2026-12-25T21:10:29Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The leviathan should feel clearly different from the hoarder: huge momentum, wide turns, in control. Each phase gets its own scene and unit scale, because one shared world from speck to giant would break number precision.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The leviathan has its own scene with its own scale, staying within Godot's recommended distance from the origin
- [ ] #2 A segmented body follows the path of the head
- [ ] #3 Turning around takes visibly longer and wider than for the hoarder
- [ ] #4 The camera sits much farther back and still levels itself
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
