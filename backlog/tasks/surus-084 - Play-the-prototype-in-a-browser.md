---
id: SURUS-084
title: Play the prototype in a browser
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:18:26Z'
updated_date: '2026-12-25T22:29:19Z'
field_updated_at:
  content: '2026-12-25T22:29:19.546Z'
labels:
  - tooling
milestone: m-1
dependencies:
  - SURUS-004
  - SURUS-082
priority: high
type: feature
ordinal: 22600
workflow_history:
  - at: '2026-12-25T22:18:27Z'
    status: In Progress
  - at: '2026-12-25T22:29:19Z'
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A browser link is the quickest way for the owner to play each new build, with nothing to download or unblock. The browser can only use Godot's Compatibility renderer, so the look has to be matched to the desktop renderer, above all the bright surface and the dark shapes against it. The Mac build on GitHub is off for now.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every push to main that passes the checks publishes the browser version to GitHub Pages
- [x] #2 Echoes, the surface and shapes seen against it look close to the desktop version side by side
- [x] #3 Escape never quits the game in a browser, and the screen says to click to steer
- [ ] #4 The owner has played it in a browser with keyboard, trackpad and controller, and heard its sounds
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Export without threads, because GitHub Pages cannot send the headers threads need. Brighten the light term in the shaders for the Compatibility renderer. Publish with GitHub's own Pages actions.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Threadless export and the Pages actions are the standard way. Rendered with both renderers and compared side by side, and run in Chromium.

GitHub published the browser version from main (commit 4fcdba2). Real play on the MacBook has started; the last criterion waits for sound and controller.
<!-- SECTION:NOTES:END -->
