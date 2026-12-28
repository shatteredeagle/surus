class_name FollowCamera
extends Node3D
## Follows from behind, leans a little into turns, and always settles back to a level horizon.
## The spring arm is Godot's standard way to keep a camera out of walls.

## Moves everything farther back for a larger body.
var zoom := 1.0

var _swimmer: Swimmer
var _tuning: SwimTuning
var _arm := SpringArm3D.new()
var _camera := Camera3D.new()
var _roll := 0.0


func setup(swimmer: Swimmer, tuning: SwimTuning) -> void:
	_swimmer = swimmer
	_tuning = tuning
	var probe := SphereShape3D.new()
	probe.radius = tuning.camera_probe
	_arm.shape = probe
	_arm.collision_mask = Layers.ROCK
	_arm.margin = 0.1
	add_child(_arm)
	_camera.far = tuning.camera_far
	_camera.fov = 70.0
	# Not a child of the arm: the arm says how far back there is room, and the camera then
	# also stays below the surface.
	_camera.top_level = true
	add_child(_camera)
	_camera.make_current()
	global_position = swimmer.global_position


## Jumps to the creature at once, for when it was moved and did not swim.
func snap() -> void:
	global_position = _swimmer.global_position
	_arm.quaternion = Basis.looking_at(_way(), Vector3.UP).get_rotation_quaternion()
	_roll = 0.0


func _physics_process(delta: float) -> void:
	var follow := 1.0 - exp(-_tuning.camera_follow * delta)
	global_position = global_position.lerp(_swimmer.global_position, minf(follow * 2.5, 1.0))
	var wanted := Basis.looking_at(_way(), Vector3.UP).get_rotation_quaternion()
	_arm.quaternion = _arm.quaternion.slerp(wanted, follow)
	_arm.spring_length = _tuning.camera_distance * zoom

	var back := _arm.global_basis.z
	var place := _arm.global_position + back * _arm.get_hit_length()
	var room := _arm.get_hit_length() / maxf(_tuning.camera_distance * zoom, 0.01)
	var height := _tuning.camera_height * zoom * lerpf(room, 1.0, _tuning.camera_height_kept)
	place.y = minf(place.y + _room_above(place, height), -_tuning.camera_below_surface)
	_camera.global_position = place
	var ahead := _swimmer.global_position - back * _tuning.camera_look_ahead * zoom
	if not (ahead - place).cross(Vector3.UP).is_zero_approx():
		_camera.look_at(ahead, Vector3.UP)
	# Lean follows the turn, so it is zero again as soon as the turn ends.
	_roll = lerpf(_roll, _swimmer.turning * deg_to_rad(_tuning.bank_degrees), follow)
	_camera.rotate_object_local(Vector3.BACK, _roll)


func camera() -> Camera3D:
	return _camera


## How far up the camera can go before it meets rock.
func _room_above(place: Vector3, height: float) -> float:
	var top := place + Vector3.UP * (height + _tuning.camera_probe)
	var query := PhysicsRayQueryParameters3D.create(place, top, Layers.ROCK)
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return height
	return maxf((hit[&"position"] as Vector3).y - place.y - _tuning.camera_probe, 0.0)


## Where to look: the way the creature points, turned toward where the player aims.
func _way() -> Vector3:
	if _tuning.camera_lead <= 0.0:
		return _swimmer.heading
	var controls := _swimmer.controls
	var aim := BurrowMotion.heading_from(controls.yaw, controls.pitch)
	return _swimmer.heading.lerp(aim, _tuning.camera_lead).normalized()
