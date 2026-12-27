class_name LeviathanEars
extends Listener
## The leviathan hears far, in a world where one unit is ten metres.

var tuning: LeviathanTuning
## How speed drowns out the world.
var rush := SpeedHearing.new()


func _init(p_tuning: LeviathanTuning) -> void:
	tuning = p_tuning


func hearing() -> float:
	return tuning.hearing * speed_share_left()


## Share of its hearing that its speed leaves.
func speed_share_left() -> float:
	return rush.share(tuning.speed_cost, tuning.speed_curve)


func echo_fade() -> float:
	return tuning.echo_fade


func ping_speed() -> float:
	return tuning.ping_speed


func ambient() -> float:
	return tuning.ambient_brightness


func far_pings() -> float:
	return tuning.ping_heard_farther * hearing()


func unit() -> float:
	return 10.0
