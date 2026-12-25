---
id: SURUS-011
title: Build a gray-box underground with rock and landmarks
status: Done
assignee: []
created_date: '2026-12-25T21:10:23Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:44.819Z'
  content: '2026-12-25T21:32:59.301Z'
labels:
  - hoarder
  - sand
milestone: m-1
dependencies:
  - SURUS-009
references:
  - 'Design doc section: First prototype'
modified_files:
  - src/hoarder/hoarder_world.gd
  - tools/capture/landmarks.gd
priority: high
type: feature
ordinal: 11000
workflow_history:
  - at: '2026-12-25T21:10:23Z'
    status: To Do
  - at: '2026-12-25T21:27:44Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Reviews of similar games complain that dark places look alike and are hard to navigate. One pass condition is finding your way back, which needs distinct places from the start. Plain shapes only.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The play space has solid rock that stops the hoarder without trapping it
- [x] #2 At least five areas each have a landmark shape found nowhere else
- [x] #3 The layout is the same every time the game starts
- [x] #4 The hoarder cannot leave the play space
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
DoD 1: tools/check.sh passes locally; CI has not run yet, see SURUS-005.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Fixed-seed gray box, 140 by 140 by 42 metres, with five landmarks: spires, rings, floating stairs, a clutch of balls and crossed beams. Captured frames show each is distinct. Tested: same layout each time, rock stops but does not trap, no way out.
<!-- SECTION:FINAL_SUMMARY:END -->
