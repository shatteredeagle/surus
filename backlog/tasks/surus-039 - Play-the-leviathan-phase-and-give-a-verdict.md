---
id: SURUS-039
title: Play the leviathan phase and give a verdict
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:33Z'
updated_date: '2026-12-27T00:29:44Z'
field_updated_at:
  content: '2026-12-27T00:29:44.186Z'
labels:
  - needs-owner
  - leviathan
milestone: m-2
dependencies:
  - SURUS-029
  - SURUS-031
  - SURUS-032
  - SURUS-033
  - SURUS-034
  - SURUS-036
  - SURUS-037
  - SURUS-038
references:
  - 'Design doc section: The three phases'
priority: high
type: task
ordinal: 39000
workflow_history:
  - at: '2026-12-25T21:10:33Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
This gate checks that the payoff phase feels powerful yet starving, and clearly unlike the hoarder. The payout and everything after wait for it.

**How to play it:** open the leviathan scene from the current build and play at least three lives in a row. In one, only charge. In another, stop often to listen. Try the live sliders, above all how much speed costs hearing.

**What to answer:** pass or fail. Please also settle:
- Do distant hoarder pings help you plan a route? Keep, change or drop them (SURUS-032).
- Does the leviathan's own rumble make rock fair? (SURUS-033)
- Is growing a real choice, or is bigger always better? (SURUS-029)
- Does water as a danger work? (SURUS-034)
- Does the burst feel like a payoff? (SURUS-038)
- Is a life too short or too long?

If it fails, new cards change this phase before any other work goes on.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Planning a route through food is interesting on the third life in a row
- [ ] #2 Slowing down to listen is sometimes the right choice
- [ ] #3 The phase feels clearly different from the hoarder
- [ ] #4 It holds 60 frames per second on the MacBook in the densest food field
- [ ] #5 Pings, rumble, growth and water are each marked keep, change or drop
- [ ] #6 Notes and tuned values are recorded on this card
- [ ] #7 The owner has said whether choosing when and where to burst felt like a real choice
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Every criterion was judged by playing at least three lives, not from captures or tests
- [ ] #2 Copied tuning values are on this card, or a note says the defaults were kept
- [ ] #3 The verdict is pass or fail, in the owner's own words, with the build commit it applies to
- [ ] #4 Each problem has a card or a recorded reason for none, and tuned values are in the data files, before SURUS-040 starts
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Already liked by the owner: distant rock shimmering into outline when far-off hoarders ping (SURUS-032).
<!-- SECTION:NOTES:END -->
