---
id: SURUS-033
title: Show the ground nearby through the leviathan's own rumble
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-27T00:25:25Z'
field_updated_at:
  status: '2026-12-26T21:49:14.388Z'
  assignee: '2026-12-26T21:40:56.436Z'
  content: '2026-12-27T00:25:25.957Z'
labels:
  - leviathan
  - sound-sense
  - proposed
milestone: m-2
dependencies:
  - SURUS-030
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 33000
workflow_history:
  - at: '2026-12-25T21:10:31Z'
    status: To Do
  - at: '2026-12-26T21:40:56Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T21:49:14Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Silent rock must never become an unfair wall. The leviathan's own movement could shake the sand and show the ground close by. Dark Echo lights the ground with footsteps, so the idea is established. It is proposed here, not agreed.

**Do this only if** SURUS-025 says yes or "try it". If the answer is no, silent rock still needs a warning, so ask on this card.

**Behaviour:** while you move, rock close to the body glows faintly, like touch at a distance. Farther away it stays dark. Food and creatures are not shown this way.

**In scope:** rumble light on rock, and enough warning to steer. **Out of scope:** new rock layouts, and noise that attracts hunters (SURUS-069).

**Start here:** `src/sound/echo_body.gdshader` already has a nearby glow set by the ambient value. Add a rumble term there that depends on speed and applies only to rock. Rock is coloured in `src/sound/palette.gd`. Numbers go in `data/leviathan/tuning.tres` (from SURUS-027).

**Check it by:** a test that works out stopping or turning distance at top speed and compares it with the rumble's reach, and captures at rest, slow and fast.

**OPEN:** does the rumble also show water? Suggested default: no, because SURUS-034 gives water its own warning.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Rock close to the leviathan is visible while it moves, and dark when it rests
- [x] #2 The rumble does not reveal food, creatures or water
- [x] #3 At every speed the rumble reaches farther than the distance needed to turn away, checked in a test
- [x] #4 The effect can be switched off in one place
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
Built together: food fields that hum, one shared listener type for eyes and ears, stand-in creatures and machines, pinging hoarders and a rumble on rock, each with a switch.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Default, not yet the owner's choice. A turn away from rock needs 82 units at top speed and the rumble shows 176; at 30 percent thrust 32 and 94.

2026-12-27: the owner keeps this.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Moving shows rock close by, and resting leaves it dark. One switch.
<!-- SECTION:FINAL_SUMMARY:END -->
