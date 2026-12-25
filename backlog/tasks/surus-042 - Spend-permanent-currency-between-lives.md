---
id: SURUS-042
title: Spend permanent currency between lives
status: To Do
assignee: []
created_date: '2026-12-25T21:10:34Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.358Z'
labels:
  - economy
  - ui
milestone: m-3
dependencies:
  - SURUS-041
references:
  - 'Design doc section: Upgrades and prestige'
priority: high
type: feature
ordinal: 42000
workflow_history:
  - at: '2026-12-25T21:10:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The space between runs is where the permanent layer is bought. Its main job is to make the small upgrades better.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A screen after the burst lists permanent upgrades with price and effect
- [ ] #2 At least one permanent upgrade strengthens each phase's small upgrades
- [ ] #3 A purchase is felt in the very next life
- [ ] #4 The labels come from one place, so names can change later
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
