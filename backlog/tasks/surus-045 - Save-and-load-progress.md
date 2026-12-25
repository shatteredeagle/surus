---
id: SURUS-045
title: Save and load progress
status: To Do
assignee: []
created_date: '2026-12-25T21:10:35Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.362Z'
labels:
  - economy
  - tooling
milestone: m-3
dependencies:
  - SURUS-041
references:
  - 'Design doc section: Open questions'
priority: high
type: feature
ordinal: 45000
workflow_history:
  - at: '2026-12-25T21:10:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Permanent progress is worthless if closing the game loses it. The format will change often while the design moves, so old saves need a way forward.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Permanent progress survives closing the game and a crash during saving
- [ ] #2 Saves carry a version, and an older one is upgraded in a test
- [ ] #3 A damaged save is kept aside and reported, not silently replaced
- [ ] #4 Loading a save cannot run code from the file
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

Asked 2026-12-25T21:10:36Z by @claude

> Does anything progress while the game is closed? Building the stated default: no.
<!-- SECTION:QUESTIONS:END -->
