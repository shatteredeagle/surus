---
id: SURUS-068
title: Build a second planet that feels different
status: To Do
assignee: []
created_date: '2026-12-25T21:10:44Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.402Z'
labels:
  - planets
milestone: m-6
dependencies:
  - SURUS-067
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 68000
workflow_history:
  - at: '2026-12-25T21:10:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided rule: each planet must feel fundamentally different. The owner's example is a harder mote phase and a safer hoarder phase. The leviathan phase there was not discussed.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The mote phase is clearly harder and the hoarder phase clearly safer than on the first planet
- [ ] #2 One special rule exists only here
- [ ] #3 It looks different at a glance
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:44Z by @claude

> How should the leviathan phase differ on the second planet? It was not discussed.
<!-- SECTION:QUESTIONS:END -->
