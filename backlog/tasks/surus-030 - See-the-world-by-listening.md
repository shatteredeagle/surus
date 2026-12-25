---
id: SURUS-030
title: See the world by listening
status: To Do
assignee: []
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.338Z'
labels:
  - leviathan
  - sound-sense
milestone: m-2
dependencies:
  - SURUS-027
  - SURUS-025
  - SURUS-014
references:
  - 'Design doc section: Seeing by sound'
priority: high
type: feature
ordinal: 30000
workflow_history:
  - at: '2026-12-25T21:10:30Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The leviathan sees what makes noise and nothing else. This reuses the listen-only mode from the prototype at a much larger scale.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Noisy things draw themselves and fade, and silent ones stay dark
- [ ] #2 Food fields, creatures and surface machines each sound and look different
- [ ] #3 No ping is available in this phase
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
