---
id: SURUS-051
title: Play the mote phase and give a verdict
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:37Z'
updated_date: '2026-12-26T14:23:00Z'
field_updated_at:
  content: '2026-12-26T14:23:00.271Z'
labels:
  - needs-owner
  - mote
milestone: m-4
dependencies:
  - SURUS-049
  - SURUS-050
references:
  - 'Design doc section: The three phases'
priority: low
type: task
ordinal: 51000
workflow_history:
  - at: '2026-12-25T21:10:38Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
> **Parked by the owner on December 26, 2026. Do not build.** The mote phase was replayed every life and did only one job, which the burst now does. Look at it again after SURUS-063, perhaps as an opening that is played once.

This gate checks that the opening is calm without being dull. It is the first thing a new player meets, so it also sets the mood for the whole game. Joining the phases together (SURUS-052) waits for it.

**How to play it:** open the mote scene from the current build. Play it once from start to end without rushing. Play a second time and touch the controls as little as you can.

**What to answer:** pass or fail. Please also settle:
- Is it too long, too short or right?
- Do the hazards add interest or just annoy? Keep, change or drop each one (SURUS-049).
- Can you tell how close you are to becoming a hoarder, without a number?
- Does looking down on drifting layers work, or do you want another view?
- Would you be happy to play this at the start of every life?
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The phase feels calm
- [ ] #2 There is still a reason to steer after five minutes
- [ ] #3 You can tell roughly how close the end is without a number
- [ ] #4 The hazards and the view are each marked keep, change or drop
- [ ] #5 Notes and tuned values are recorded on this card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Every criterion was judged by playing the phase at least twice, not from captures or tests
- [ ] #2 Copied tuning values are on this card, or a note says the defaults were kept
- [ ] #3 Each problem has a card or a recorded reason for none, and tuned values are in the data files, before SURUS-052 starts
- [ ] #4 The verdict is pass or fail, in the owner's own words, with the build commit it applies to
<!-- DOD:END -->
