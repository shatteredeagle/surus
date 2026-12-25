---
id: SURUS-058
title: Tune how lives get faster with a simulation
status: To Do
assignee: []
created_date: '2026-12-25T21:10:40Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.384Z'
labels:
  - economy
  - rules
milestone: m-5
dependencies:
  - SURUS-055
  - SURUS-054
references:
  - 'Design doc section: Open questions'
priority: medium
type: feature
ordinal: 58000
workflow_history:
  - at: '2026-12-25T21:10:40Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Later lives should reach the leviathan sooner and keep it alive longer. Playing hundreds of lives by hand is impossible, so a simulated player should show the curve before anyone tunes it.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A headless script simulates many lives and prints time per phase and currency per life
- [ ] #2 It uses the real rules and data files
- [ ] #3 Each new life is shorter to the leviathan and longer as one, until the planet's limit
- [ ] #4 Every permanent layer adds something new to do, checked against a written list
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

Asked 2026-12-25T21:10:40Z by @claude

> How long should a first run last, and a late one? No default is stated in the doc.
<!-- SECTION:QUESTIONS:END -->
