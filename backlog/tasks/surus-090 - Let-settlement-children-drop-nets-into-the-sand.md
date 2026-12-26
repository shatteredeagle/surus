---
id: SURUS-090
title: Let settlement children drop nets into the sand
status: To Do
assignee: []
created_date: '2026-12-25T22:39:21Z'
updated_date: '2026-12-26T14:22:59Z'
field_updated_at:
  content: '2026-12-26T14:22:59.219Z'
labels:
  - hoarder
milestone: m-5
dependencies:
  - SURUS-056
  - SURUS-086
  - SURUS-091
priority: medium
type: feature
ordinal: 56500
workflow_history:
  - at: '2026-12-25T22:39:21Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The people walking on the surface look good from below, and the owner would like them to matter. The idea: they are children who pester hoarders by dropping nets and other things into the sand to catch them. This is an early thought to flesh out with the owner, not a finished design.

**Behaviour:** you see the children's footsteps as echoes above you. You do not see what they dropped or where. A ping shows it only very faintly. So a place where footsteps stopped for a while is the warning sign.

**Settled by the owner:** you can struggle free of a net, so a net never ends the run.

**In scope:** one kind of net, dropped by the children of SURUS-056, being caught in it, and struggling free. **Out of scope:** other traps, final models (SURUS-075), and the children's own hunting, which is SURUS-056.

**Start here:** `src/hoarder/walker.gd` moves people on the surface and makes their footsteps. Water pockets in `src/hoarder/water_pocket.gd` show how a thing sits in the sand and answers a ping.

**Check it by:** unit tests for dropping and catching, then captures from below of a child dropping a net and of the net under a ping.

**Practice:** hidden traps are common, and advice on trap design is to always give a clue the player could have noticed. Here the clues are the footsteps that stop and the faint echo. Both must work before nets are added in number.

**OPEN, ask the owner before building:** how you struggle free, and what it costs. Suggested default: press the dash button a few times. Each press makes noise and costs a little of the water found on this run. It never costs energy or water already banked, and it never ends the run. Nobody is shown hurting or being hurt, as on SURUS-056.
**OPEN:** what else they drop. Suggested default: only nets at first.
**OPEN:** does dropping a net make a sound you can hear? Suggested default: yes, a soft one, for players who listen closely.
**OPEN, values to tune:** how faint a net is under a ping, how many can lie in the sand, and how long they stay.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The owner's answers to the open questions are recorded on this card before anything is built
- [ ] #2 A child stops walking, drops a net into the sand below, and walks on, and the footsteps show it
- [ ] #3 A net cannot be seen without a ping, and a ping shows it very faintly but visibly in captured frames
- [ ] #4 Swimming into a net does what the owner decided, and the player can always get free, checked in tests
- [ ] #5 Net numbers, faintness and effects are in data files
- [ ] #6 The owner has played it and said whether being caught feels fair
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
