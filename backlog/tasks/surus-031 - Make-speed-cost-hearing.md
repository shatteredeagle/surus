---
id: SURUS-031
title: Make speed cost hearing
status: To Do
assignee: []
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.339Z'
labels:
  - leviathan
  - sound-sense
milestone: m-2
dependencies:
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: high
type: feature
ordinal: 31000
workflow_history:
  - at: '2026-12-25T21:10:31Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided, and the owner likes this push and pull: charging reaches food sooner, going slowly lets you hear where the next food is. Real sonar has the same problem. The strength of the effect is open for tuning.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Hearing range shrinks smoothly as speed rises, following a curve in a data file
- [ ] #2 The player can see and hear the loss as it happens
- [ ] #3 Strength is a live slider, down to off
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
