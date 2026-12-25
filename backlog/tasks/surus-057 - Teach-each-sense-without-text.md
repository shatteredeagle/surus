---
id: SURUS-057
title: Teach each sense without text
status: To Do
assignee: []
created_date: '2026-12-25T21:10:40Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.382Z'
labels:
  - ui
milestone: m-5
dependencies:
  - SURUS-055
  - SURUS-056
references:
  - 'Design doc section: First prototype'
priority: medium
type: feature
ordinal: 57000
workflow_history:
  - at: '2026-12-25T21:10:40Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A new player should understand touch, ping and listening by using them. The prototype already had to pass this for echoes.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each phase opens with a safe moment that needs its sense
- [ ] #2 No text explains a sense
- [ ] #3 Two people who have not seen the game finish a first life without help
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
