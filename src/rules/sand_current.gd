class_name SandCurrent
extends RefCounted
## A stream of moving sand from one place to another.

var from: Vector3
var to: Vector3
var radius: float


func _init(p_from: Vector3, p_to: Vector3, p_radius: float) -> void:
	from = p_from
	to = p_to
	radius = p_radius


func has(place: Vector3) -> bool:
	var share := (place - from).dot(to - from) / from.distance_squared_to(to)
	if share < 0.0 or share > 1.0:
		return false
	return place.distance_to(from.lerp(to, share)) < radius


## 0 in the middle of the current and 1 at its edge.
func edge_share(place: Vector3) -> float:
	var side := (place - from).slide(direction())
	return clampf(side.length() / radius, 0.0, 1.0)


func direction() -> Vector3:
	return from.direction_to(to)
