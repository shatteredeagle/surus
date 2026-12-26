#!/usr/bin/env python3
"""Plays many games with test players, side by side, and compares each hazard with none.

Usage: tools/bots.sh [--seeds 12] [--minutes 5] [--jobs N] [--only clay,all] [--out build/bots]
Writes results.csv and report.md to the --out folder.
"""

import argparse
import concurrent.futures
import csv
import json
import math
import os
import re
import statistics
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
HAZARDS = ["ringing", "walls", "clay", "currents", "tunnels", "shelves", "sereth"]
STYLES = ["careful", "middling", "reckless"]
SHOWN = [("caught", "Caught"), ("water", "Water found, before losses"), ("banked", "Water brought home"), ("upgrades", "Upgrades bought"), ("runs", "Runs finished"), ("run_seconds", "Seconds in finished runs"), ("chased_seconds", "Seconds chased")]
# Many comparisons are made at once, so a difference counts only when it is far from chance.
CLEAR = 3.0


def play(job):
    hazards, style, seed, minutes = job
    command = [os.environ.get("GODOT", "godot"), "--headless", "--fixed-fps", "60"]
    command += ["-s", "tools/bots/run_bot.gd", "--", hazards, style, str(seed), str(minutes)]
    done = subprocess.run(command, cwd=ROOT, capture_output=True, text=True, timeout=600)
    text = done.stdout + done.stderr
    # Godot can exit 0 after a script error, so read its output too.
    found = re.search(r"^RESULT (.*)$", text, re.M)
    if done.returncode or not found or re.search(r"^(SCRIPT ERROR|ERROR):", text, re.M):
        raise RuntimeError(f"{job} failed:\n{text[:1500]}")
    return json.loads(found[1])


def compare(rows, hazards, style, key):
    """Mean change against no hazards, for the same seeds, and whether it is clear."""
    base = {r["seed"]: r[key] for r in rows if r["hazards"] == "none" and r["style"] == style}
    with_it = {r["seed"]: r[key] for r in rows if r["hazards"] == hazards and r["style"] == style}
    changes = [with_it[seed] - base[seed] for seed in sorted(with_it)]
    mean = statistics.mean(changes)
    if len(changes) < 3:
        return mean, False
    error = statistics.stdev(changes) / math.sqrt(len(changes))
    return mean, abs(mean) > CLEAR * error and abs(mean) > 0


def report(rows, seeds, minutes):
    groups = [g for g in ["none", *HAZARDS, "all"] if any(r["hazards"] == g for r in rows)]
    lines = [f"{len(rows)} games: {seeds} per cell, {minutes:g} game minutes each.", ""]
    lines += ["Averages for one game. **Bold** differs from no hazards by more than chance", ""]
    for key, title in SHOWN:
        lines += [f"## {title}", "", "| Hazards | " + " | ".join(STYLES) + " |", "|---|---|---|---|"]
        for group in groups:
            cells = []
            for style in STYLES:
                own = [r[key] for r in rows if r["hazards"] == group and r["style"] == style]
                text = f"{statistics.mean(own):.1f}"
                if group != "none":
                    change, clear = compare(rows, group, style, key)
                    text += f" ({change:+.1f})"
                    text = f"**{text}**" if clear else text
                cells.append(text)
            lines.append(f"| {group} | " + " | ".join(cells) + " |")
        lines.append("")
    lines += ["## How often each hazard was met, per game", ""]
    met = ["rings", "clay_seconds", "current_seconds", "collapses", "loud_echoes", "ghosts"]
    met += ["stuck_seconds"]
    lines += ["| Hazards | " + " | ".join(met) + " |", "|---" * (len(met) + 1) + "|"]
    for group in groups:
        own = [r for r in rows if r["hazards"] == group]
        lines.append(f"| {group} | " + " | ".join(f"{statistics.mean(r[k] for r in own):.1f}" for k in met) + " |")
    lines += ["", "Bots show too easy, too hard or broken. They cannot show whether it is fun."]
    return "\n".join(lines) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seeds", type=int, default=12)
    parser.add_argument("--minutes", type=float, default=5)
    parser.add_argument("--jobs", type=int, default=os.cpu_count())
    parser.add_argument("--only", help="hazards to compare with none, with commas between")
    parser.add_argument("--out", default="build/bots")
    args = parser.parse_args()
    groups = args.only.split(",") if args.only else [*HAZARDS, "all"]
    if unknown := set(groups) - {*HAZARDS, "all"}:
        parser.error(f"unknown hazards: {', '.join(sorted(unknown))}")
    seeds = range(1, args.seeds + 1)
    jobs = [(g, s, n, args.minutes) for g in ["none", *groups] for s in STYLES for n in seeds]
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(play, jobs))
    out = ROOT / args.out
    out.mkdir(parents=True, exist_ok=True)
    (ROOT / "build" / ".gdignore").touch()
    with open(out / "results.csv", "w", newline="") as file:
        writer = csv.DictWriter(file, rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)
    text = report(rows, args.seeds, args.minutes)
    (out / "report.md").write_text(text)
    print(text)


if __name__ == "__main__":
    try:
        main()
    except RuntimeError as error:
        sys.exit(str(error))
