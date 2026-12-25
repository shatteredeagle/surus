---
id: SURUS-077
title: Hold 60 frames per second at release quality
status: To Do
assignee: []
created_date: '2026-12-25T21:10:47Z'
updated_date: '2026-12-25T22:27:48Z'
field_updated_at:
  content: '2026-12-25T22:27:48.040Z'
labels:
  - tooling
milestone: m-7
dependencies:
  - SURUS-072
  - SURUS-074
  - SURUS-075
references:
  - 'Design doc section: First prototype'
priority: medium
type: task
ordinal: 77000
workflow_history:
  - at: '2026-12-25T21:10:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Final art tends to eat the budget that the prototype had to spare. A slow frame in the dark feels like a control that failed, so speed is part of the feel.

**In scope:** measuring, fixing the worst cases, and quality settings. **Out of scope:** new effects, and other platforms' builds (SURUS-079).

**Start here:** the frame rate is shown in `src/ui/tuning_panel.gd`. Add `tools/benchmark.gd` (new), which plays set moments and prints average and worst frame times, like `tools/soak.gd` but with drawing on. Known suspects: 32 pings worked out per pixel in `src/sound/echo.gdshaderinc`, the surface mesh in `src/hoarder/desert_surface.gd`, large mote fields (SURUS-028), a full swarm (SURUS-053) and trails (SURUS-074). Quality settings go in the screen from SURUS-059.

**Check it by:** the benchmark before and after each fix. **Needs the owner:** software rendering on a worker's machine says nothing about real speed. Give the owner one command, or one menu entry, and ask for the printed text on this card.

**OPEN:** the weakest machine to support. Suggested default: ask in SURUS-078, and until then aim at 30 frames per second on integrated graphics at the lowest setting.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The slowest known moment in each phase, on every planet built so far, holds 60 frames per second on the MacBook
- [ ] #2 No single frame in the benchmark takes longer than 50 milliseconds, including changes of phase
- [ ] #3 At least two quality settings exist, and the lower one is measurably faster
- [ ] #4 Lower quality never hides something the player needs to see, checked with captures
- [ ] #5 The repeatable measurement is documented in a Backlog doc
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
