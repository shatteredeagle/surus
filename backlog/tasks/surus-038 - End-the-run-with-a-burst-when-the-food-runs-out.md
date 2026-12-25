---
id: SURUS-038
title: End the run with a burst when the food runs out
status: To Do
assignee: []
created_date: '2026-12-25T21:10:33Z'
updated_date: '2026-12-25T22:28:25Z'
field_updated_at:
  content: '2026-12-25T22:28:25.241Z'
labels:
  - leviathan
milestone: m-2
dependencies:
  - SURUS-028
  - SURUS-029
references:
  - 'Design doc section: The three phases'
priority: high
type: feature
ordinal: 38000
workflow_history:
  - at: '2026-12-25T21:10:33Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
When the food runs out, the leviathan bursts and the run ends. The burst feeds the desert for the next life. The owner chose to put it here because it gives the run a better ending. It must read as a payoff and not as a failure.

**In scope:** the starving moment, a short burst sequence, a record of the life, and a summary with a way to go again. **Out of scope:** paying currency (SURUS-040), spending it (SURUS-042), starting again as a mote (SURUS-052), final sound (SURUS-076).

**Start here:** the end signal of `src/rules/hunger_clock.gd` (from SURUS-026). Collect the life's facts in `src/rules/life_record.gd` (new), a plain data object, because SURUS-040 pays from it. The sequence goes in `src/leviathan/burst.gd` (new) and the screen in `src/ui/life_summary.gd` (new).

**Check it by:** a unit test for the record, an integration test that starves a leviathan and counts bursts, and captures of the sequence and the summary.

**OPEN:** can the player burst early, by choice? The design ties the burst to the food running out. Suggested default: no. **OPEN:** its length. Suggested default: about 6 seconds, and it can be skipped after the first time.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Starving gives a visible and audible warning first, then a short burst sequence, then a summary of the life
- [ ] #2 The summary reports time lived, food eaten and largest size, and the values match the life record
- [ ] #3 From the summary, one press starts a new life. Until SURUS-052, that life is the leviathan phase
- [ ] #4 The burst cannot trigger twice, even if energy reaches zero again during the sequence
- [ ] #5 No text calls it a death or a failure
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
