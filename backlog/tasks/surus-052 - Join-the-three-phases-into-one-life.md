---
id: SURUS-052
title: Join the three phases into one life
status: To Do
assignee: []
created_date: '2026-12-25T21:10:38Z'
updated_date: '2026-12-25T22:42:40Z'
field_updated_at:
  content: '2026-12-25T22:42:40.231Z'
labels:
  - rules
milestone: m-5
dependencies:
  - SURUS-051
  - SURUS-045
  - SURUS-042
  - SURUS-091
references:
  - 'Design doc section: The loop'
priority: high
type: feature
ordinal: 52000
workflow_history:
  - at: '2026-12-25T21:10:38Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
One run is a life: mote, hoarder, leviathan, burst, and then again. So far each phase is a separate scene. This card makes them one story, where what you did earlier matters later.

**In scope:** the order of phases, what passes between them, hiding the loading, and starting any phase alone. **Out of scope:** the real merge (SURUS-055), menus (SURUS-059), balance over many lives (SURUS-058).

**Start here:** `src/rules/life.gd` (new) decides the next phase and holds the hand-over as plain data (decision-005). `src/main/game.tscn` (new) swaps the scenes and becomes the main scene in `project.godot`. The life ends in `src/ui/life_summary.gd` (from SURUS-038) and `src/ui/between_lives.gd` (from SURUS-042). Tests, captures and `tools/soak.gd` open the hoarder scene directly, and that must keep working.

**Check it by:** `tests/unit/test_life.gd` (new), a scripted run of two whole lives, and captures around each change.

**OPEN:** what one phase gives the next. Suggested default: extra joined motes add starting water, and water gathered adds starting reserve. **OPEN:** what ends the hoarder phase before SURUS-055. Suggested default: a set amount of water gathered.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A full life plays from drift to burst, through the space between lives, into a second life without a main menu
- [ ] #2 What was earned in one phase shapes the start of the next by rules in data, and each rule is listed in the notes
- [ ] #3 Loading happens behind a short transition, and the longest frame during each change is recorded in the notes
- [ ] #4 Permanent upgrades from SURUS-042 also strengthen the mote phase, checked in a test
- [ ] #5 Any phase can be started alone, in a build and from the capture and soak tools
- [ ] #6 A scripted run plays two full lives with no errors and steady memory
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
