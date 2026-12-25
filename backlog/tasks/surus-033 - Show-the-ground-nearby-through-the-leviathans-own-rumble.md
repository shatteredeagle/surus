---
id: SURUS-033
title: Show the ground nearby through the leviathan's own rumble
status: To Do
assignee: []
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.341Z'
labels:
  - leviathan
  - sound-sense
  - proposed
milestone: m-2
dependencies:
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 33000
workflow_history:
  - at: '2026-12-25T21:10:31Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Silent rock must never become an unfair wall. Dark Echo lights the ground with footsteps, so the idea is established.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Rock close to the leviathan is visible while it moves
- [ ] #2 The rumble does not reveal food or creatures
- [ ] #3 Hitting rock at full speed is always avoidable by a player who is watching
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
