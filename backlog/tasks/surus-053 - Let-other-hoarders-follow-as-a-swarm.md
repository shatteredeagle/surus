---
id: SURUS-053
title: Let other hoarders follow as a swarm
status: To Do
assignee: []
created_date: '2026-12-25T21:10:38Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.376Z'
labels:
  - hoarder
  - proposed
milestone: m-5
dependencies:
  - SURUS-051
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 53000
workflow_history:
  - at: '2026-12-25T21:10:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Proposed: others follow you and collect water you have already found, which gives a growing presence and sets up the merge.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Followers keep together without passing through rock
- [ ] #2 They collect only from water the player has already found
- [ ] #3 Swarm size is an upgrade, and more followers make more noise
- [ ] #4 Fifty followers stay at 60 frames per second on the MacBook
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
