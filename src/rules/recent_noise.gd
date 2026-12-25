class_name RecentNoise
extends RefCounted
## How much noise something has heard lately, from 0 to 1. Each noise fills part of what is
## left, and the level drains smoothly, so steady noise settles at a level that matches how
## loud it is. There are no bands or steps.

const SILENT := 0.01

var level := 0.0


func add(loudness: float) -> void:
	level += (1.0 - level) * clampf(loudness, 0.0, 1.0)


## [param fade_seconds] is how long a full level takes to drain almost completely.
func tick(delta: float, fade_seconds: float) -> void:
	level *= exp(-3.0 * delta / maxf(fade_seconds, 0.01))
	if level < SILENT:
		level = 0.0
