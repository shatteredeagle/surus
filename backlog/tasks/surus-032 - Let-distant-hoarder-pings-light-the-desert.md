---
id: SURUS-032
title: Let distant hoarder pings light the desert
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-27T00:29:44Z'
field_updated_at:
  status: '2026-12-26T21:49:14.288Z'
  assignee: '2026-12-26T21:40:56.144Z'
  content: '2026-12-27T00:29:44.109Z'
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
As a hoarder, pinging gave you away. As the leviathan, the same pings from others would show you the way. That ties the two phases together. The owner is considering it but has not agreed to it. No other game was found that does this, so it is homemade.

**Do this only if** SURUS-025 says yes or "try it".

**Behaviour:** far-off hoarders ping on their own. Each ping spreads and briefly lights the rock, water and food around it. The player pieces together a route from these flashes.

**In scope:** a few stationary or wandering pinging hoarders, and one off switch. **Out of scope:** a full swarm (SURUS-053) and eating or merging with them.

**Start here:** pings already travel through `src/rules/noise_bus.gd` and are drawn by `src/sound/echo_field.gd`. In listen mode the field must refuse the player's pings but accept these. It keeps only the last 32 pings, so space them out. Add `src/leviathan/distant_hoarder.gd` (new), with its numbers in `data/leviathan/tuning.tres` (from SURUS-027).

**Check it by:** a test that the switch removes every such ping, captures of one flash over time, and a ten-minute play note.

**OPEN:** how many, and how often. Suggested default: five hoarders, one ping each every 6 to 10 seconds.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A few distant hoarders ping on their own, out of step with each other, and light what is around them
- [x] #2 The light fades like any echo and never tracks a moving thing live
- [x] #3 One setting switches the feature off everywhere
- [x] #4 A short play note records whether a route can be planned from pings alone, so the owner can judge it in SURUS-039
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
Default, not yet the owner's choice. Two switches: the hoarders, and whether their pings light the world. Play note, by scripted player and not by a person: a leviathan that goes only to food lit by a ping in the last 12 seconds lived 161 seconds on average over six lives, against 320 when hearing all food and 100 when blind.

2026-12-27: the owner keeps this.

Owner, 2026-12-27, while playing: rocks sometimes light up in the distance, and "that's *really* cool visual of the outline of something shimmering in the distance". Taken to be these pings. Protect this look when changing pings, rock or hearing. Pings now carry 10 times their reach to the eye, not 6, so that they still show while swimming fast (SURUS-031).
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Five distant hoarders ping and light what they reach, switchable for SURUS-039.
<!-- SECTION:FINAL_SUMMARY:END -->
