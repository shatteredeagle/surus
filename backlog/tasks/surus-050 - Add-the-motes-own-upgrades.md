---
id: SURUS-050
title: Add the mote's own upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:37Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.372Z'
labels:
  - mote
  - economy
milestone: m-4
dependencies:
  - SURUS-048
  - SURUS-019
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 50000
workflow_history:
  - at: '2026-12-25T21:10:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Small, steady upgrades paid in traces: absorb radius, drift speed and joining range.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 All three can be bought during the phase and each changes play at once
- [ ] #2 They reuse the shared upgrade rules, with new data files only
- [ ] #3 Buying never breaks the calm with a full-screen menu
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
