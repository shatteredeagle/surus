---
id: SURUS-052
title: Join the three phases into one life
status: To Do
assignee: []
created_date: '2026-12-25T21:10:38Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.375Z'
labels:
  - rules
milestone: m-5
dependencies:
  - SURUS-051
  - SURUS-045
references:
  - 'Design doc section: The loop'
priority: high
type: feature
ordinal: 52000
workflow_history:
  - at: '2026-12-25T21:10:38Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
One run is a life: mote, hoarder, leviathan, then again. Each phase is its own scene and scale, so the hand-over must carry meaning, not only a cut.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A full life plays from drift to burst without returning to a menu
- [ ] #2 What was earned in one phase shapes the start of the next, as listed in the notes
- [ ] #3 Changing scene hides any loading and has no visible hitch on the MacBook
- [ ] #4 Any phase can be started alone for testing
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
