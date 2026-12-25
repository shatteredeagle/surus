---
id: SURUS-083
title: Try an upgrade that makes water and hunters glow faintly
status: To Do
assignee: []
created_date: '2026-12-25T21:52:48Z'
labels:
  - hoarder
milestone: m-5
dependencies:
  - SURUS-024
priority: medium
type: feature
ordinal: 54500
workflow_history:
  - at: '2026-12-25T21:52:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Idea from playing the prototype, to try later. Objectives, and maybe enemies, glow subtly so you can see when they pass behind objects. It builds on two things worth keeping: objects underground stay unseen until you ping, and looking up from below shows them as dark shapes against the brighter sand as they pass over. OPEN: whether this is bought within a run or kept between runs. Default to try first, not decided: within a run. Untested alternatives: a faint glow from deep below, or glowing pockets that light objects from behind.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 With the upgrade, a water pocket passing behind rock can be noticed by its glow without a ping
- [ ] #2 Whether hunters glow too has been tried and decided by the owner
- [ ] #3 Without the upgrade, objects still stay unseen until a ping, and still show dark against the surface from below
- [ ] #4 Whether it lasts one run or is permanent is decided by the owner
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
