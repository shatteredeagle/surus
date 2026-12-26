---
id: SURUS-042
title: Spend permanent currency between lives
status: To Do
assignee: []
created_date: '2026-12-25T21:10:34Z'
updated_date: '2026-12-26T14:22:57Z'
field_updated_at:
  content: '2026-12-26T14:22:57.323Z'
labels:
  - economy
  - ui
milestone: m-3
dependencies:
  - SURUS-041
references:
  - 'Design doc section: Upgrades and prestige'
priority: high
type: feature
ordinal: 42000
workflow_history:
  - at: '2026-12-25T21:10:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The space between lives is where the permanent layer is bought. It is not the screen between hoarder runs, which is a new card and spends water. Its main job is to make the small upgrades better, so each new life starts stronger and moves faster.

**In scope:** the screen, the first permanent upgrades and applying them. **Out of scope:** the auto-buyer (SURUS-043), the ghost trail (SURUS-044), planet upgrades (SURUS-067), final names (SURUS-071).

**Start here:** `src/rules/progress.gd` (from SURUS-041) holds residue. Reuse `src/rules/upgrade_def.gd` and `src/rules/upgrade_shop.gd` for pricing, with files in `data/permanent/` (new). The screen is `src/ui/between_lives.gd` (new), opened after `src/ui/life_summary.gd` (from SURUS-038). Put its words in one file, `data/text/names.tres` (new), because the shipped names are not chosen (decision-002).

**Check it by:** unit tests that a purchase changes the next life's stats, and captures of the screen with little and with plenty of residue.

**OPEN:** which permanent upgrades come first. Suggested default: "small upgrades are 10 percent stronger", which applies to every phase, plus one that starts a life with a little currency.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 After the summary, a screen lists permanent upgrades with price, effect and level owned
- [ ] #2 At least one permanent upgrade strengthens each phase's small upgrades, and it needs no new code when a phase is added
- [ ] #3 A test shows a purchase changes the stats of the very next life
- [ ] #4 The player can always go on without buying anything
- [ ] #5 The screen works with mouse, keyboard and controller
- [ ] #6 All names on it come from one file
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
