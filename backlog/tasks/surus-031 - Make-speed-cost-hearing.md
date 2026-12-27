---
id: SURUS-031
title: Make speed cost hearing
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-27T00:38:48Z'
field_updated_at:
  status: '2026-12-27T00:38:48.936Z'
  assignee: '2026-12-27T00:25:25.735Z'
  content: '2026-12-27T00:38:48.936Z'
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
  - at: '2026-12-27T00:25:25Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T00:38:48Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3, 4, 5]}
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
- [x] #1 Hearing range shrinks smoothly as speed rises, following a curve in the data file, and returns when slowing
- [x] #2 What is seen and what is heard use the same range, checked in a test
- [x] #3 The player can see and hear the loss as it happens, without reading a number
- [x] #4 The cue does not flicker at a steady speed
- [x] #5 Strength is a live slider, and zero turns the effect off fully
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
SpeedHearing rule from smoothed speed; LeviathanEars applies it, so eyes and ears share it; dark streaked edges and a rushing sound as cue; slider; scripted lives at several speeds.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Top speed leaves 35 percent of hearing, along a curve of 1.5. Scripted lives, 8 of each, average seconds and motes a minute. Steady thrust 0.35: 332 and 164. 0.5: 316 and 214. 0.75: 185 and 232. 1.0: 131 and 257. Slowing to choose the next meal and then swimming at 0.5: 398 and 237; at 0.75: 312 and 212; at 1.0: 306 and 266. So stopping to listen pays at every speed. The steady 0.75 player lived 320 seconds before this card. The rushing sound was not listened to by a person.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Speed drowns out the world, for eyes and ears alike, with dark streaked edges and a rush of sand as the sign.
<!-- SECTION:FINAL_SUMMARY:END -->
