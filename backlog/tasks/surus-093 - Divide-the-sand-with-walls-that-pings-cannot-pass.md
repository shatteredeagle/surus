---
id: SURUS-093
title: Divide the sand with walls that pings cannot pass
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:41Z'
updated_date: '2026-12-25T23:11:59Z'
field_updated_at:
  content: '2026-12-25T23:11:59.664Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-012
  - SURUS-013
  - SURUS-018
priority: medium
type: feature
ordinal: 24910
workflow_history:
  - at: '2026-12-25T22:58:41Z'
    status: In Progress
  - at: '2026-12-25T23:11:59Z'
    checked: {ac: [1, 2, 3, 4, 5], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
You should not be able to see without end. The owner wants something that blocks sonar like a wall and divides the space into logical zones. The hoarder can swim through it, as it can through all sand. Only solid things stop it.

**Behaviour:** a tall curtain of dense sand. A ping lights the near side and nothing behind it. Hunters' ripples stop there too.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** blocked sonar exists in games: Barotrauma's sonar is disrupted by things in the way, according to a search excerpt. Dividing the space with curtains you can swim through is our own idea, so treat it as homemade.

**OPEN:** does it block noise both ways, so hunters cannot hear you through it? Suggested default: mostly. One fifth gets through, on a slider.
**OPEN:** how many, and where? Suggested default: four, with wide gaps between them.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A ping lights nothing behind a wall, and still lights things beside it, seen in captured frames
- [x] #2 The hoarder and the hunter can swim through a wall
- [x] #3 A hunter behind a wall hears clearly less, checked in tests
- [x] #4 Frame times with the walls on and off are in the notes
- [x] #5 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #6 The owner has played it and said keep, change or drop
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
Four walls. One fifth of a noise gets through, both ways, on a slider. A wall has no physics body, so nothing collides with it. Frame time with 32 pings lit, on a software renderer with no graphics card: 107.8 ms with all hazards off, 109.7 ms with walls only, 145.5 ms with every hazard on, 104.3 ms off again. The walls are cheap, but all hazards together cost about 35 percent more here. Check the frame rate in the tuning panel on the owner's Mac. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.
<!-- SECTION:NOTES:END -->
