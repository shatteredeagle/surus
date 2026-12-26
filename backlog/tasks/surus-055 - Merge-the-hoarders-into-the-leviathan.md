---
id: SURUS-055
title: Merge the hoarders into the leviathan
status: To Do
assignee: []
created_date: '2026-12-25T21:10:39Z'
updated_date: '2026-12-26T14:22:57Z'
field_updated_at:
  content: '2026-12-26T14:22:57.967Z'
labels:
  - hoarder
  - leviathan
milestone: m-5
dependencies:
  - SURUS-052
  - SURUS-053
  - SURUS-091
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 55000
workflow_history:
  - at: '2026-12-25T21:10:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided: the phase ends when the hoarders come together, and the hunger clock starts at that moment. This is the turning point from prey to power, so the player should want it, see it coming and set it off.

**In scope:** progress toward the merge, the moment itself, and handing over to the leviathan. **Out of scope:** the swarm (SURUS-053), the general scene change (SURUS-052), the final sound and look (SURUS-075, SURUS-076).

**Start here:** `src/rules/merge_rule.gd` (new) says when the merge is possible and what it gives. It replaces the stand-in ending in `src/rules/life.gd` (from SURUS-052). The water total comes from `src/rules/run_clock.gd` (new card). The hoarders seen in the merge come from `src/hoarder/swarm.gd` (from SURUS-053). The reserve goes into `src/rules/hunger_clock.gd` (from SURUS-026).

**Check it by:** `tests/unit/test_merge_rule.gd` (new), an integration test of the exact moment the clock starts, and a capture sequence of the merge.

**Settled:** the total water gathered in this life makes the merge possible. Spending water never lowers that total, and the player chooses when to merge. Counting everything ever earned is an established pattern (Cookie Clicker and AdVenture Capitalist do it). Waiting for more gives a bigger starting reserve, with each bit adding a little less, so farming extra runs stops paying. **OPEN:** where the player sets it off. Suggested default: from the screen between runs. **OPEN:** how much water. Suggested default: what a new player gathers in about six runs, set in data.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The player can see how close the merge is, and when it is ready
- [ ] #2 The merge happens only when the player triggers it, and never as a surprise cut
- [ ] #3 The leviathan's hunger clock starts exactly at the merge, and does not run during loading
- [ ] #4 More total water gives a larger starting reserve, and doubling the extra water gives less than double, by a rule in data, checked in a test
- [ ] #5 A hunter cannot interrupt the merge once it has begun
- [ ] #6 Buying upgrades never moves the merge further away, checked in a test
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
