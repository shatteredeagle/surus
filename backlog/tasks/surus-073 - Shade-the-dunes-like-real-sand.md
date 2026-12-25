---
id: SURUS-073
title: Shade the dunes like real sand
status: To Do
assignee: []
created_date: '2026-12-25T21:10:46Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.412Z'
labels:
  - art
  - sand
milestone: m-7
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Checked against established practice'
priority: medium
type: feature
ordinal: 73000
workflow_history:
  - at: '2026-12-25T21:10:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Journey's sand is well documented: grain, rim light, glitter and ripples. Use the methods, not that game's look.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Grain, rim light, glitter and wind ripples each work and can be tuned separately
- [ ] #2 It does not shimmer when the camera moves
- [ ] #3 The look is clearly its own next to Journey
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
