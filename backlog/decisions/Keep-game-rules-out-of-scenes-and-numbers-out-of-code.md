---
updated_date: '2026-12-25T21:11:39Z'
id: decision-003
title: Keep game rules out of scenes and numbers out of code
date: '2026-12-25T21:11:20Z'
status: proposed
---
## Context

<!-- SECTION:CONTEXT:BEGIN -->
The design asks for testable rules and for balancing that never needs a code change.
<!-- SECTION:CONTEXT:END -->

## Decision

<!-- SECTION:DECISION:BEGIN -->
Rules are plain scripts under src/rules that never touch nodes. Tunable numbers live in typed Godot resource files under data.
<!-- SECTION:DECISION:END -->

## Consequences

<!-- SECTION:CONSEQUENCES:BEGIN -->
Rules can be tested headless and simulated in bulk. Godot resources were chosen over JSON because they are typed, readable as text and editable in the editor.
<!-- SECTION:CONSEQUENCES:END -->

## Alternatives

<!-- SECTION:ALTERNATIVES:BEGIN -->
JSON files; constants in code.
<!-- SECTION:ALTERNATIVES:END -->

