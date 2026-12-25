---
id: SURUS-086
title: Add a dash that is fast and loud
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:38:14Z'
updated_date: '2026-12-25T22:54:16Z'
field_updated_at:
  status: '2026-12-25T22:42:40.918Z'
  assignee: '2026-12-25T22:42:40.918Z'
  content: '2026-12-25T22:54:16.366Z'
labels:
  - hoarder
milestone: m-1
dependencies:
  - SURUS-009
  - SURUS-012
  - SURUS-085
priority: high
type: feature
ordinal: 24600
workflow_history:
  - at: '2026-12-25T22:38:14Z'
    status: To Do
  - at: '2026-12-25T22:42:40Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T22:54:16Z'
    checked: {ac: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The hoarder needs a way to get out of trouble that also causes trouble. The owner asked for a dash, and it must be loud: dashing is what stirs the hunters up again after a quiet spell.

**Behaviour:** one press gives a short burst of speed in the direction you face, then your normal weight returns. It makes a loud noise on the noise system, so a hunter that hears it comes faster (SURUS-085).

**In scope:** the dash, its noise, its button, the on-screen hints and its sliders. **Out of scope:** upgrades for the dash, hunters going dark (SURUS-088), and any dash for the leviathan.

**Start here:** `src/rules/burrow_motion.gd` holds movement rules. `src/hoarder/player_input.gd` and `project.godot` hold the buttons, and `src/ui/input_hints.gd` the hints. Settings go in `src/rules/hoarder_tuning.gd` and `data/hoarder/tuning.tres`.

**Check it by:** unit tests for the burst and its wait time, then a real play session with a keyboard and a controller.

**Practice:** moving fast being louder than moving slowly is a standard stealth rule. In Mark of the Ninja walking is silent and running makes noise that guards hear, according to search excerpts from its reviews.

**OPEN, values to tune:** speed, length and loudness. Suggested start: twice full burrowing speed, 0.35 seconds, as loud as a ping.
**OPEN:** what it costs. Suggested default: a 2 second wait, and no water.
**OPEN:** the button. Suggested default: Shift on the keyboard and X on the controller (Square on PlayStation). Both are free today.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 One press moves the hoarder faster than full burrowing speed for a set time in the direction it faces, then it settles back smoothly
- [x] #2 A dash makes one loud noise on the noise system, and a hunter in range goes to where the dash started
- [x] #3 It cannot be repeated until its wait time is over, checked in tests
- [x] #4 It works from the keyboard and the controller, and the on-screen hints show the right button for each
- [x] #5 Speed, length, wait time and loudness are in the data file and on sliders in the tuning panel
- [ ] #6 The owner has played it and said whether it feels good
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Dependencies checked against the code: movement (009), noise (012), the play verdict (024), and the hunter speed rule (085), which gives the dash its risk.

The owner approved building this before the play verdict on SURUS-023, so that the test build includes it. It no longer waits for SURUS-024.

Checked with tools/check.sh (74 tests), captures from tools/capture/hunter_ripples.gd and the browser build. Shift on the keyboard, X on Xbox-style pads, Square on PlayStation. Twice full speed for 0.35 s, then 2 s before the next one, as loud as a ping, heard within 30 m. Still open: the owner plays it.
<!-- SECTION:NOTES:END -->
