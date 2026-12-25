---
id: decision-005
title: Give each phase its own scene and unit scale
date: '2026-12-25T21:11:21Z'
status: proposed
---
## Context

<!-- SECTION:CONTEXT:BEGIN -->
One shared world from speck to giant would go past the distance where Godot positions lose precision.
<!-- SECTION:CONTEXT:END -->

## Decision

<!-- SECTION:DECISION:BEGIN -->
Each phase is a separate scene with its own scale. State passes between phases as plain data.
<!-- SECTION:DECISION:END -->

## Consequences

<!-- SECTION:CONSEQUENCES:BEGIN -->
The hand-over between phases needs its own design work.
<!-- SECTION:CONSEQUENCES:END -->

## Alternatives

<!-- SECTION:ALTERNATIVES:BEGIN -->
One continuous world with origin shifting.
<!-- SECTION:ALTERNATIVES:END -->

