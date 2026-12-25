---
id: SURUS-046
title: Drift through sand as a mote
status: To Do
assignee: []
created_date: '2026-12-25T21:10:36Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.365Z'
labels:
  - mote
milestone: m-4
dependencies:
  - SURUS-039
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 46000
workflow_history:
  - at: '2026-12-25T21:10:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The mood is kind of chill. The current carries you and you steer gently. flOw and the first stage of Spore are the references. This phase can be completely abstract.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A current moves the mote, and steering only nudges it
- [ ] #2 The view looks down on drifting layers, with the next layer visible as a blur
- [ ] #3 Letting go of the controls is safe and pleasant for at least 30 seconds
- [ ] #4 The phase has its own scene and scale
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
