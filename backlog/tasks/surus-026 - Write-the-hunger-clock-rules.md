---
id: SURUS-026
title: Write the hunger clock rules
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-26T15:09:47Z'
field_updated_at:
  status: '2026-12-26T15:09:47.379Z'
  assignee: '2026-12-26T15:09:47.379Z'
  content: '2026-12-26T15:09:47.878Z'
labels:
  - leviathan
  - rules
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
- [ ] #1 Energy falls over time, and tests show it falls faster with more speed and with more size
- [ ] #2 Eating restores energy up to a limit set by size, and never above it
- [ ] #3 A test computes life expectancy for a given route of speeds and meals, without a scene
- [ ] #4 The same route gives the same life expectancy at 30 and 120 steps per second, within one percent
- [ ] #5 Running out reports the end of the run exactly once, and eating afterwards does not revive it
- [ ] #6 All rates live in the data file
- [ ] #7 With unlimited food, a life still ends, within a time set in the data file, checked in a test
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
HungerClock and HungerTuning: drain from speed, size and age; a reserve that shrinks to nothing at the longest life. Tests over routes.
<!-- SECTION:PLAN:END -->
