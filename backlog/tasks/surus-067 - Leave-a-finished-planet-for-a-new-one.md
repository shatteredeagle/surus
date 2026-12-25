---
id: SURUS-067
title: Leave a finished planet for a new one
status: To Do
assignee: []
created_date: '2026-12-25T21:10:43Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.400Z'
labels:
  - planets
  - economy
milestone: m-6
dependencies:
  - SURUS-066
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 67000
workflow_history:
  - at: '2026-12-25T21:10:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Proposed: carrying hoarders to a new, wetter world starts the cycle again. This is the second prestige layer, so what is lost and kept must be clear before the player agrees.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Leaving is offered only when the planet is finished
- [ ] #2 The player sees what resets and what stays before confirming
- [ ] #3 Planet-tier upgrades can be bought and change the next planet
- [ ] #4 Old saves still load
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
