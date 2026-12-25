---
id: SURUS-060
title: Support remapped controls and gamepads everywhere
status: To Do
assignee: []
created_date: '2026-12-25T21:10:41Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.388Z'
labels:
  - ui
milestone: m-5
dependencies:
  - SURUS-059
references:
  - 'Design doc section: Open questions'
priority: medium
type: feature
ordinal: 60000
workflow_history:
  - at: '2026-12-25T21:10:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Steering in 3D is personal, and gamepads suit it well. Rebinding is also a basic accessibility need.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every action can be rebound on keyboard and gamepad, and survives a restart
- [ ] #2 On-screen hints show the device in use
- [ ] #3 A full life can be played on a gamepad alone
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
