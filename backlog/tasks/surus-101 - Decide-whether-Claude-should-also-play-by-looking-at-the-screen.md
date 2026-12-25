---
id: SURUS-101
title: Decide whether Claude should also play by looking at the screen
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T23:17:43Z'
updated_date: '2026-12-25T23:17:50Z'
field_updated_at:
  labels: '2026-12-25T23:17:50.434Z'
labels:
  - tooling
  - decision
  - needs-owner
milestone: m-1
dependencies:
  - SURUS-100
  - SURUS-023
priority: low
type: spike
ordinal: 24985
workflow_history:
  - at: '2026-12-25T23:17:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The bots (SURUS-100) play fast but see numbers, not the picture. The owner asked for ways that Claude can drive the game and build its own feedback. A second way is to freeze the game, look at a screenshot, choose a move and step on.

This card records an idea. It is not a go-ahead to build.

**What it could add:** whether a screen is readable, whether hints make sense, and whether a new player would understand a hazard. **What it costs:** it is slow, uses many tokens, and is newer and less proven.

**Start here:** `tools/capture` already drives the game and saves frames, which is half of it.

**Practice:** two free kits were reported, not tried: satelliteoflove/godot-mcp, which freezes and steps time but needs the editor open, and Erodenn/godot-mcp-runtime, which needs no add-on. A new add-on needs a card that shows the need, so the suggested first step is to extend our own capture scripts.

**OPEN:** is it worth it after the bots? Suggested default: no, until the bots and the owner's play leave a question that only looking can answer.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The owner has decided yes, no or later, with the reason
- [ ] #2 If yes, a card for the first version exists with its limits
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
