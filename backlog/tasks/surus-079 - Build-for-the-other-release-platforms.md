---
id: SURUS-079
title: Build for the other release platforms
status: To Do
assignee: []
created_date: '2026-12-25T21:10:48Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.423Z'
labels:
  - release
milestone: m-7
dependencies:
  - SURUS-078
references:
  - 'Design doc section: Open questions'
priority: medium
type: chore
ordinal: 79000
workflow_history:
  - at: '2026-12-25T21:10:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Windows was the doc's default for release. Building on GitHub alongside the Mac app keeps them honest.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each chosen platform builds on GitHub from the same commit as the Mac app
- [ ] #2 A person has started each build on real hardware
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
