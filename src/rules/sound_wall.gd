class_name SoundWall
extends RefCounted
## An upright curtain of dense sand that sound hardly passes. Its footprint is a line.

var from: Vector2
var to: Vector2
var bottom: float
var top: float


func _init(p_from: Vector2, p_to: Vector2, p_bottom: float, p_top: float) -> void:
	from = p_from
	to = p_to
	bottom = p_bottom
	top = p_top


## True if a straight line between two places goes through the wall.
func is_between(one: Vector3, other: Vector3) -> bool:
	var start := Vector2(one.x, one.z)
	var way := Vector2(other.x, other.z) - start
	var along := to - from
	var turn := way.cross(along)
	if absf(turn) < 0.0001:
		return false
	var share := (from - start).cross(along) / turn
	var place := (from - start).cross(way) / turn
	if share <= 0.0 or share >= 1.0 or place < 0.0 or place > 1.0:
		return false
	var height := lerpf(one.y, other.y, share)
	return height >= bottom and height <= top


func ends() -> Vector4:
	return Vector4(from.x, from.y, to.x, to.y)
