---
id: SURUS-066
title: Show the planet changing between lives
status: To Do
assignee: []
created_date: '2026-12-25T21:10:43Z'
updated_date: '2026-12-25T22:27:46Z'
field_updated_at:
  content: '2026-12-25T22:27:46.123Z'
labels:
  - planets
  - proposed
milestone: m-6
dependencies:
  - SURUS-064
  - SURUS-065
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 66000
workflow_history:
  - at: '2026-12-25T21:10:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Progress should be seen, not only counted. Over many lives the world visibly turns to desert. This is proposed.

**Behaviour:** between lives, the player sees the planet from a distance. Each life pushes it a little further toward desert. The three phases also shift with it, for example less water and more open sand.

**In scope:** the measure of progress, the planet view and small changes inside the phases. **Out of scope:** leaving the planet (SURUS-067) and final art (SURUS-072, SURUS-073).

**Start here:** `src/rules/terraforming.gd` (new) turns lives into a value from 0 to 1, using the finish condition decided in SURUS-065. Store it in `src/rules/progress.gd` (from SURUS-041). Show it in `src/ui/between_lives.gd` (from SURUS-042). The planet file from SURUS-064 holds the first and last levels, and the phases use a mix of the two.

**Check it by:** `tests/unit/test_terraforming.gd` (new), an old save that still loads, and captures of the planet at 0, 25, 50, 75 and 100 percent.

**OPEN:** does the change alter how the phases play, or only how they look? Suggested default: mostly looks, plus a small shift in water and food, so a planet does not get harder by surprise.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each life moves the planet visibly toward desert, and it never moves back
- [ ] #2 Shown captures at five stages, a person can put them in order without a number
- [ ] #3 At least one visible thing changes inside each phase as the planet dries
- [ ] #4 The finish condition is the one the owner decided, and it is reported once
- [ ] #5 Progress survives closing the game
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
