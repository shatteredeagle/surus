---
id: SURUS-040
title: Pay out permanent currency from the life just lived
status: To Do
assignee: []
created_date: '2026-12-25T21:10:33Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.353Z'
labels:
  - economy
  - rules
milestone: m-3
dependencies:
  - SURUS-039
references:
  - 'Design doc section: Upgrades and prestige'
priority: high
type: feature
ordinal: 40000
workflow_history:
  - at: '2026-12-25T21:10:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A bigger life pays more, but each doubling must pay less than double, or one long run beats many. Shipped idle games use square or cube roots.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The payout is a fractional power of what the run earned, with the exponent in a data file
- [ ] #2 A longer or larger life never pays less
- [ ] #3 The summary shows how the payout was reached
- [ ] #4 Tests cover zero, tiny and very large lives
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
