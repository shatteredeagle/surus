---
id: SURUS-029
title: Let the leviathan grow at a price
status: To Do
assignee: []
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.337Z'
labels:
  - leviathan
  - proposed
milestone: m-2
dependencies:
  - SURUS-028
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 29000
workflow_history:
  - at: '2026-12-25T21:10:30Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Growth is proposed as a real choice: a wider mouth and more reserve against faster hunger. If bigger is always better there is no decision to make.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Eating grows the body, mouth and camera distance together
- [ ] #2 Hunger rises with size as the hunger rules say
- [ ] #3 The player can see the trade before it starves them
- [ ] #4 A test shows that both a small and a large body are viable with a suitable route
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
