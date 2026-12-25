---
id: SURUS-048
title: Absorb traces and join with other motes
status: To Do
assignee: []
created_date: '2026-12-25T21:10:36Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.370Z'
labels:
  - mote
milestone: m-4
dependencies:
  - SURUS-047
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 48000
workflow_history:
  - at: '2026-12-25T21:10:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided: you mostly look for things to absorb, or for other motes to join. Joining is also how the phase ends.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Touching a trace absorbs it as currency
- [ ] #2 Other motes join on contact and stay with you
- [ ] #3 Progress toward becoming a hoarder is visible without numbers
- [ ] #4 The phase reports its end when enough have joined, with the amount in a data file
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
