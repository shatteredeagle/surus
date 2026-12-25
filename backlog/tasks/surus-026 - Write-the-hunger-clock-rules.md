---
id: SURUS-026
title: Write the hunger clock rules
status: To Do
assignee: []
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.333Z'
labels:
  - leviathan
  - rules
milestone: m-2
dependencies:
  - SURUS-024
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 26000
workflow_history:
  - at: '2026-12-25T21:10:29Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A limited time starts the moment the leviathan forms, and it must keep eating to live. Moving burns energy, and a bigger body burns faster, so growing is a choice and not a free win.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Energy falls over time, faster with speed and with size
- [ ] #2 Eating restores energy up to a limit set by size
- [ ] #3 Life expectancy for a given route can be computed in a test, without a scene
- [ ] #4 Running out reports the end of the run exactly once
- [ ] #5 All rates live in a data file
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
