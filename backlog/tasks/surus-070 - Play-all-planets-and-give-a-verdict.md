---
id: SURUS-070
title: Play all planets and give a verdict
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:45Z'
updated_date: '2026-12-25T22:28:26Z'
field_updated_at:
  content: '2026-12-25T22:28:26.186Z'
labels:
  - needs-owner
  - planets
milestone: m-6
dependencies:
  - SURUS-069
references:
  - 'Design doc section: Planets'
priority: medium
type: task
ordinal: 70000
workflow_history:
  - at: '2026-12-25T21:10:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
This gate checks the rule that every planet feels fundamentally different, and that moving on is a reward and not a loss. It is the last design gate before release work.

**How to play it:** use the current build and an ordinary save. Playing every planet to its end takes many hours, so a worker should first prepare one save close to finishing each planet. Play at least two lives on each planet, and go through leaving a planet once.

**What to answer:** pass or fail. Please also settle:
- Say each planet in one sentence. Do any two sound alike?
- Did the summary before leaving make clear what you would lose and keep?
- Is the hunted leviathan exciting or just unfair?
- Did the planet's change to desert make you want to finish it?
- Are three planets enough for a first release?
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each planet can be described in one sentence that fits no other
- [ ] #2 Moving on feels like a reward
- [ ] #3 The hunted leviathan feels tense and fair
- [ ] #4 The number of planets for the first release is recorded
- [ ] #5 Notes are recorded on this card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 At least two lives were played on each planet, and one planet was left for the next
- [ ] #2 Every criterion was judged by playing, not from captures or the simulation
- [ ] #3 Each problem has a card or a recorded reason for none before SURUS-081 starts
- [ ] #4 The verdict is pass or fail, in the owner's own words, with the build commit it applies to
<!-- DOD:END -->
