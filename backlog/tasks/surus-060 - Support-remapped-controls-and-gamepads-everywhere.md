---
id: SURUS-060
title: Support remapped controls and gamepads everywhere
status: To Do
assignee: []
created_date: '2026-12-25T21:10:41Z'
updated_date: '2026-12-25T22:27:45Z'
field_updated_at:
  content: '2026-12-25T22:27:45.200Z'
labels:
  - ui
milestone: m-5
dependencies:
  - SURUS-059
references:
  - 'Design doc section: Open questions'
priority: medium
type: feature
ordinal: 60000
workflow_history:
  - at: '2026-12-25T21:10:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Steering in 3D is personal, and rebinding is a basic accessibility need. The prototype works on a controller already (SURUS-082). This card lets every player choose their own buttons, in every phase and menu.

**In scope:** a rebinding screen, stored bindings, and hints that follow them. **Out of scope:** stick speed, curve and inverted look, which exist already, and touch screens.

**Start here:** Godot's own input map is the established way, and actions are listed in `project.godot`. Add `src/ui/rebind_screen.gd` (new) inside the settings from SURUS-059, and store only the changes, next to the other settings. `src/ui/input_hints.gd` has fixed button names, so it must read the current binding instead. Each phase reads input through `src/hoarder/player_input.gd` or the shared version made in SURUS-027.

**Check it by:** more cases in `tests/unit/test_controller.gd` and `tests/integration/test_player_input.gd`, and a capture of the screen for each controller maker.

**OPEN:** what happens when a button is already in use. Suggested default: swap the two and say so. **Needs a person:** a full life on a real controller. Ask the owner on this card.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every action can be rebound on keyboard and gamepad, and survives a restart
- [ ] #2 A player cannot lock themselves out: pause and menu movement always keep a working button, and one entry restores the defaults
- [ ] #3 On-screen hints show the device in use and the buttons as they are now bound
- [ ] #4 Two actions never silently share a button
- [ ] #5 A full life can be played on a gamepad alone, including the menus, and a person has tried it
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
