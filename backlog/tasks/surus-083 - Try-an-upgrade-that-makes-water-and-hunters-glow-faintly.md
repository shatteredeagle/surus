---
id: SURUS-083
title: Try an upgrade that makes water and hunters glow faintly
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:52:48Z'
updated_date: '2026-12-26T15:01:00Z'
field_updated_at:
  status: '2026-12-26T15:01:00.032Z'
  assignee: '2026-12-26T14:50:20.746Z'
  content: '2026-12-26T15:01:00.032Z'
labels:
  - hoarder
milestone: m-1
dependencies:
  - SURUS-024
  - SURUS-105
priority: medium
type: feature
ordinal: 54500
workflow_history:
  - at: '2026-12-25T21:52:48Z'
    status: To Do
  - at: '2026-12-26T14:50:20Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T15:01:00Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3, 4, 5]}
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
- [x] #1 With the upgrade, a water pocket passing behind rock can be noticed by its glow without a ping, seen in a capture
- [x] #2 Hunters can glow too, by a separate setting, and a test build lets the owner compare both
- [x] #3 Without the upgrade, objects still stay unseen until a ping, and still show dark against the surface from below
- [x] #4 One setting in data chooses between lasting one life and being permanent
- [x] #5 The two open choices are asked on this card, for the owner to answer in SURUS-063
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Halo sprites on water and hunters, their strength by distance; the upgrade sets the distance. Switches in the tuning panel to compare.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
A soft halo that always faces the camera, an established trick. Seen from 24 metres at level 1 and 25% farther with each level. It is light and not an echo, so Sereth ghosts do not glow, and the upgrade tells real water from false. Clearing upgrades at a new life is a small rule in UpgradeShop.start_life, ready for SURUS-041. Captures with both renderers: tools/capture/glow_look.gd.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Water glows faintly with the upgrade. Two switches in the tuning panel let the owner compare.
<!-- SECTION:FINAL_SUMMARY:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-26T15:00:59Z by @claude

> Should the glow last one life or be permanent? Built: one life. The permanent setting in glow.tres changes it.

### Q2

Asked 2026-12-26T15:00:59Z by @claude

> Should hunters glow too? Built, but off. The tuning panel has a switch for it.
<!-- SECTION:QUESTIONS:END -->
