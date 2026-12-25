---
id: SURUS-018
title: Add one hunter that reacts to noise
status: Done
assignee: []
created_date: '2026-12-25T21:10:25Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.610Z'
  content: '2026-12-25T21:32:59.316Z'
labels:
  - hoarder
  - sound-sense
milestone: m-1
dependencies:
  - SURUS-013
  - SURUS-017
references:
  - 'Design doc section: The three phases'
modified_files:
  - src/rules/hunter_brain.gd
  - src/hoarder/hunter.gd
  - data/hoarder/hunter.tres
  - tests/unit/test_hunter_brain.gd
priority: high
type: feature
ordinal: 18000
workflow_history:
  - at: '2026-12-25T21:10:26Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The main tool must also be the main risk: every ping can get you found. Hiding only works if the hunter goes to where it heard you, not to where you are.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 With no noise, the hunter wanders
- [x] #2 A heard noise sends it to that spot, and a newer or louder one redirects it
- [x] #3 It gives up and wanders again after searching without result
- [x] #4 Being caught costs carried water and leaves time to escape, and does not end the session
- [x] #5 The decisions are tested without a scene
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
DoD 1: tools/check.sh passes locally; CI has not run yet, see SURUS-005.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Hunter goes to heard places only, searches, then gives up. The live position is used only within 5 metres. Being caught costs half the water and buys 6 seconds of peace; that cost is a placeholder, see the open question.
<!-- SECTION:FINAL_SUMMARY:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:26Z by @claude

> What should being caught cost? The doc does not say. Building: lose half the carried water, then the hunter backs off for a few seconds.
<!-- SECTION:QUESTIONS:END -->
