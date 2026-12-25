---
id: SURUS-098
title: Add Sereth pockets that throw ghost echoes
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:43Z'
updated_date: '2026-12-25T23:12:00Z'
field_updated_at:
  content: '2026-12-25T23:12:00.217Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-013
  - SURUS-017
priority: medium
type: feature
ordinal: 24960
workflow_history:
  - at: '2026-12-25T22:58:43Z'
    status: In Progress
  - at: '2026-12-25T23:12:00Z'
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Not every echo is true. A Sereth pocket throws ghosts that look like water on a ping, so you have to decide what to trust.

**Name:** the owner chose Sereth for this game's own rare substance. Keep it easy to change: it is a display name in one place. A quick search found it only as a character on a small world-building site.

**Behaviour:** the pocket itself is violet. Around it, a ping shows three shapes that look like water. Swim into one and it falls apart and gives nothing. It comes back later.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** false contacts and decoys are common in sonar and radar games. Making them look like the thing you want is a small step from there. The exact form is homemade.

**OPEN:** what is the clue? Suggested default: ghosts waver slightly, and one violet pocket is always near.
**OPEN:** is Sereth itself worth something? Suggested default: not yet. It is worth asking, since the substance could become a reward.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 On a ping a ghost has the colour and brightness of water, and wavers slightly
- [x] #2 Touching a ghost gives no water and makes it vanish for a while, checked in tests
- [x] #3 Every ghost has a violet pocket within 15 metres
- [x] #4 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #5 The owner has played it and said keep, change or drop
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Three pockets with three ghosts each. A ghost comes back after 20 seconds. A ghost can hang partly inside rock, which gives it away. The name is only in Palette, the panel label and one message. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.
<!-- SECTION:NOTES:END -->
