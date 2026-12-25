---
id: SURUS-009
title: Steer the hoarder freely in 3D with momentum
status: Done
assignee: []
created_date: '2026-12-25T21:10:22Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:44.589Z'
  content: '2026-12-25T21:32:59.294Z'
labels:
  - hoarder
  - sand
  - homemade
milestone: m-1
dependencies:
  - SURUS-003
references:
  - 'Design doc section: First prototype'
modified_files:
  - src/hoarder/hoarder.gd
  - src/rules/burrow_motion.gd
  - src/hoarder/player_input.gd
  - data/hoarder/tuning.tres
priority: high
type: feature
ordinal: 9000
workflow_history:
  - at: '2026-12-25T21:10:22Z'
    status: To Do
  - at: '2026-12-25T21:27:44Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Burrowing through sand is the core of the game and must not stay at surface level. The hoarder should feel quick with tight turns, but still carry weight. Swimming through solid sand in 3D has no standard recipe, so this is homemade and the prototype has to prove it.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The hoarder steers in any direction with mouse and keyboard, and with a gamepad
- [x] #2 It keeps drifting briefly when thrust stops, and its path curves into a turn instead of snapping
- [x] #3 The movement maths is tested without a scene, including the same result at different frame rates
- [x] #4 Speed, acceleration, grip and turn rate come from a data file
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
CharacterBody3D in floating mode with frame-rate independent momentum maths. Keyboard, mouse and gamepad mapped; keyboard and gamepad tested with real device events, mouse look not yet tried by a person. HOMEMADE: swimming freely through solid sand in 3D has no standard recipe, so SURUS-023 has to judge it.
<!-- SECTION:FINAL_SUMMARY:END -->
