---
id: SURUS-045
title: Save and load progress
status: To Do
assignee: []
created_date: '2026-12-25T21:10:35Z'
updated_date: '2026-12-26T14:22:57Z'
field_updated_at:
  content: '2026-12-26T14:22:57.535Z'
labels:
  - economy
  - tooling
milestone: m-3
dependencies:
  - SURUS-041
references:
  - 'Design doc section: Open questions'
priority: high
type: feature
ordinal: 45000
workflow_history:
  - at: '2026-12-25T21:10:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Permanent progress is worthless if closing the game loses it. The format will change often while the design moves, so old saves need a way forward.

**In scope:** saving and loading permanent progress, versions, damaged files. **Out of scope:** saving in the middle of a run, cloud saves, settings (SURUS-059), more than one save slot.

**Start here:** `src/rules/progress.gd` (from SURUS-041) holds what to save. Turn it into plain data in `src/rules/save_codec.gd` (new), and touch the disk only in `src/save/save_store.gd` (new). Use JSON, not Godot resource files, because a resource file can carry a script. Write to a temporary file, then rename it over the old one, which is the established safe way. In the browser, Godot keeps user files in the browser's own storage, so test there too.

**Check it by:** `tests/unit/test_save_codec.gd` (new), an integration test that damages a file on purpose, and one real close and reopen of a build.

**OPEN:** does anything progress while the game is closed? Build the stated default: no. **OPEN:** when to save. Suggested default: after each hoarder run, each merge, each burst and each purchase, so leaving loses only the run being played.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Permanent progress survives closing and reopening the game, on desktop and in the browser
- [ ] #2 If saving stops halfway, the last good save still loads, checked in a test
- [ ] #3 Saves carry a version, and a test upgrades a stored sample of an older version
- [ ] #4 A damaged save is kept aside under another name and the player is told, and it is never silently replaced
- [ ] #5 A save from a newer version is refused politely and left untouched
- [ ] #6 Loading a save cannot run code from the file
- [ ] #7 Closing the game between two hoarder runs and opening it again returns to the same life
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:36Z by @claude

> Does anything progress while the game is closed? Building the stated default: no.
<!-- SECTION:QUESTIONS:END -->
