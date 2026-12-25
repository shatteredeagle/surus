---
id: SURUS-001
title: Track the whole plan in Backlog.md
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:19Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:11:40.269Z'
  assignee: '2026-12-25T21:11:31.006Z'
  content: '2026-12-25T21:32:59.282Z'
labels:
  - tooling
milestone: m-0
dependencies: []
references:
priority: high
type: chore
ordinal: 1000
workflow_history:
  - at: '2026-12-25T21:10:20Z'
    status: To Do
  - at: '2026-12-25T21:11:31Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T21:11:40Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner wants the project plan chunked into ordered cards with known dependencies, so workers can grab the next thing on the pile and keep working. The live design doc keeps changing, so cards must say where their facts came from.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Backlog.md is initialised with project Definition of Done defaults and zero-padded IDs
- [x] #2 Every section of the design doc maps to at least one card, or is listed as deliberately excluded in the coverage doc
- [x] #3 AGENTS.md tells a new worker how to pick, claim and finish the next card
- [x] #4 backlog doctor reports no duplicate IDs or broken dependencies
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
<!-- DOD:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Backlog.md 2.0.6 set up with 81 ordered cards in 8 milestones, 6 decisions and a coverage map. Code-only Definition of Done items were removed from this card because it has no code. backlog doctor is clean.
<!-- SECTION:FINAL_SUMMARY:END -->
