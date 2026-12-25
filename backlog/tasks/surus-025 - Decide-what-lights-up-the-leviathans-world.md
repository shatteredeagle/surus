---
id: SURUS-025
title: Decide what lights up the leviathan's world
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-25T22:27:39Z'
field_updated_at:
  content: '2026-12-25T22:27:39.986Z'
labels:
  - needs-owner
  - decision
  - leviathan
milestone: m-2
dependencies:
  - SURUS-023
references:
  - 'Design doc section: Seeing by sound'
priority: high
type: task
ordinal: 25000
workflow_history:
  - at: '2026-12-25T21:10:28Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The leviathan never pings. Something else must make the sound it sees by, or its world stays black. The design names this as one of the two questions that matter most, and only the owner can answer it.

**What to decide:**
1. Do distant hoarder pings light the leviathan's world? The owner's idea is to tie its senses back to the hoarders. No other game was found that does this, so it is a risk to test.
2. Does the leviathan's own movement make sound that shows the ground close by? This is an established idea.

**Choices:** both, only one, or neither. With neither, only food, creatures and machines would show, and silent rock would need another warning.

**How to get a feel for it:** press L in the prototype and swim for a few minutes. Only things that make noise draw themselves. No leviathan code is needed.

**OPEN:** both questions. The design states no default. Suggested default, not decided: build both as separate switches (SURUS-032 and SURUS-033), so the owner can compare them in SURUS-039.

**What hangs on it:** SURUS-030 waits for this card. If an answer is no, archive the matching card.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each of the two questions has a yes, no or "try it" answer, recorded in one project decision
- [ ] #2 SURUS-032 and SURUS-033 are updated or archived to match, and SURUS-030 and SURUS-039 no longer depend on an archived card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 The decision is in the owner's own words and marked accepted with the backlog CLI
- [ ] #2 Both questions on this card are answered there
- [ ] #3 The decision holds no private links or personal names
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:28Z by @claude

> Do hoarder pings light the leviathan's world?

### Q2

Asked 2026-12-25T21:10:28Z by @claude

> Does its own movement make sound it can use?
<!-- SECTION:QUESTIONS:END -->
