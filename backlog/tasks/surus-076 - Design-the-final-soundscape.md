---
id: SURUS-076
title: Design the final soundscape
status: To Do
assignee: []
created_date: '2026-12-25T21:10:47Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.416Z'
labels:
  - audio
milestone: m-7
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 76000
workflow_history:
  - at: '2026-12-25T21:10:47Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Rich audio does much of the work when the screen is dark. Each area and creature needs its own voice.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 All placeholder sounds are replaced
- [ ] #2 Every creature and area can be told apart with eyes closed
- [ ] #3 Sources and licences are recorded
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
