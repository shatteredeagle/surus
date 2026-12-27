class_name SpeedHearing
extends RefCounted
## Rushing sand drowns out distant sounds, so a fast leviathan hears less far. The speed is
## smoothed, so hearing never jumps.

var _rush := 0.0


## Share of normal hearing left at a share of top speed. [param cost] is what top speed takes
## away, and zero turns the effect off. A [param curve] above 1 spares slow swimming.
static func share_at(speed_share: float, cost: float, curve: float) -> float:
	return 1.0 - clampf(cost, 0.0, 1.0) * pow(clampf(speed_share, 0.0, 1.0), curve)


## Follows the speed. [param response] is how fast, and the frame rate does not matter.
func tick(delta: float, speed_share: float, response: float) -> void:
	_rush = speed_share + (_rush - speed_share) * exp(-response * delta)


func reset() -> void:
	_rush = 0.0


func share(cost: float, curve: float) -> float:
	return share_at(_rush, cost, curve)
