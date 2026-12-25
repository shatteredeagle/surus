---
id: SURUS-006
title: Build a Mac app on GitHub for every push
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:21Z'
updated_date: '2026-12-25T22:18:27Z'
field_updated_at:
  status: '2026-12-25T21:14:45.202Z'
  assignee: '2026-12-25T21:14:45.202Z'
  content: '2026-12-25T22:18:27.450Z'
labels:
  - tooling
  - release
milestone: m-0
dependencies:
  - SURUS-005
references:
  - 'Design doc section: Engine'
modified_files:
  - tools/export_mac.sh
  - tools/check_mac_app.py
  - export_presets.cfg
priority: high
type: chore
ordinal: 6000
workflow_history:
  - at: '2026-12-25T21:10:21Z'
    status: To Do
  - at: '2026-12-25T21:14:45Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T21:27:44Z'
    checked: {ac: [2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner tests on a MacBook, not on the machine that writes the code. Unsigned builds are fine at first, but Apple Silicon refuses to run code with no signature at all, so the build needs at least Godot's built-in ad-hoc signature. Exporting from a Linux runner avoids the higher cost of Mac runners on a private repo.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every push that passes the checks produces a downloadable universal Mac app
- [x] #2 The app carries an ad-hoc signature for both arm64 and x86_64
- [x] #3 The file name and the running game both show the commit it was built from
- [ ] #4 The export runs on a Linux runner and fails the job when Godot prints an export error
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
Export universal app on Linux with the built-in ad-hoc signature, check both CPU slices for a signature, smoke-start the exported data.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Export from Linux works: universal app, executable, ad-hoc signature found on both arm64 and x86_64, exported data starts cleanly. Not yet started on a real Mac. Criteria 1 and 4 need a GitHub run.

The GitHub Mac build is off at the owner's request and starts only by hand (.github/workflows/mac.yml). The browser version is used for now (SURUS-084).
<!-- SECTION:NOTES:END -->
