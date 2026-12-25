---
id: decision-006
title: Build the Mac app on a Linux runner with ad-hoc signing
date: '2026-12-25T21:11:21Z'
status: proposed
---
## Context

<!-- SECTION:CONTEXT:BEGIN -->
The owner tests on a MacBook. Apple Silicon will not run unsigned code, but notarising needs a paid account. GitHub Mac runners cost more on private repos.
<!-- SECTION:CONTEXT:END -->

## Decision

<!-- SECTION:DECISION:BEGIN -->
Export the universal Mac app from Linux using Godot's built-in ad-hoc signature.
<!-- SECTION:DECISION:END -->

## Consequences

<!-- SECTION:CONSEQUENCES:BEGIN -->
macOS blocks the app if it was downloaded with a browser; fetching it with the GitHub CLI normally avoids that. Real signing is a later card.
<!-- SECTION:CONSEQUENCES:END -->

## Alternatives

<!-- SECTION:ALTERNATIVES:BEGIN -->
Mac runners; notarised builds from day one.
<!-- SECTION:ALTERNATIVES:END -->

