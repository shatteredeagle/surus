---
id: SURUS-065
title: Decide the planet tier's currency and upgrades
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:42Z'
updated_date: '2026-12-25T22:27:45Z'
field_updated_at:
  content: '2026-12-25T22:27:45.955Z'
labels:
  - needs-owner
  - decision
  - planets
milestone: m-6
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Open questions'
priority: high
type: task
ordinal: 65000
workflow_history:
  - at: '2026-12-25T21:10:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Decided: turning a whole planet to desert earns another set of upgrades. The design leaves open what they cost, what they do and when a planet is finished. Nothing in SURUS-066 or SURUS-067 can be built properly before the owner answers.

**What to decide:**
1. The currency of the planet tier, and how it is earned.
2. What its upgrades do. The proposed rule is that every layer adds something new to do, not only bigger numbers.
3. What counts as a finished planet: for example a number of lives, a total of residue, or a visible state of the world.
4. Whether this tier ever resets. The stated default is never.

**To help you decide:** play notes from SURUS-063 and the life lengths from SURUS-058 show how long one planet lasts now.

**OPEN:** all four. The design has a default only for the fourth. Suggested defaults, not decided: a planet is finished when enough total residue has been earned there. Finishing pays one point of a new currency. Its upgrades each change a rule of a phase, for example starting with a small swarm.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Currency, upgrade list, reset rule and finish condition are recorded as project decisions
- [ ] #2 At least three planet-tier upgrades are named, each with one line on what it lets the player do
- [ ] #3 SURUS-066, SURUS-067 and any other dependent card are updated to match
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 The decisions are in the owner's own words and marked accepted with the backlog CLI
- [ ] #2 Every question on this card is answered there
- [ ] #3 The decisions hold no private links or personal names
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:43Z by @claude

> What is the planet tier's currency, and what do its upgrades do?

### Q2

Asked 2026-12-25T21:10:43Z by @claude

> What counts as a fully terraformed planet?

### Q3

Asked 2026-12-25T21:10:43Z by @claude

> Does the planet tier ever reset? The stated default is never.
<!-- SECTION:QUESTIONS:END -->
