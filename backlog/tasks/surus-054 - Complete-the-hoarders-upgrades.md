---
id: SURUS-054
title: Complete the hoarder's upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:39Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.378Z'
labels:
  - hoarder
  - economy
milestone: m-5
dependencies:
  - SURUS-053
  - SURUS-043
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 54000
workflow_history:
  - at: '2026-12-25T21:10:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The prototype has three upgrades. The plan also lists toughness, meaning a hit survived without losing water, and swarm size.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Toughness and swarm size can be bought during the phase
- [ ] #2 The auto-buyer handles them with no special case
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
