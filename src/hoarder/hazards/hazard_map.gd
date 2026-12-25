class_name HazardMap
extends RefCounted
## Where the fixed hazards are. The lanes and tunnels were chosen where the gray-box has no
## rock, and a test checks that it stays so.

const CURRENT_RADIUS := 4.0
const CLAY: Array[Vector4] = [
	Vector4(-28, -20, 4, 10), Vector4(30, -26, 14, 10), Vector4(4, -18, -50, 9)
]
const SHELVES: Array[Vector3] = [
	Vector3(20, -18, 6), Vector3(-20, -22, -20), Vector3(2, -26, 50), Vector3(20, -20, -22)
]
const TUNNELS: Array[Vector3] = [Vector3(-32, -14, 28), Vector3(46, -14, 6)]


static func walls() -> Array[SoundWall]:
	var bottom := -HoarderWorld.DEPTH
	return [
		SoundWall.new(Vector2(-26, -66), Vector2(-26, -26), bottom, -1.0),
		SoundWall.new(Vector2(26, -66), Vector2(26, -26), bottom, -1.0),
		SoundWall.new(Vector2(-14, 36), Vector2(-14, 66), bottom, -1.0),
		SoundWall.new(Vector2(20, 30), Vector2(20, 66), bottom, -1.0),
	]


static func currents() -> Array[SandCurrent]:
	return [
		SandCurrent.new(Vector3(-50, -11, -30), Vector3(-50, -11, 30), CURRENT_RADIUS),
		SandCurrent.new(Vector3(32, -9, -36), Vector3(-32, -9, -36), CURRENT_RADIUS),
		SandCurrent.new(Vector3(-32, -12, 48), Vector3(32, -12, 48), CURRENT_RADIUS),
	]
