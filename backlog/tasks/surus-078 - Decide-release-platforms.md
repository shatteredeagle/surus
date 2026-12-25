---
id: SURUS-078
title: Decide release platforms
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:48Z'
updated_date: '2026-12-25T22:27:48Z'
field_updated_at:
  content: '2026-12-25T22:27:48.189Z'
labels:
  - needs-owner
  - decision
  - release
milestone: m-7
dependencies:
  - SURUS-039
references:
  - 'Design doc section: Open questions'
priority: medium
type: task
ordinal: 78000
workflow_history:
  - at: '2026-12-25T21:10:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner decides where the game is released. The answer sets what to build, test and sign, and how much controller and speed work is needed.

**Where things stand:** the owner tests on a MacBook. Mac and browser builds exist. The design's older default was Linux for development and Windows for release, and it also lists Steam Deck as a choice.

**What to decide:**
1. Which of Mac, Windows, Linux and Steam Deck ship first, and which later.
2. Whether the browser version is only a quick way to test. The design says this is a native game and not a browser game.
3. Where players get it, for example a store or a download page.
4. The weakest machine it should run on.

**What hangs on it:** SURUS-079 (other builds), SURUS-080 (Mac signing, which needs a paid account) and SURUS-077 (speed).

**OPEN:** all four. Suggested default, not decided: Mac and Windows first, Linux and Steam Deck later, and the browser version stays a test tool.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The release platforms, in order, are recorded as a project decision
- [ ] #2 The decision says whether the browser version ships or stays a test tool
- [ ] #3 Each chosen platform has a test machine or a named tester role
- [ ] #4 Dependent cards SURUS-077, SURUS-079 and SURUS-080 are updated or archived to match
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 The decision is in the owner's own words and marked accepted with the backlog CLI
- [ ] #2 The question on this card is answered there
- [ ] #3 The decision holds no personal names, prices or account details
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:48Z by @claude

> Which platforms ship: Mac, Windows, Linux, Steam Deck? Builds are Mac only until answered.
<!-- SECTION:QUESTIONS:END -->
