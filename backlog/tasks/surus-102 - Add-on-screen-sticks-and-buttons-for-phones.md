---
id: SURUS-102
title: Add on-screen sticks and buttons for phones
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-26T05:04:08Z'
updated_date: '2026-12-26T13:39:06Z'
field_updated_at:
  content: '2026-12-26T13:39:06.810Z'
labels:
  - hoarder
  - ui
milestone: m-1
dependencies:
  - SURUS-082
  - SURUS-086
priority: medium
type: feature
ordinal: 24990
workflow_history:
  - at: '2026-12-26T05:04:08Z'
    status: In Progress
  - at: '2026-12-26T05:17:50Z'
    checked: {ac: [1, 2, 3, 4, 5], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The browser build opens on a phone, but nothing there can be played without a keyboard or controller. The owner wants optional on-screen sticks and buttons for the abilities.

**Behaviour:** the controls appear on the first touch, and at once on a phone. They go away when a controller, keyboard or mouse is used, so nobody else sees them. The left stick burrows: a gentle push is quiet, a full push is loud. The right stick steers. Ping, dash and listen sit around the right stick, because the heading holds while that thumb taps. Upgrades and tuning are buttons at the top. Held upright, the phone asks to be turned sideways.

**In scope:** the hoarder prototype in the browser. **Out of scope:** an app for phones, vibration, other phases.

**Start here:** `src/ui/touch_controls.gd` lays it out, `src/ui/touch_button.gd` is one button, and `src/hoarder/player_input.gd` decides which device is in use.

**Check it by:** tests that send real touch events, and the browser build in a phone-sized page with two fingers at once.

**Practice:** Godot's own `VirtualJoystick` and `TouchScreenButton`, which send the same input actions as a controller. Two sticks with the actions by the right thumb is the usual layout for 3D games on phones. Which stick does what is our own choice.

**OPEN:** do phones draw it fast enough? Suggested default: draw the 3D picture at 60 percent of full sharpness on phones, and look at the frame rate in the tuning panel.
**OPEN:** would one stick that burrows by itself be easier? Suggested default: two sticks, because quiet burrowing needs a gentle push.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every ability, all three upgrades and the tuning panel work by touch alone
- [x] #2 Burrowing, steering and an ability work at the same time with three fingers
- [x] #3 A touch never also counts as a mouse click
- [x] #4 The controls appear on touch and disappear for a controller, keyboard or mouse, checked in tests
- [x] #5 Buttons are at least 44 points across on a phone of common size, seen in captured frames
- [ ] #6 The owner has played it on a phone and said keep, change or drop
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
Evidence: tests/integration/test_touch.gd sends real touch events. In the browser build in Chromium, at iPhone 14 and Pixel 7 sizes held sideways, three fingers burrowed, steered and pinged at once, and a tap flipped a switch in the tuning panel. The rows inside the tuning panel are smaller than 44 points. In the browser, Godot's stand-in mouse events for a touch do not always carry the touch mark, so mouse events while a finger is down, or for a second after, count as touch. Not tried on a real phone, in Safari, or with sound, and the frame rate on a phone is unknown.

The owner says two sticks feel fine, which settles that open question. The owner has not yet reported the frame rate on a phone.
<!-- SECTION:NOTES:END -->
