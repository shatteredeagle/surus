---
id: SURUS-027
title: Move a huge leviathan with momentum and wide turns
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:29Z'
updated_date: '2026-12-26T15:09:48Z'
field_updated_at:
  status: '2026-12-26T15:09:47.731Z'
  assignee: '2026-12-26T15:09:47.731Z'
  labels: '2026-12-25T22:27:40.276Z'
  content: '2026-12-26T15:09:48.010Z'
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
- [ ] #1 The leviathan has its own scene and scale, and its play space stays within about 4,000 units of the origin
- [ ] #2 Body segments follow the path the head took and do not cut the corner, checked in a test
- [ ] #3 A half turn at top speed takes at least three times as long and as wide as the hoarder's, measured in a test
- [ ] #4 The camera sits far enough back to show the whole body, pulls in for rock, and still levels itself
- [ ] #5 Speed, momentum, turn rate and camera numbers come from the data file and can be changed with live sliders
- [ ] #6 Both the hoarder and the leviathan scene can be opened from the browser or Mac build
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
Share camera, input, panel and rock building between creatures; heavy turning as a rule; body on the head's recorded path; start list as main scene; captures and measured turns.
<!-- SECTION:PLAN:END -->
