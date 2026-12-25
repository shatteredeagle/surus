---
id: SURUS-072
title: Give the underground its final look
status: To Do
assignee: []
created_date: '2026-12-25T21:10:46Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.411Z'
labels:
  - art
  - sound-sense
milestone: m-7
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Sand'
  - view and graphics
priority: medium
type: feature
ordinal: 72000
workflow_history:
  - at: '2026-12-25T21:10:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The gray box proves the feel. The final look must keep the same readability in near darkness.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Echoes, glow and listening share one visual language
- [ ] #2 Each area is recognisable by its shape
- [ ] #3 Side-by-side captures show nothing readable in the gray box was lost
- [ ] #4 It holds 60 frames per second on the MacBook
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
