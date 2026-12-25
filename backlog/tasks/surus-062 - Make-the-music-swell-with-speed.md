---
id: SURUS-062
title: Make the music swell with speed
status: To Do
assignee: []
created_date: '2026-12-25T21:10:41Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.391Z'
labels:
  - audio
milestone: m-5
dependencies:
  - SURUS-031
  - SURUS-052
references:
  - 'Design doc section: Reactive music'
priority: medium
type: feature
ordinal: 62000
workflow_history:
  - at: '2026-12-25T21:10:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner's idea: the music swells as the leviathan accelerates and eases off as it slows. Godot plays layers in sync without an add-on. The desert's own sounds fade as the music grows, so the hearing cost is also heard.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 One track in at least three layers plays in sync, with layers fading in with speed
- [ ] #2 Fades take half a second to a second and do not flicker at a steady speed
- [ ] #3 At low speed the music never hides a sound the player needs
- [ ] #4 The track is original or licensed for release, with its source recorded
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
