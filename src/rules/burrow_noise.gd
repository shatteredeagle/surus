class_name BurrowNoise
extends RefCounted
## How loud burrowing is. Pushing hard is loud, and drifting is silent.


## Returns 0 to 1. [param speed_share] is the speed as a share of full speed, and nothing is
## heard below [param quiet_share] or without thrust.
static func loudness(speed_share: float, thrust: float, quiet_share: float) -> float:
	if thrust <= 0.01 or speed_share <= quiet_share:
		return 0.0
	return clampf((speed_share - quiet_share) / maxf(1.0 - quiet_share, 0.01), 0.0, 1.0)
