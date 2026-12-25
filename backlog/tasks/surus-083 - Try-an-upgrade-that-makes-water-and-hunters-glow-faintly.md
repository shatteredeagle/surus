---
id: SURUS-083
title: Try an upgrade that makes water and hunters glow faintly
status: To Do
assignee: []
created_date: '2026-12-25T21:52:48Z'
updated_date: '2026-12-25T22:28:25Z'
field_updated_at:
  content: '2026-12-25T22:28:25.508Z'
labels:
  - hoarder
milestone: m-5
dependencies:
  - SURUS-024
  - SURUS-054
priority: medium
type: feature
ordinal: 54500
workflow_history:
  - at: '2026-12-25T21:52:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
An idea from playing the prototype, to try later. Water, and maybe hunters, glow faintly, so you notice them as they pass behind objects.

**Keep two things the owner liked:** things underground stay unseen until you ping, and from below they show as dark shapes against the brighter sand.

**In scope:** one upgrade, a separate switch for hunters, and an easy way to compare. **Out of scope:** changing the normal ping or the surface light.

**Start here:** `src/sound/echo_body.gd` already has a glow value for each body, which the hoarder uses for itself. Water is in `src/hoarder/water_pocket.gd` and the hunter in `src/hoarder/hunter.gd`. A thing behind rock is hidden, so the glow must spill past the edge: a soft halo is the simplest try. Add `data/hoarder/upgrades/glow.tres` (new). SURUS-054 makes room for more than three upgrades.

**Check it by:** captures of water behind rock with and without the upgrade, and from below against the surface.

**OPEN:** does it last one life, or is it permanent? Default to try first, not decided: one life. **OPEN:** do hunters glow too? Suggested default: built, but off. **Untested alternatives:** a faint glow from deep below, or glowing pockets that light objects from behind. The owner tries it all in SURUS-063.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 With the upgrade, a water pocket passing behind rock can be noticed by its glow without a ping, seen in a capture
- [ ] #2 Hunters can glow too, by a separate setting, and a test build lets the owner compare both
- [ ] #3 Without the upgrade, objects still stay unseen until a ping, and still show dark against the surface from below
- [ ] #4 One setting in data chooses between lasting one life and being permanent
- [ ] #5 The two open choices are asked on this card, for the owner to answer in SURUS-063
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
