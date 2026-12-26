---
id: SURUS-063
title: Play three lives in a row and give a verdict
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:42Z'
updated_date: '2026-12-26T14:22:58Z'
field_updated_at:
  content: '2026-12-26T14:22:58.499Z'
labels:
  - needs-owner
milestone: m-5
dependencies:
  - SURUS-057
  - SURUS-058
  - SURUS-060
  - SURUS-061
  - SURUS-062
  - SURUS-044
  - SURUS-083
references:
  - 'Design doc section: The loop'
priority: high
type: task
ordinal: 63000
workflow_history:
  - at: '2026-12-25T21:10:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
This gate checks that the loop holds together, and that a second life feels better than the first. Planets, final art and final sound all wait for it.

**How to play it:** start with no save and play three whole lives in one sitting, with the current build. Spend residue between lives. Afterwards, ask someone else to play one life.

**What to answer:** pass or fail. Please also settle:
- Which change between phases works best, and which feels like a cut?
- How long should a first life and a late life last? The current times are on SURUS-058.
- Are the ghost trail, the swarm and the two hunters worth keeping as they are?
- The glow upgrade (SURUS-083): should hunters glow too? Should it last one life or be permanent?
- Was there a point where you wanted to stop?
- Do you miss a calm start? If so, the parked mote phase could come back as an opening that is played once.

If it fails, new cards change the loop before planets begin.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Calm, tense and powerful each come through
- [ ] #2 The third life is clearly faster than the first
- [ ] #3 You want to start a fourth
- [ ] #4 It holds 60 frames per second on the MacBook, with a full swarm and through every change of phase
- [ ] #5 The questions in the description are answered
- [ ] #6 Notes are recorded on this card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 The verdict is pass or fail, in the owner's own words, with the build commit it applies to
- [ ] #2 Three lives were played in one sitting from an empty save, and their lengths are noted
- [ ] #3 Every criterion was judged by playing, not from captures or the simulation
- [ ] #4 Each problem has a card or a recorded reason for none before SURUS-064, SURUS-072 or any other dependent card starts
<!-- DOD:END -->
