---
id: SURUS-075
title: Design original creatures
status: To Do
assignee: []
created_date: '2026-12-25T21:10:47Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.415Z'
labels:
  - art
milestone: m-7
dependencies:
  - SURUS-063
  - SURUS-071
references:
  - 'Design doc section: Lore check and names'
priority: medium
type: feature
ordinal: 75000
workflow_history:
  - at: '2026-12-25T21:10:47Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The game needs its own creatures, especially its own leviathan that is not modelled on the books or films.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The mote, hoarder, leviathan and hunters have original models and movement
- [ ] #2 The leviathan's silhouette differs clearly from the film and book-cover worms, compared side by side
- [ ] #3 Sources and licences are recorded for everything not made here
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
