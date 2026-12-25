---
id: SURUS-047
title: Sense by touch with a soft glow
status: To Do
assignee: []
created_date: '2026-12-25T21:10:36Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.368Z'
labels:
  - mote
  - sound-sense
milestone: m-4
dependencies:
  - SURUS-046
references:
  - 'Design doc section: Seeing by sound'
priority: high
type: feature
ordinal: 47000
workflow_history:
  - at: '2026-12-25T21:10:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided: motes only feel what is right around them. The sense should feel close and warm, in contrast to the hoarder's pings.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Only things very near the mote are visible, in a soft glow
- [ ] #2 Things light up gently on contact
- [ ] #3 There is no ping and no noise in this phase
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
