---
id: SURUS-034
title: Make water dangerous to the leviathan
status: To Do
assignee: []
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.343Z'
labels:
  - leviathan
  - proposed
milestone: m-2
dependencies:
  - SURUS-028
  - SURUS-030
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 34000
workflow_history:
  - at: '2026-12-25T21:10:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Water is what the hoarder craves and what hurts the leviathan. The reversal ties the two phases together.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Touching water costs energy and gives a clear warning first
- [ ] #2 Water is recognisable as the same thing the hoarder drank
- [ ] #3 A route around water always exists
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
