---
id: SURUS-041
title: Reset phase upgrades between lives and keep permanent ones
status: To Do
assignee: []
created_date: '2026-12-25T21:10:34Z'
updated_date: '2026-12-26T14:23:00Z'
field_updated_at:
  content: '2026-12-26T14:23:00.370Z'
labels:
  - economy
  - rules
milestone: m-3
dependencies:
  - SURUS-040
references:
  - 'Design doc section: Upgrades and prestige'
priority: high
type: feature
ordinal: 41000
workflow_history:
  - at: '2026-12-25T21:10:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
There are two kinds of upgrade. Small ones last for one whole life, across all its hoarder runs. Permanent ones make every later life better. The player must be able to trust which is which.

**Behaviour:** a new hoarder run clears nothing that was banked or bought. Starting a new life sets water, biomass and their upgrades back to nothing. Residue and permanent unlocks stay.

**In scope:** one place that holds progress, and one rule for what resets when. **Out of scope:** the shop between lives (SURUS-042), saving to disk (SURUS-045), leaving a planet (SURUS-067).

**Start here:** `src/rules/upgrade_shop.gd` holds one phase's currency and upgrades. Add `src/rules/progress.gd` (new) to own the permanent side and to make fresh shops for each life. Put the reset table in `data/economy/resets.tres` (new): each layer, and the event that clears it (new run, new life, new planet, never). Keep it plain data, because SURUS-045 has to save it.

**Check it by:** `tests/unit/test_progress.gd` (new), which runs several lives and a planet change without a scene.

**Settled:** phase currency and phase upgrades last the whole life and clear at the burst. **OPEN:** the other two resets. Build the design's defaults: permanent currency resets on a new planet, and the planet tier never resets.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Starting a new life clears phase currency and phase upgrades for every phase
- [ ] #2 Permanent currency and unlocks survive a new life
- [ ] #3 Which layer resets when is one table in data, and a test changes that table and sees a different result
- [ ] #4 Asking for a new life twice in a row does no harm
- [ ] #5 Water and upgrades bought between two hoarder runs are still there on the next run of the same life, checked in a test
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

Asked 2026-12-25T21:10:34Z by @claude

> Does phase currency reset every run, and the permanent currency on a new planet? Building the stated default: yes to both.

Answered 2026-12-26T14:23:00Z

> Settled by the owner on December 26, 2026: water and hoarder upgrades last the whole life, across all its hoarder runs, and clear at the burst. Permanent currency still resets on a new planet, which is the stated default.
<!-- SECTION:QUESTIONS:END -->
