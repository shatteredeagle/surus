class_name Dash
extends RefCounted
## A short burst of speed, then a wait before the next one.

var _left := 0.0
var _wait := 0.0


## Starts a dash and returns true, or returns false while the last one is not over.
func start(seconds: float, wait_seconds: float) -> bool:
	if _left > 0.0 or _wait > 0.0:
		return false
	_left = seconds
	_wait = seconds + wait_seconds
	return true


func tick(delta: float) -> void:
	_left = maxf(_left - delta, 0.0)
	_wait = maxf(_wait - delta, 0.0)


func is_active() -> bool:
	return _left > 0.0
