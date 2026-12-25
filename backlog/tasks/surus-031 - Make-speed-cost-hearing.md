---
id: SURUS-031
title: Make speed cost hearing
status: To Do
assignee: []
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-25T22:28:11Z'
field_updated_at:
  content: '2026-12-25T22:28:11.394Z'
labels:
  - leviathan
  - sound-sense
milestone: m-2
dependencies:
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: high
type: feature
ordinal: 31000
workflow_history:
  - at: '2026-12-25T21:10:31Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A fast leviathan gets to its meal earlier, but a slow one knows where the meal after that is. The owner has decided on this push and pull and likes it. Only its strength is open.

**Behaviour:** as speed rises, hearing range shrinks smoothly. Distant things fall silent and dark first. Slow down and the world opens up again.

**In scope:** the curve, its effect on sight and sound, a visible cue and a slider. **Out of scope:** music that swells with speed (SURUS-062).

**Start here:** `loudness_at` in `src/rules/noise_event.gd` already takes a hearing factor. Work the factor out in `src/rules/speed_hearing.gd` (new), from smoothed speed as a share of top speed. Feed it to `src/sound/echo_field.gd` and to the distance limit in `src/hoarder/noise_audio.gd`, so eyes and ears always agree. The curve goes in `data/leviathan/tuning.tres` (from SURUS-027).

**Check it by:** `tests/unit/test_speed_hearing.gd` (new), and captures of the same spot at rest and at full speed.

**OPEN:** the strength. Suggested default: at top speed the range falls to 35 percent. **OPEN:** the cue. Suggested default: the edges of the view darken and a rushing sand noise rises.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Hearing range shrinks smoothly as speed rises, following a curve in the data file, and returns when slowing
- [ ] #2 What is seen and what is heard use the same range, checked in a test
- [ ] #3 The player can see and hear the loss as it happens, without reading a number
- [ ] #4 The cue does not flicker at a steady speed
- [ ] #5 Strength is a live slider, and zero turns the effect off fully
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
