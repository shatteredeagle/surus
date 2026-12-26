class_name LeviathanEars
extends Listener
## The leviathan hears far, in a world where one unit is ten metres.

var tuning: LeviathanTuning


func _init(p_tuning: LeviathanTuning) -> void:
	tuning = p_tuning


func hearing() -> float:
	return tuning.hearing


func echo_fade() -> float:
	return tuning.echo_fade


func ping_speed() -> float:
	return tuning.ping_speed


func ambient() -> float:
	return tuning.ambient_brightness


func far_pings() -> float:
	return tuning.ping_heard_farther * tuning.hearing


func unit() -> float:
	return 10.0
