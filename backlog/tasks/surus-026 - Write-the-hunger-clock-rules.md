---
id: SURUS-026
title: Write the hunger clock rules
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-26T15:15:51Z'
field_updated_at:
  status: '2026-12-26T15:15:51.493Z'
  assignee: '2026-12-26T15:09:47.379Z'
  content: '2026-12-26T15:15:51.493Z'
  labels: '2026-12-26T15:15:51.493Z'
labels:
  - economy
  - leviathan
  - homemade
milestone: m-2
dependencies:
  - SURUS-024
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 26000
workflow_history:
  - at: '2026-12-25T21:10:29Z'
    status: To Do
  - at: '2026-12-26T15:09:47Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T15:15:51Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5, 6, 7], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
From the moment the leviathan forms, time is limited. It must keep eating to live. That clock turns power into tension, so its rules must be right before any scene uses them.

**Behaviour:** energy falls all the time, faster with speed, with body size and with time lived. The owner settled that hunger always forces the burst in the end, so no amount of food may keep a life going for ever. Eating adds energy up to a limit that grows with size. At zero the run ends, once. The idea of a limited time is decided. The cost of speed and size is proposed. A drain that grows with time is an established way to do this: in Nodebuster it drains "faster and faster the longer you stay".

**In scope:** rules, data and tests only. **Out of scope:** the scene (SURUS-027), eating fields (SURUS-028), growing (SURUS-029), the burst (SURUS-038).

**Start here:** `src/rules/hunger_clock.gd` (new), `src/rules/hunger_tuning.gd` (new), `data/leviathan/hunger.tres` (new) and `tests/unit/test_hunger_clock.gd` (new). Copy the pattern of `src/rules/hunter_brain.gd`: a plain object with a tick method, and a typed Resource for its numbers. Make the result independent of frame rate, as `src/rules/burrow_motion.gd` does.

**Check it by:** unit tests that run a route as a list of speeds and meals.

**OPEN:** how long a first leviathan life lasts (see also SURUS-058). Suggested default: about 90 seconds without food at cruising speed, and about 5 minutes on a fair route.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Energy falls over time, and tests show it falls faster with more speed and with more size
- [x] #2 Eating restores energy up to a limit set by size, and never above it
- [x] #3 A test computes life expectancy for a given route of speeds and meals, without a scene
- [x] #4 The same route gives the same life expectancy at 30 and 120 steps per second, within one percent
- [x] #5 Running out reports the end of the run exactly once, and eating afterwards does not revive it
- [x] #6 All rates live in the data file
- [x] #7 With unlimited food, a life still ends, within a time set in the data file, checked in a test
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
HungerClock and HungerTuning: drain from speed, size and age; a reserve that shrinks to nothing at the longest life. Tests over routes.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Drain that grows with time is the established method. The reserve that shrinks to nothing at the longest life is homemade: it is what makes the limit certain with unlimited food. Tested lives: 80 to 100 seconds without food at 60% speed, 4 to 6 minutes with 12.5 energy every 10 seconds, never past 600 seconds. No scene uses this yet; SURUS-028 does. Nothing visible, so nothing was captured.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Hunger rules, data and tests, without a scene.
<!-- SECTION:FINAL_SUMMARY:END -->
