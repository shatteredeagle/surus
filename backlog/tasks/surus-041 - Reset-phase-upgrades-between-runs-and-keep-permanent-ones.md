---
id: SURUS-041
title: Reset phase upgrades between runs and keep permanent ones
status: To Do
assignee: []
created_date: '2026-12-25T21:10:34Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.355Z'
labels:
  - economy
  - rules
milestone: m-3
dependencies:
  - SURUS-040
references:
  - 'Design doc section: Upgrades and prestige'
priority: high
type: feature
ordinal: 41000
workflow_history:
  - at: '2026-12-25T21:10:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The two kinds of upgrade need clearly different lifetimes. Whether phase currency really resets every run is still open.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Starting a new life clears phase currency and phase upgrades
- [ ] #2 Permanent currency and unlocks survive
- [ ] #3 Which layer resets when is one setting in data, not spread through code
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

Asked 2026-12-25T21:10:34Z by @claude

> Does phase currency reset every run, and the permanent currency on a new planet? Building the stated default: yes to both.
<!-- SECTION:QUESTIONS:END -->
