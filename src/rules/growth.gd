class_name Growth
extends RefCounted
## Food becomes size only once the reserve is full, so a leviathan that stops eating in time
## stays small.


static func next_size(size: float, surplus: float, rate: float, largest: float) -> float:
	return maxf(size, minf(size + maxf(surplus, 0.0) * rate, largest))
