class_name Growth
extends RefCounted
## All food makes the leviathan a little larger. Food beyond a full reserve adds a bonus, and
## that is the real way to get big.


## [param food] is everything eaten, and [param surplus] the part that no longer fitted.
static func next_size(size: float, food: float, surplus: float, tuning: LeviathanTuning) -> float:
	var gain := maxf(food, 0.0) * tuning.growth_rate + maxf(surplus, 0.0) * tuning.growth_bonus
	return maxf(size, minf(size + gain, tuning.largest_size))
