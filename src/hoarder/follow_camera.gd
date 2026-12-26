class_name FollowCamera
extends Node3D
## Follows from behind, leans a little into turns, and always settles back to a level horizon.
## The spring arm is Godot's standard way to keep a camera out of walls.

const LOWEST_GAP := 0.5

var _hoarder: Hoarder
var _tuning: HoarderTuning
var _arm := SpringArm3D.new()
var _camera := Camera3D.new()
var _roll := 0.0


func setup(hoarder: Hoarder, tuning: HoarderTuning) -> void:
	_hoarder = hoarder
	_tuning = tuning
	var probe := SphereShape3D.new()
	probe.radius = 0.35
	_arm.shape = probe
	_arm.collision_mask = Layers.ROCK
	_arm.margin = 0.1
	add_child(_arm)
	_camera.far = 260.0
	_camera.fov = 70.0
	# Not a child of the arm: the arm says how far back there is room, and the camera then
	# also stays below the surface.
	_camera.top_level = true
	add_child(_camera)
	_camera.make_current()
	global_position = hoarder.global_position


## Jumps to the hoarder at once, for when it was moved and did not swim.
func snap() -> void:
	global_position = _hoarder.global_position
	_arm.quaternion = Basis.looking_at(_hoarder.heading, Vector3.UP).get_rotation_quaternion()
	_roll = 0.0


func _physics_process(delta: float) -> void:
	var follow := 1.0 - exp(-_tuning.camera_follow * delta)
	global_position = global_position.lerp(_hoarder.global_position, minf(follow * 2.5, 1.0))
	var wanted := Basis.looking_at(_hoarder.heading, Vector3.UP).get_rotation_quaternion()
	_arm.quaternion = _arm.quaternion.slerp(wanted, follow)
	_arm.spring_length = _tuning.camera_distance

	var back := _arm.global_basis.z
	var place := _arm.global_position + back * _arm.get_hit_length()
	var room := _arm.get_hit_length() / maxf(_tuning.camera_distance, 0.01)
	place.y = minf(place.y + _tuning.camera_height * room, -LOWEST_GAP)
	_camera.global_position = place
	var ahead := _hoarder.global_position - back * 6.0
	if not (ahead - place).cross(Vector3.UP).is_zero_approx():
		_camera.look_at(ahead, Vector3.UP)
	# Lean follows the turn, so it is zero again as soon as the turn ends.
	_roll = lerpf(_roll, _hoarder.turning * deg_to_rad(_tuning.bank_degrees), follow)
	_camera.rotate_object_local(Vector3.BACK, _roll)


func camera() -> Camera3D:
	return _camera
