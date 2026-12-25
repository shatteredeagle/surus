---
id: SURUS-064
title: Describe a planet entirely in data
status: To Do
assignee: []
created_date: '2026-12-25T21:10:42Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.394Z'
labels:
  - planets
  - rules
milestone: m-6
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Planets'
priority: high
type: feature
ordinal: 64000
workflow_history:
  - at: '2026-12-25T21:10:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Planned planets should be mostly new files: hazard, food and water levels and a threat list for each phase, plus one special rule.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The current desert is described by one planet file, with no change in play
- [ ] #2 A second file with changed levels alters all three phases without code changes
- [ ] #3 A mistake in a planet file is reported clearly at start
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
