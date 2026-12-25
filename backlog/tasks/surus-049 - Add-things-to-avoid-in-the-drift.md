---
id: SURUS-049
title: Add things to avoid in the drift
status: To Do
assignee: []
created_date: '2026-12-25T21:10:37Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.371Z'
labels:
  - mote
  - proposed
milestone: m-4
dependencies:
  - SURUS-048
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 49000
workflow_history:
  - at: '2026-12-25T21:10:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
There are still some things to avoid, but pressure is almost none. Proposed hazards stir the sand: a burrowing animal, or a larger filter feeder.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 At least two hazards exist, and both give an early sign
- [ ] #2 Being hit costs some joined motes and never ends the run
- [ ] #3 A careless player still finishes the phase
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
