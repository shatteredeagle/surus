---
id: SURUS-007
title: Write the guide for pulling and running Mac builds
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:21Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:44.262Z'
  assignee: '2026-12-25T21:27:44.262Z'
  content: '2026-12-25T21:32:59.854Z'
labels:
  - tooling
  - release
milestone: m-0
dependencies:
  - SURUS-006
references:
  - 'Design doc section: Engine'
documentation:
  - doc-3
priority: high
type: docs
ordinal: 7000
workflow_history:
  - at: '2026-12-25T21:10:22Z'
    status: To Do
  - at: '2026-12-25T21:27:44Z'
    from: To Do
    status: In Progress
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A separate local Claude Code session pulls the artifacts for the owner. It has none of this history, so it needs exact commands, including what macOS blocks on an app that is not notarised and how feedback gets back onto cards.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 It explains the Gatekeeper block and the narrow fix for one app, without turning Gatekeeper off
- [x] #2 It says how to send tuning values and play notes back to a card
- [x] #3 A Backlog doc says how to get a build now, and gives commands for GitHub builds later
- [ ] #4 The owner has opened a build on the MacBook by following it
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Guide written as doc-3. Waiting for the owner to open a build by following it (last criterion).
<!-- SECTION:NOTES:END -->
