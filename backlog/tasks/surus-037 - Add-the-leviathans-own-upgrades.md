---
id: SURUS-037
title: Add the leviathan's own upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:32Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.348Z'
labels:
  - leviathan
  - economy
milestone: m-2
dependencies:
  - SURUS-028
  - SURUS-019
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 37000
workflow_history:
  - at: '2026-12-25T21:10:33Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Every phase has small, steady upgrades bought with its own currency: mouth width, calorie efficiency, turn rate and starting reserve, paid in biomass.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 All four upgrades can be bought during the phase and each changes play at once
- [ ] #2 They reuse the upgrade rules from the prototype, with new data files only
- [ ] #3 Biomass comes from eating
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
