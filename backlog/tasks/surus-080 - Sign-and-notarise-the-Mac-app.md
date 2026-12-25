---
id: SURUS-080
title: Sign and notarise the Mac app
status: To Do
assignee: []
created_date: '2026-12-25T21:10:49Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  content: '2026-12-25T21:32:59.424Z'
labels:
  - release
milestone: m-7
dependencies:
  - SURUS-078
references:
  - 'Design doc section: Engine'
priority: medium
type: chore
ordinal: 80000
workflow_history:
  - at: '2026-12-25T21:10:49Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Unsigned builds are fine for the owner, but strangers would be blocked by macOS. This needs a paid Apple Developer account and secrets that only the owner can add.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A downloaded build opens on a Mac that has never seen it, with no warning beyond the usual first-open question
- [ ] #2 Signing secrets live only in GitHub's secret store
- [ ] #3 Ordinary pushes still build without them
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

Asked 2026-12-25T21:10:49Z by @claude

> Is there an Apple Developer account to use?
<!-- SECTION:QUESTIONS:END -->
