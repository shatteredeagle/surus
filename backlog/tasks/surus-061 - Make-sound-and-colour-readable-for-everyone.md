---
id: SURUS-061
title: Make sound and colour readable for everyone
status: To Do
assignee: []
created_date: '2026-12-25T21:10:41Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.389Z'
labels:
  - ui
  - sound-sense
  - proposed
milestone: m-5
dependencies:
  - SURUS-059
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 61000
workflow_history:
  - at: '2026-12-25T21:10:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The display is made of sound and colour, so players with hearing loss or colour blindness could be shut out of the core mechanic.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Meaning is never carried by colour alone
- [ ] #2 The game can be finished with the sound off
- [ ] #3 Flashing and brightness can be reduced
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
