class_name BodyPath
extends RefCounted
## The way a head went, so that a long body can follow it. Every part of the body passes
## through the places the head passed, so nothing cuts a corner into rock. Following the
## recorded path of the head is the established way to move snakes and worms.

const STEP := 0.5

var _length: float
## Newest first. The very first is the head itself and moves with it.
var _points: Array[Vector3] = []


func _init(length: float) -> void:
	_length = length


## Starts again with the body straight behind the head.
func restart(head: Vector3, heading: Vector3) -> void:
	_points = [head, head, head - heading * (_length + STEP)]


func move_head(head: Vector3) -> void:
	_points[0] = head
	if head.distance_to(_points[1]) < STEP:
		return
	_points.push_front(head)
	_forget_old()


## The place [param back] units behind the head, measured along the path.
func at(back: float) -> Vector3:
	var left := back
	for index: int in _points.size() - 1:
		var gap := _points[index].distance_to(_points[index + 1])
		if gap >= left and gap > 0.0:
			return _points[index].lerp(_points[index + 1], left / gap)
		left -= gap
	return _points[-1]


func _forget_old() -> void:
	var total := 0.0
	for index: int in _points.size() - 1:
		total += _points[index].distance_to(_points[index + 1])
		if total > _length:
			_points.resize(index + 2)
			return
