---
id: SURUS-082
title: Make the prototype fully playable on a controller
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:47:10Z'
updated_date: '2026-12-25T23:45:27Z'
field_updated_at:
  status: '2026-12-25T21:48:13.786Z'
  labels: '2026-12-25T22:26:47.479Z'
  content: '2026-12-25T23:45:27.997Z'
labels:
  - hoarder
  - ui
  - homemade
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
  - tools/web/controller_fix.js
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
  - at: '2026-12-25T22:33:20Z'
    unchecked: {ac: [1]}
  - at: '2026-12-25T23:45:27Z'
    checked: {ac: [6]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Early play feedback: burrowing feels good, but steering on a trackpad is not ideal, so a controller was asked for. Sticks and buttons were partly mapped before, but the screen named only keyboard keys, the tuning sliders could not be reached, and pressing B twice quit the game because Godot's built-in cancel action includes it. Rebinding and full menus stay in SURUS-060.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Steering, burrowing, pinging, listening, upgrades and every tuning control work with a controller alone
- [x] #2 On-screen hints follow the device last used and name the buttons for Xbox, PlayStation and Nintendo layouts
- [x] #3 Small stick movements steer finely, and stick and mouse speed are live sliders
- [x] #4 Up and down steering can be inverted while playing
- [x] #5 No controller button can quit the game by accident
- [x] #6 Someone has played it with a real controller on the MacBook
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

First real play with an 8BitDo over Bluetooth, in a Firefox-based browser on the Mac: the sticks did the wrong things. That browser hands unknown controllers over raw, with the D-pad as the first axis, so every stick arrived one place late. tools/web/controller_fix.js translates them to the browser standard layout before Godot looks. Homemade, but modelled on how Firefox translates pads it knows; Godot's own mappings cannot describe a D-pad that is an axis. Stick order comes from the play report, button order from SDL's controller database. The trigger order and exact model still need the real controller. Copy values now includes the controller's name.

Checked against sources. The controller is an Ultimate 2C Wireless over Bluetooth. Firefox's macOS code has no entry for 8BitDo and numbers axes in the order the hardware lists them, D-pad included. Chromium's macOS table has this model over Bluetooth (301b) with the same button numbers as our fix, the same four stick axes, and right trigger on the accelerator. SDL's macOS entry for 301b agrees. Godot 4.8 has no web mapping for 8BitDo. The fix covers every 8BitDo product number, not only 301b. Not provable without the real controller: that the D-pad is listed first (inferred from the play report, which it fits) and that the right trigger is listed before the left. If the triggers are swapped, the right one still works as an on or off button.

Second real play, still in Waterfox: better, but left and right on the right stick still tilt up and down. At the owner's request there is now a readout page (tools/web/controller.html, published as controller.html) that records what each control really sends, raw and translated. No further mapping change until that readout comes back.

Owner's readout from the real 8BitDo Ultimate 2C over Bluetooth in Waterfox on the Mac, build 1be8d63: all 22 controls correct, including both sticks, the D-pad and the triggers. The mapping needs no change. The earlier wrong stick may have been an old cached copy. The owner has since played the hazards with the controller. Criterion 1 waits for the owner to confirm both sticks in the game itself.
<!-- SECTION:NOTES:END -->
