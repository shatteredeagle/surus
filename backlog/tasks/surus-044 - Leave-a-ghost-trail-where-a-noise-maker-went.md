---
id: SURUS-044
title: Leave a ghost trail where a noise-maker went
status: To Do
assignee: []
created_date: '2026-12-25T21:10:35Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.360Z'
labels:
  - sound-sense
  - homemade
milestone: m-3
dependencies:
  - SURUS-042
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 44000
workflow_history:
  - at: '2026-12-25T21:10:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided as a permanent upgrade: after the echo fades, a faint outline shows which way the thing went. The combination is homemade. It must draw from the last heard position and direction, because reading the live position would make it a cheat.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 After an echo fades, a faint outline shows its last heard place and direction
- [ ] #2 A maker that turns after going silent leaves a wrong ghost, and a test proves it
- [ ] #3 It is bought once with permanent currency and works in both later phases
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
