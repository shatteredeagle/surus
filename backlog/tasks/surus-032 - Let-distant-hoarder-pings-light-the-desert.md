---
id: SURUS-032
title: Let distant hoarder pings light the desert
status: To Do
assignee: []
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-25T22:28:11Z'
field_updated_at:
  content: '2026-12-25T22:28:11.474Z'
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
- [ ] #1 A few distant hoarders ping on their own, out of step with each other, and light what is around them
- [ ] #2 The light fades like any echo and never tracks a moving thing live
- [ ] #3 One setting switches the feature off everywhere
- [ ] #4 A short play note records whether a route can be planned from pings alone, so the owner can judge it in SURUS-039
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
