---
id: doc-003
title: Play a Mac build
created_date: '2026-12-25T21:27:43Z'
---
For the local Claude Code session on the owner's MacBook, or for the owner. Needs the GitHub CLI, signed in.

## Play in a browser

Open https://shatteredeagle.github.io/surus/ and click the game once to steer. Esc gives the mouse back. It is rebuilt on every push to `main`. A controller shows up after you press one of its buttons.

If a controller does the wrong things in the browser, open https://shatteredeagle.github.io/surus/controller.html. It asks for each control in turn, shows what the browser really sends, and copies the result as text.

## Get a Mac build

For now Claude exports the Mac app itself with `tools/export_mac.sh` and sends the zip in chat. Unzip it and see "If macOS blocks the app" below.

## Get the newest Mac build from GitHub

The Mac build is off for now. Start the "Mac app" workflow by hand on GitHub first.

```bash
REPO=shatteredeagle/surus
BRANCH=main
RUN=$(gh run list -R $REPO -b $BRANCH -w "Mac app" -s success -L 1 --json databaseId -q '.[0].databaseId')
ART=$(gh api repos/$REPO/actions/runs/$RUN/artifacts -q '[.artifacts[] | select(.name | startswith("Surus-mac"))][0].id')
mkdir -p ~/SurusBuilds && cd ~/SurusBuilds && rm -rf Surus.app
gh api repos/$REPO/actions/artifacts/$ART/zip > Surus.zip
ditto -x -k Surus.zip . && open Surus.app
```

An empty `RUN` means no green build exists yet.

## Run without a GitHub build

Install Godot 4.8 stable (standard, not .NET), clone the branch, then:

```bash
/Applications/Godot.app/Contents/MacOS/Godot --path . --import
/Applications/Godot.app/Contents/MacOS/Godot --path .
```

## If macOS blocks the app

The app has only an ad-hoc signature and is not notarised. Files fetched with the GitHub CLI are normally not blocked, but files from a browser or chat are. Clear the mark for this one app only, and leave Gatekeeper on:

```bash
xattr -dr com.apple.quarantine ~/SurusBuilds/Surus.app
```

## Controls

| Action | Keyboard and mouse | Xbox | PlayStation |
| --- | --- | --- | --- |
| Steer | Mouse or trackpad, or A D and arrow keys | Either stick | Either stick |
| Burrow forward | W | RT | R2 |
| Ping | Space or left click | A or RB | Cross or R1 |
| Switch listening | L | Y | Triangle |
| Upgrades and next run, between runs | Mouse, or arrow keys and Enter | D-pad or stick, then the button that pings | Same |
| Tuning panel | Tab | View | Create (Share on PS4) |
| In the tuning panel | Mouse | D-pad up and down to pick, left and right to change or press | Same |
| Free the mouse, then quit | Esc, Esc | Keyboard only | Keyboard only |

The panel also sets stick speed, mouse and trackpad speed, and whether up and down are inverted. Pair the controller in the Mac's Bluetooth settings, or plug it in, before or during play.

## Send feedback back

1. In the tuning panel, press **Copy values**. The text includes the build's commit.
2. Add it to the playtest card, with what felt good or bad:

```bash
backlog task edit SURUS-023 --comment "paste values and notes here" --comment-author @owner
```

3. Commit and push that change, or paste the text to Claude, who will record it.
