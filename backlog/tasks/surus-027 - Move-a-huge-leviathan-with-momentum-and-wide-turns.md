---
id: SURUS-027
title: Move a huge leviathan with momentum and wide turns
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:29Z'
updated_date: '2026-12-26T15:15:51Z'
field_updated_at:
  status: '2026-12-26T15:15:51.645Z'
  assignee: '2026-12-26T15:09:47.731Z'
  labels: '2026-12-25T22:27:40.276Z'
  content: '2026-12-26T15:15:51.645Z'
labels:
  - leviathan
  - homemade
milestone: m-2
dependencies:
  - SURUS-024
references:
  - 'Design doc section: Sand view and graphics'
priority: high
type: feature
ordinal: 27000
workflow_history:
  - at: '2026-12-25T21:10:29Z'
    status: To Do
  - at: '2026-12-26T15:09:47Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T15:15:51Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5, 6], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
This is the payoff phase, so it must feel nothing like the hoarder: huge momentum, wide turns, and still in control. The player should have to plan a turn, not fight it.

**In scope:** a playable gray-box scene with its own unit scale, some rock, the segmented body, the far camera, and a way to open it from a build. **Out of scope:** hunger (SURUS-026), food (SURUS-028), hearing (SURUS-030), dunes (SURUS-035).

**Start here:** `src/leviathan/leviathan_phase.tscn` (new), `src/leviathan/leviathan.gd` (new), `src/rules/leviathan_tuning.gd` (new) and `data/leviathan/tuning.tres` (new). Reuse `src/rules/burrow_motion.gd` for the momentum. `src/hoarder/follow_camera.gd`, `src/hoarder/player_input.gd` and `src/ui/tuning_panel.gd` are tied to hoarder types, so loosen them instead of copying them. Body segments follow the head's recorded path, which is an established method. Swimming freely in solid sand is homemade (decision-004).

**Check it by:** tests in `tests/integration/test_leviathan_phase.gd` (new), and `tools/capture.sh` with this scene and `tools/capture/leviathan_tour.gd` (new): cruising, mid-turn, and beside rock.

**OPEN:** its size and speed. Suggested default: one unit is about ten metres, and a U-turn at full speed takes about 8 seconds. **OPEN:** how to pick a phase in a build. Suggested default: a plain start list, which SURUS-059 later replaces.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The leviathan has its own scene and scale, and its play space stays within about 4,000 units of the origin
- [x] #2 Body segments follow the path the head took and do not cut the corner, checked in a test
- [x] #3 A half turn at top speed takes at least three times as long and as wide as the hoarder's, measured in a test
- [x] #4 The camera sits far enough back to show the whole body, pulls in for rock, and still levels itself
- [x] #5 Speed, momentum, turn rate and camera numbers come from the data file and can be changed with live sliders
- [x] #6 Both the hoarder and the leviathan scene can be opened from the browser or Mac build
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
Share camera, input, panel and rock building between creatures; heavy turning as a rule; body on the head's recorded path; start list as main scene; captures and measured turns.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Half a turn at top speed: 7.8 seconds and 96 units wide, against 1.0 second and 4 units for the hoarder. The body is 60 units long and top speed is 26 units a second. Weight in turns is a damped spring. The camera turns partly toward the aim, as games with slow aircraft do. Specks that wrap round the camera show speed. Swimming through solid sand stays homemade (decision-004). Nearby rock is lit by a plain faint light until SURUS-025 and SURUS-030 decide what lights this world. The ceiling is flat until SURUS-035. The build now opens on a start list, and the tuning panel leads back to it.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
A playable leviathan with momentum, wide turns, a following body and its own large world.
<!-- SECTION:FINAL_SUMMARY:END -->
