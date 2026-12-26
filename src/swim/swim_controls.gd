class_name SwimControls
extends RefCounted
## What the pilot wants this frame. A player, a test or a scripted run can fill it in.

var thrust := 0.0
## Only the leviathan has a mouth to open.
var mouth := false
## Heading the pilot wants, in radians. The hoarder turns toward it at its own pace.
var yaw := 0.0
var pitch := 0.0


## Points the wanted heading at a direction in the world.
func aim(direction: Vector3) -> void:
	var flat := Vector2(direction.x, direction.z).length()
	yaw = atan2(-direction.x, -direction.z)
	pitch = atan2(direction.y, flat)
