---
id: SURUS-053
title: Let other hoarders follow as a swarm
status: To Do
assignee: []
created_date: '2026-12-25T21:10:38Z'
updated_date: '2026-12-26T14:22:57Z'
field_updated_at:
  content: '2026-12-26T14:22:57.762Z'
labels:
  - hoarder
  - proposed
milestone: m-5
dependencies:
  - SURUS-039
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 53000
workflow_history:
  - at: '2026-12-25T21:10:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Proposed: other hoarders follow you and collect water from places you have already found. You feel your presence grow, and the merge at the end of the phase has a cause you can see.

**In scope:** followers, collecting, their noise and a swarm size in the stats. **Out of scope:** selling swarm size (SURUS-054), the merge (SURUS-055), giving orders to followers.

**Start here:** flocking by three simple rules (keep apart, line up, stay together) is the established method. Put it in `src/rules/flock.gd` (new) and draw followers from `src/hoarder/swarm.gd` (new). Finding and draining water is in `src/hoarder/water_field.gd`, which now knows only one hoarder.

**Watch out:** `src/hoarder/hunter.gd` ignores every noise that the player's hoarder did not make. It must hear followers too, or a bigger swarm carries no risk.

**Check it by:** `tests/unit/test_flock.gd` (new), a longer `tools/soak.sh` run with fifty followers, and captures while turning near rock.

**OPEN:** can followers be lost? Suggested default: a hunter's catch scatters some, and they come back after a while. **OPEN:** starting size. Suggested default: three.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Followers keep together, and none ends a scripted ten-minute run stuck in or behind rock
- [ ] #2 They collect only from water the player has already found, and that water counts for the player
- [ ] #3 Swarm size is one number in the hoarder's stats, ready for SURUS-054 to sell
- [ ] #4 More followers make more noise, and a hunter can be drawn by a follower, checked in a test
- [ ] #5 Fifty followers run in the soak test with no errors, and the frame time is recorded for the owner to compare on the MacBook in SURUS-063
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
