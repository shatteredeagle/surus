# Surus: how to work here

Surus is a native 3D game about the life cycle of a sand creature: hoarder, then leviathan. Motes are the leviathan's food. It is inspired by Dune's ecology but is **not** a Dune game. Use original names only.

- **Design:** the design doc is private and is not kept in this repo. Ask the owner for access if you cannot open it, and never commit its link or a copy. It marks things as decided, proposed or open. Never guess an open item silently: ask on the card, and build the stated default.
- **Plan:** `backlog doc view doc-2` maps the design to cards. `backlog decision list` holds the standing decisions.

## Take the next card

1. `git fetch`, then `backlog task list --ready --unassigned --limit 1`. The first card is the next one. Cards assigned to `@owner` need the owner's own judgement; never do them for the owner.
2. Claim it: `backlog task edit SURUS-NNN -s "In Progress" -a @your-name`, record a short `--plan`, commit and push. Other workers see claims on pushed branches.
3. Build it. Keep to the card. Work you discover becomes a note on the card, or a question with `backlog task ask`. Every new idea the owner has for the game gets its own card. A card records an idea and is not a go-ahead to build it.
4. Finish it: check each criterion only with evidence, write `--final-summary`, set it to Done. Commit as `SURUS-NNN: what changed`.
5. If nothing is ready and unassigned, stop and say which `@owner` card is blocking.

**Never build past an open gate.** Cards titled "Play ... give a verdict" or "decide pass or fail" exist to catch bad ideas early.

## Keep out of the repo

No personal names, account or billing details, links to private docs, or links to Claude sessions, in files or commit messages.

## Rules for the code

- Godot 4.8 stable, typed GDScript. A missing type is an error.
- Game rules go in `src/rules`: plain scripts, no nodes, with tests in `tests/unit`. Numbers go in `data/*.tres`.
- Prefer established patterns. If something is homemade, say so in the card and add the `homemade` label.
- New add-ons need a card that shows the need.

## Check your work

- `tools/check.sh` runs every check. Run it before each push; GitHub runs it again on every push.
- A push to `main` publishes the browser version to https://shatteredeagle.github.io/surus/. `tools/export_web.sh <commit>` builds the same thing into `build/web`.
- `tools/export_mac.sh <commit>` builds the Mac app into `build/`. The GitHub Mac build starts only by hand.
- `tools/bots.sh` lets test players play many games side by side and compares each hazard with none. Run it when you change hazards, hunters or noise. It takes about 10 minutes for `--seeds 24`.
- `tools/capture.sh` renders real frames to `captures/` on a machine without a display. Use it, and look at the images, for anything visible. Passing headless tests do not prove the screen is right.

<!-- BACKLOG.MD GUIDELINES START -->
<!-- backlog.md-instructions-version: 2.0.0 -->
## Backlog.md

This project uses Backlog.md for tasks (plans, acceptance criteria, Q&A), drafts, milestones, docs and project decisions.

- `backlog agent-instructions` — Start here for Backlog work.
- `backlog <command> --help` — Commands and options (record changes via CLI only).
<!-- BACKLOG.MD GUIDELINES END -->
