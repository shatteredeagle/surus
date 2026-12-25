---
id: SURUS-081
title: Publish a versioned release
status: To Do
assignee: []
created_date: '2026-12-25T21:10:49Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.427Z'
labels:
  - release
milestone: m-7
dependencies:
  - SURUS-077
  - SURUS-076
  - SURUS-070
  - SURUS-079
  - SURUS-080
references:
  - 'Design doc section: Lore check and names'
priority: medium
type: task
ordinal: 81000
workflow_history:
  - at: '2026-12-25T21:10:49Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The last step turns a green build into something others can download.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A version tag produces builds for every chosen platform on one release page
- [ ] #2 Credits list Godot, add-ons and all outside assets with their licences
- [ ] #3 No Dune names, characters or designs appear in the game, page or files
- [ ] #4 A fresh player can install and finish a first life
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
