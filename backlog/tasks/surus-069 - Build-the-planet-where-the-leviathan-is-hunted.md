---
id: SURUS-069
title: Build the planet where the leviathan is hunted
status: To Do
assignee: []
created_date: '2026-12-25T21:10:44Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.405Z'
labels:
  - planets
  - leviathan
milestone: m-6
dependencies:
  - SURUS-068
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 69000
workflow_history:
  - at: '2026-12-25T21:10:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner's example of a later planet: relaxed early phases, then the leviathan must escape while still finding food. It works because the player has already earned the power it takes away, so it comes late.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The mote and hoarder phases are more relaxed than usual
- [ ] #2 Hunters track the leviathan by its noise, so slowing down is now also hiding
- [ ] #3 It cannot be reached before the second planet is finished
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
