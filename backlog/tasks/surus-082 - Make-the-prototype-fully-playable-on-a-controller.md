---
id: SURUS-082
title: Make the prototype fully playable on a controller
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:47:10Z'
updated_date: '2026-12-25T21:52:48Z'
field_updated_at:
  status: '2026-12-25T21:48:13.786Z'
  content: '2026-12-25T21:52:48.745Z'
labels:
  - hoarder
  - ui
milestone: m-1
dependencies:
  - SURUS-019
  - SURUS-020
modified_files:
  - src/hoarder/player_input.gd
  - src/rules/stick_response.gd
  - src/ui/input_hints.gd
  - src/ui/tuning_panel.gd
  - project.godot
priority: high
type: feature
ordinal: 22500
workflow_history:
  - at: '2026-12-25T21:47:10Z'
    status: To Do
  - at: '2026-12-25T21:48:13Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T21:51:51Z'
    checked: {ac: [1, 2, 3, 4, 5], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Early play feedback: burrowing feels good, but steering on a trackpad is not ideal, so a controller was asked for. Sticks and buttons were partly mapped before, but the screen named only keyboard keys, the tuning sliders could not be reached, and pressing B twice quit the game because Godot's built-in cancel action includes it. Rebinding and full menus stay in SURUS-060.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Steering, burrowing, pinging, listening, upgrades and every tuning control work with a controller alone
- [x] #2 On-screen hints follow the device last used and name the buttons for Xbox, PlayStation and Nintendo layouts
- [x] #3 Small stick movements steer finely, and stick and mouse speed are live sliders
- [x] #4 Up and down steering can be inverted while playing
- [x] #5 No controller button can quit the game by accident
- [ ] #6 Someone has played it with a real controller on the MacBook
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
Keep Godot's input actions. Swap the built-in cancel action for an Escape-only one, add a response curve and speed for the stick, let the D-pad drive the tuning panel while it is open, and switch on-screen hints by last-used device.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Tested with simulated controller events only, no physical controller. The last criterion waits for a real one on the MacBook. A power curve on the stick and hints by last-used device are established patterns. CI has not run; tools/check.sh passes.

The controller to be used for the real test is an 8BitDo with the Xbox layout.
<!-- SECTION:NOTES:END -->
