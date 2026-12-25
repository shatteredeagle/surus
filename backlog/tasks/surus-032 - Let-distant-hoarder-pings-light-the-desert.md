---
id: SURUS-032
title: Let distant hoarder pings light the desert
status: To Do
assignee: []
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.340Z'
labels:
  - leviathan
  - sound-sense
  - homemade
  - proposed
milestone: m-2
dependencies:
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 32000
workflow_history:
  - at: '2026-12-25T21:10:31Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The habit that put you at risk as a hoarder would then guide you as the leviathan. No other game was found that does this, so it is homemade. Test it with a few pinging hoarders before relying on it.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A few distant hoarders ping on their own and light what is around them
- [ ] #2 The feature can be switched off in one place
- [ ] #3 A short play note records whether a route can be planned from pings alone
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
