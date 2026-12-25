---
id: SURUS-038
title: End the run with a burst when the food runs out
status: To Do
assignee: []
created_date: '2026-12-25T21:10:33Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.349Z'
labels:
  - leviathan
milestone: m-2
dependencies:
  - SURUS-028
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 38000
workflow_history:
  - at: '2026-12-25T21:10:33Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
When the leviathan starves, the spice blow happens and the run ends. This is the game's deliberate change from the lore, because it gives the run a better ending. It must read as a payoff, not a failure.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Starving triggers a short burst sequence and then a summary of the life
- [ ] #2 The summary reports time lived, food eaten and largest size
- [ ] #3 The next life can start from there
- [ ] #4 It cannot trigger twice
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
