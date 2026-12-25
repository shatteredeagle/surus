---
id: SURUS-077
title: Hold 60 frames per second at release quality
status: To Do
assignee: []
created_date: '2026-12-25T21:10:47Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.418Z'
labels:
  - tooling
milestone: m-7
dependencies:
  - SURUS-072
  - SURUS-074
  - SURUS-075
references:
  - 'Design doc section: First prototype'
priority: medium
type: task
ordinal: 77000
workflow_history:
  - at: '2026-12-25T21:10:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Final art tends to eat the budget that the prototype had to spare.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The slowest known moment in each phase holds 60 frames per second on the MacBook
- [ ] #2 Quality settings exist for weaker machines
- [ ] #3 A repeatable measurement is documented
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
