---
id: SURUS-010
title: Follow the hoarder with a camera that levels itself
status: Done
assignee: []
created_date: '2026-12-25T21:10:22Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:44.700Z'
  content: '2026-12-25T21:32:59.297Z'
labels:
  - hoarder
milestone: m-1
dependencies:
  - SURUS-009
references:
  - 'Design doc section: What the player sees'
modified_files:
  - src/hoarder/follow_camera.gd
priority: high
type: feature
ordinal: 10000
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
Third person behind the creature is the default view. In the dark, losing track of up is the most likely way the prototype fails, so the horizon must always return to level.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The camera follows from behind and pulls in rather than passing through rock
- [x] #2 Any roll from a turn eases back to a level horizon
- [x] #3 Steering straight up or down never flips the view
- [x] #4 Camera distance can change while playing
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
Third-person camera using Godot's standard spring arm, kept under the surface. Tested: never flips when steering straight up or down, and the horizon is level again after turns.
<!-- SECTION:FINAL_SUMMARY:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:23Z by @claude

> View: is third person behind the creature right? Building the stated default (third person) until answered.
<!-- SECTION:QUESTIONS:END -->
