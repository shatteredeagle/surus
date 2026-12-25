---
id: SURUS-024
title: Turn the playtest results into defaults and cards
status: To Do
assignee: []
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.328Z'
labels:
  - tooling
milestone: m-1
dependencies:
  - SURUS-023
references:
  - 'Design doc section: First prototype'
priority: high
type: task
ordinal: 24000
workflow_history:
  - at: '2026-12-25T21:10:28Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A verdict that stays in chat is lost to the next worker. Tuned values, dropped ideas and new problems need to land in data files, decisions and cards.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The agreed slider values are the new defaults
- [ ] #2 Homemade ideas (swimming in sand, rippling ceiling) are each recorded as kept, changed or dropped
- [ ] #3 Every problem from the play notes has a card or a recorded reason for none
- [ ] #4 The live design doc is re-read and affected cards are updated
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
