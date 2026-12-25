---
id: SURUS-043
title: Unlock an auto-buyer for small upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:34Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.359Z'
labels:
  - economy
milestone: m-3
dependencies:
  - SURUS-042
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 43000
workflow_history:
  - at: '2026-12-25T21:10:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided example: once unlocked, it buys the cheapest upgrade you can afford, so you no longer open the menu.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Once unlocked, it buys the cheapest affordable upgrade
- [ ] #2 It can be switched off, and per upgrade
- [ ] #3 It never spends permanent currency
- [ ] #4 The choice rule is tested, including ties
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
