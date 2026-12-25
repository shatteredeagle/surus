---
id: SURUS-080
title: Sign and notarise the Mac app
status: To Do
assignee: []
created_date: '2026-12-25T21:10:49Z'
updated_date: '2026-12-25T22:27:48Z'
field_updated_at:
  content: '2026-12-25T22:27:48.490Z'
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
Unsigned builds are fine for the owner, but macOS blocks them for strangers. Signing and notarising is Apple's standard answer.

**In scope:** signing and notarising in the Mac build, and safe handling of the secrets. **Out of scope:** the Mac App Store and signing for other platforms.

**Needs the owner first:** a paid Apple Developer account, and adding the secrets to GitHub. Only the owner can do both. Ask on this card with exact steps, and never ask for a secret in chat, a card or a file. If SURUS-078 says no Mac release, archive this card.

**Start here:** `.github/workflows/mac.yml`, `tools/export_mac.sh` and the Mac preset in `export_presets.cfg`, which now uses Godot's ad-hoc signature (decision-006). Godot can sign and notarise from Linux with the open tool rcodesign, so a Mac runner may not be needed. Check Godot's current export guide first. `tools/check_mac_app.py` checks signatures and should learn to check this one.

**Check it by:** a build with secrets and one without. Then download it with a browser on a Mac that has never seen it, because files fetched by other tools skip the check.

**OPEN:** is there an account to use? No default. Until then builds stay ad-hoc signed.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A build downloaded with a browser opens on a Mac that has never seen it, with no warning beyond the usual first-open question
- [ ] #2 Signing secrets live only in GitHub's secret store, and no log or file shows them
- [ ] #3 Builds without the secrets still work and are clearly marked as unsigned
- [ ] #4 Pull requests from strangers cannot reach the secrets
- [ ] #5 decision-006 is updated to match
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
