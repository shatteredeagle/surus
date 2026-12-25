---
id: SURUS-066
title: Show the planet changing between lives
status: To Do
assignee: []
created_date: '2026-12-25T21:10:43Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.399Z'
labels:
  - planets
  - proposed
milestone: m-6
dependencies:
  - SURUS-064
  - SURUS-065
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 66000
workflow_history:
  - at: '2026-12-25T21:10:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Progress should be seen, not only counted. Over many lives the world visibly turns to desert.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each life moves the planet visibly toward desert
- [ ] #2 A returning player can tell how far along it is without a number
- [ ] #3 The finish condition is the one the owner decided
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
