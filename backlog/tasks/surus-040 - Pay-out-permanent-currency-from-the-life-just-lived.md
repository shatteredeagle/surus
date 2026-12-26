---
id: SURUS-040
title: Pay out permanent currency from the life just lived
status: To Do
assignee: []
created_date: '2026-12-25T21:10:33Z'
updated_date: '2026-12-26T14:22:57Z'
field_updated_at:
  content: '2026-12-26T14:22:57.107Z'
labels:
  - economy
  - rules
milestone: m-3
dependencies:
  - SURUS-039
  - SURUS-091
references:
  - 'Design doc section: Upgrades and prestige'
priority: high
type: feature
ordinal: 40000
workflow_history:
  - at: '2026-12-25T21:10:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The burst pays residue, the permanent currency. A bigger life pays more, but doubling a life must pay less than double. Otherwise one endless life beats many, and the loop of lives stops making sense. A chosen burst and a starved one pay the same for the same life, so the reason to choose is the place and the moment, and a bigger life still pays more.

**In scope:** the payout rule, its data, a place to hold residue, and the payout line on the summary. **Out of scope:** what resets (SURUS-041), spending it (SURUS-042), saving it (SURUS-045), tuning the curve over many lives (SURUS-058).

**Start here:** `src/rules/life_record.gd` (from SURUS-038) is the input. Add `src/rules/payout.gd` (new), `src/rules/payout_tuning.gd` (new) and `data/economy/payout.tres` (new). Show the result in `src/ui/life_summary.gd` (from SURUS-038). Shipped idle games use square or cube roots, so this is an established pattern. Ordinary numbers are enough.

**Check it by:** `tests/unit/test_payout.gd` (new), and a capture of the summary for a short and a long life.

**OPEN:** what counts as a bigger life. The design says only that a larger life pays more. Suggested default: a weighted sum of food eaten, time lived and largest size, with the weights in data, then a square root, rounded down. A first life should pay enough for one permanent upgrade.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The payout is a fractional power of what the run earned, with the exponent and weights in the data file
- [ ] #2 Raising any one part of a life never lowers the payout, and doubling the whole score pays less than double
- [ ] #3 The summary shows what the life earned and how that became residue
- [ ] #4 Each life is paid exactly once
- [ ] #5 Tests cover zero, tiny and very large lives, and none gives a negative or invalid number
- [ ] #6 The same life pays the same whether the burst was chosen or forced by hunger, checked in a test
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
