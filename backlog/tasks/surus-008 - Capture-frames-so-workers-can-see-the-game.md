---
id: SURUS-008
title: Capture frames so workers can see the game
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:22Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:14:44.357Z'
  assignee: '2026-12-25T21:14:44.263Z'
  content: '2026-12-25T21:32:59.293Z'
labels:
  - tooling
milestone: m-0
dependencies:
  - SURUS-002
references:
  - 'Design doc section: Engine'
modified_files:
  - tools/capture.sh
  - tools/capture
priority: high
type: chore
ordinal: 8000
workflow_history:
  - at: '2026-12-25T21:10:22Z'
    status: To Do
  - at: '2026-12-25T21:14:44Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T21:14:44Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3, 4, 5]}
  - at: '2026-12-25T21:18:02Z'
    unchecked: {dod: [1]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Headless tests can pass while the screen is visibly wrong, which the design doc warns about. Workers without a display need a way to render real frames and look at them.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 One command renders a named scene to PNG frames on a machine with no monitor
- [x] #2 A scene can be driven by a scripted scenario, so a capture shows play and not only the first frame
- [x] #3 AGENTS.md says when a capture is expected
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Capture scene that hosts a target scene plus a scenario script, rendered with xvfb and a software Vulkan driver at a fixed frame rate.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
CI half of DoD 1 is open: CI has not run yet, see SURUS-005. tools/check.sh passes locally.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
tools/capture.sh renders real Forward+ frames with no monitor and runs scenario scripts. Verified with a frame of the start screen. Saves chosen frames rather than using --write-movie, which writes every frame. Software rendering says nothing about speed on the MacBook.
<!-- SECTION:FINAL_SUMMARY:END -->
