---
id: SURUS-012
title: Send every sound through one noise system
status: Done
assignee: []
created_date: '2026-12-25T21:10:23Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:18:02.748Z'
  content: '2026-12-25T21:32:59.303Z'
labels:
  - sound-sense
  - rules
milestone: m-1
dependencies:
  - SURUS-003
references:
  - 'Design doc section: Seeing by sound'
modified_files:
  - src/rules/noise_bus.gd
  - src/rules/noise_event.gd
  - tests/unit/test_noise.gd
priority: high
type: feature
ordinal: 12000
workflow_history:
  - at: '2026-12-25T21:10:24Z'
    status: To Do
  - at: '2026-12-25T21:18:02Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Pings, footsteps, digging and hunters all matter to both what the player sees and who finds the player. If each feature invents its own path, the later listening phase cannot reuse any of it. Listeners must learn only where a noise was, never where its maker is now.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Any object can emit a noise with position, reach, loudness, kind and maker
- [x] #2 A listener hears a noise only within its reach, and louder when closer
- [x] #3 Listeners get a snapshot of the position, and cannot read the live position through it
- [x] #4 The rules are tested without a scene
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
NoiseBus carries frozen NoiseEvent snapshots with a maker ID and no maker reference. Owned by the phase scene and passed in, not a global. Tested without a scene. Event bus is an established pattern.
<!-- SECTION:FINAL_SUMMARY:END -->
