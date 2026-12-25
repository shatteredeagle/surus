---
id: SURUS-056
title: Add desert animals and settlement children as hunters
status: To Do
assignee: []
created_date: '2026-12-25T21:10:39Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.380Z'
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
ordinal: 56000
workflow_history:
  - at: '2026-12-25T21:10:40Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Nobody fears a hoarder. Small animals and children from the settlements hunt it, each asking for a different way of hiding.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Small animals hunt inside the sand and children hunt from the surface
- [ ] #2 The two behave differently enough to need different responses
- [ ] #3 Each is recognisable by its sound alone
- [ ] #4 Nothing in the look or text is taken from Dune
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
