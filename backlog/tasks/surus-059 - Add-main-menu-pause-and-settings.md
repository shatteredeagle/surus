---
id: SURUS-059
title: Add main menu, pause and settings
status: To Do
assignee: []
created_date: '2026-12-25T21:10:40Z'
updated_date: '2026-12-26T14:22:58Z'
field_updated_at:
  content: '2026-12-26T14:22:58.392Z'
labels:
  - ui
milestone: m-5
dependencies:
  - SURUS-052
references:
  - 'Design doc section: First prototype'
priority: medium
type: feature
ordinal: 59000
workflow_history:
  - at: '2026-12-25T21:10:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Until now the game starts straight in play and quits with Escape. It needs a front door before anyone else can play without help.

**In scope:** start, continue, pause, settings and quit. **Out of scope:** rebinding controls (SURUS-060), accessibility options (SURUS-061), final look and names (SURUS-071, SURUS-072).

**Start here:** `src/ui/main_menu.gd` (new), `src/ui/pause_menu.gd` (new) and `src/ui/settings.gd` (new), opened by `src/main/game.tscn` (from SURUS-052). Use Godot's own controls and focus system, so a controller works without extra code. Escape is handled in `src/hoarder/player_input.gd`. The browser must never quit. Store settings beside the save, through `src/save/save_store.gd` (from SURUS-045), but in their own file. Pausing uses the scene tree's pause. `src/sound/echo_field.gd` already stops its own clock then.

**Check it by:** tests that hunger, echoes and hunters stand still while paused, a full menu trip with simulated controller events, and captures of each screen.

**OPEN:** what "continue" does. Suggested default: it returns to the life in progress, at the start of the next run, because progress is saved between runs (SURUS-045). **OPEN:** does the tuning panel stay? Suggested default: only in development builds.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Start, continue, pause, settings and quit work with mouse, with keyboard and with a gamepad alone
- [ ] #2 Starting over asks first when it would erase progress
- [ ] #3 Volume, mouse sensitivity, inverted look and window mode are saved and survive a restart
- [ ] #4 Pausing stops every clock, including hunger, echoes and hunters, checked in a test
- [ ] #5 Losing window focus pauses the game
- [ ] #6 In the browser there is no quit entry, and the mouse is free in every menu
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
