---
id: SURUS-044
title: Leave a ghost trail where a noise-maker went
status: To Do
assignee: []
created_date: '2026-12-25T21:10:35Z'
updated_date: '2026-12-25T22:28:11Z'
field_updated_at:
  content: '2026-12-25T22:28:11.639Z'
labels:
  - sound-sense
  - homemade
milestone: m-3
dependencies:
  - SURUS-042
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 44000
workflow_history:
  - at: '2026-12-25T21:10:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided as a permanent upgrade: a thing you heard leaves a dim shape behind that points where it was heading. It rewards remembering what you heard. The combination is homemade.

**The rule that matters:** the ghost draws from the last heard position and direction. It never reads the live position, or it becomes a cheat. A thing that turns after going silent leaves a wrong ghost, and that is correct.

**In scope:** the ghost rule, its look and the unlock. **Out of scope:** the longer echo upgrade, which exists in `data/hoarder/upgrades/longer_echo.tres`, and showing things that were never heard.

**Start here:** `src/rules/noise_event.gd` gives a frozen position and a maker number, but no direction. Work the direction out from the last two noises of the same maker, in `src/rules/ghost_trail.gd` (new). Draw it in `src/sound/ghost_body.gd` (new), using the maker's mesh registered in `src/sound/echo_field.gd`. The unlock goes in `data/permanent/` (from SURUS-042).

**Check it by:** `tests/unit/test_ghost_trail.gd` (new), and captures of a hunter just after it falls silent.

**OPEN:** how long a ghost lasts, and what one noise alone shows. Suggested default: 5 seconds, and a single noise gives an outline with no direction.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 After an echo fades, a faint outline shows the last heard place and direction, then fades too
- [ ] #2 A maker that turns after going silent leaves a wrong ghost, and a test proves it
- [ ] #3 The ghost rule receives only noises, never a node or a live position
- [ ] #4 A ghost cannot be mistaken for a live echo in a capture
- [ ] #5 It is bought once with permanent currency and works in the hoarder and leviathan phases
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
