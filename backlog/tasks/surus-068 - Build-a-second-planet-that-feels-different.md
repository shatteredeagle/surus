---
id: SURUS-068
title: Build a second planet that feels different
status: To Do
assignee: []
created_date: '2026-12-25T21:10:44Z'
updated_date: '2026-12-26T14:22:58Z'
field_updated_at:
  content: '2026-12-26T14:22:58.809Z'
labels:
  - planets
milestone: m-6
dependencies:
  - SURUS-067
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 68000
workflow_history:
  - at: '2026-12-25T21:10:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided rule: each planet must feel fundamentally different. The owner's example for the second one was a harder mote phase and a safer hoarder phase. The mote phase is now parked, so the second planet needs a new idea.

**OPEN, ask the owner before building:** what makes this planet different. Suggested default: a safer hoarder phase and a hungrier leviathan phase.

Whatever it is, the planet must not feel like the first. The player's habits from the first planet should not simply carry over.

**In scope:** one planet file, one special rule, and its own look in gray-box quality. **Out of scope:** the hunted leviathan (SURUS-069) and final art (SURUS-072).

**Start here:** copy `data/planets/first_desert.tres` (from SURUS-064) to `data/planets/second.tres` (new) and change levels and threats. The special rule is the only new code, in the list made in SURUS-064. Hunters come from SURUS-056. Colours that carry meaning in `src/sound/palette.gd` stay the same on every planet.

**Check it by:** `tools/simulate_lives.sh` (from SURUS-058) for both planets, soak runs, and side-by-side captures of each phase.

**OPEN:** how the leviathan phase differs. It was not discussed, so ask before building it. Suggested default: food fields are few, large and far apart, so listening matters more. **OPEN:** the special rule. Suggested default: the current changes direction from time to time, in every phase.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Scripted players get caught clearly less often and starve clearly sooner than on the first planet, with the numbers in the notes
- [ ] #2 One special rule exists only here, and it can be noticed in both phases
- [ ] #3 Captures of the two planets can be told apart at a glance, while rock, water, danger and food keep their colours
- [ ] #4 The leviathan phase follows the owner's answer, or the stated default if there is none yet
- [ ] #5 Apart from the special rule, the planet is data only
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:44Z by @claude

> How should the leviathan phase differ on the second planet? It was not discussed.
<!-- SECTION:QUESTIONS:END -->
