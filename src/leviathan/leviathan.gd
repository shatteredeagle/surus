class_name Leviathan
extends Swimmer
## The huge creature: slow to start, slow to stop and slow to turn. Its body follows the path
## of its head.

const RADIUS := 3.2
const PARTS := 26
## The mouth opens in a third of a second.
const GAPE_SPEED := 3.0
## How fast the body catches up with its new size.
const SWELL := 1.2

var path: BodyPath
## Size of the body, as a multiple of the size it starts with. It follows [method grow_to].
var size := 1.0

var _tuning: LeviathanTuning
var _yaw := 0.0
var _pitch := 0.0
## Turn speed now, in radians per second: yaw and pitch.
var _spin := Vector2.ZERO
var _parts: Array[EchoBody] = []
var _lips: EchoBody
var _shape := SphereShape3D.new()
var _wanted_size := 1.0
## How far the mouth is open, from 0 to 1.
var _gape := 0.0


func setup(tuning: LeviathanTuning, material: Material) -> void:
	_tuning = tuning
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	collision_layer = Layers.LEVIATHAN
	collision_mask = Layers.ROCK
	var shape := CollisionShape3D.new()
	_shape.radius = RADIUS
	shape.shape = _shape
	add_child(shape)
	path = BodyPath.new(tuning.body_length * tuning.largest_size)
	path.restart(global_position, heading)
	_build_body(material)
	_place_parts()


func _physics_process(delta: float) -> void:
	_steer(delta)
	size = lerpf(size, _wanted_size, 1.0 - exp(-SWELL * delta))
	_shape.radius = radius()
	var open := controls.mouth or _tuning.mouth_always_open
	_gape = move_toward(_gape, 1.0 if open else 0.0, delta * GAPE_SPEED)
	velocity = BurrowMotion.step_velocity(
		velocity,
		heading,
		controls.thrust,
		_tuning.top_speed * lerpf(1.0, _tuning.mouth_drag, _gape),
		_tuning.response,
		_tuning.coast,
		_tuning.grip,
		delta
	)
	move_and_slide()
	# It cannot leave the sand yet. Breaking through the dunes is SURUS-035.
	if position.y > -radius():
		position.y = -radius()
		velocity.y = minf(velocity.y, 0.0)
	path.move_head(global_position)
	_place_parts()


## Puts it still at a place, small again and stretched out straight behind its head.
func restart(place: Vector3, way: Vector3) -> void:
	size = 1.0
	_wanted_size = 1.0
	_shape.radius = RADIUS
	global_position = place
	velocity = Vector3.ZERO
	controls.aim(way)
	_yaw = controls.yaw
	_pitch = controls.pitch
	_spin = Vector2.ZERO
	heading = way.normalized()
	path.restart(place, heading)
	_place_parts()


## The body swells to this size over the next seconds.
func grow_to(new_size: float) -> void:
	_wanted_size = new_size


func radius() -> float:
	return RADIUS * size


## How far from the middle of the mouth it eats.
func mouth_reach() -> float:
	return _tuning.mouth_reach * size


func is_mouth_open() -> bool:
	return _gape > 0.5


## Middle of the open mouth, a little ahead of the head.
func mouth() -> Vector3:
	return global_position + heading * radius()


func speed_share() -> float:
	return clampf(speed() / maxf(_tuning.top_speed, 0.01), 0.0, 1.0)


## Its own noise lights it, so the faster it swims the brighter it is.
func show_effort() -> void:
	for body: EchoBody in _parts:
		body.set_glow(0.06 + 0.08 * speed_share())
	_lips.set_glow(0.1 + 0.15 * _gape)


func parts() -> Array[EchoBody]:
	return _parts


func _steer(delta: float) -> void:
	var limit := deg_to_rad(_tuning.pitch_limit)
	var lead := deg_to_rad(_tuning.aim_lead)
	controls.pitch = clampf(controls.pitch, -limit, limit)
	controls.yaw = HeavyTurn.hold_near(_yaw, controls.yaw, lead)
	var fastest := deg_to_rad(_tuning.turn_rate) * _tuning.turn_share(speed())
	var gap := Vector2(angle_difference(_yaw, controls.yaw), controls.pitch - _pitch)
	_spin.x = HeavyTurn.step(_spin.x, gap.x, fastest, _tuning.turn_response, delta)
	_spin.y = HeavyTurn.step(_spin.y, gap.y, fastest, _tuning.turn_response, delta)
	_yaw += _spin.x * delta
	_pitch += _spin.y * delta
	turning = _spin.x / deg_to_rad(_tuning.turn_rate)
	heading = BurrowMotion.heading_from(_yaw, _pitch)


## Gray-box body: overlapping rings that are widest near the head and taper to the tail.
func _build_body(material: Material) -> void:
	var ring := SphereMesh.new()
	ring.radius = 1.0
	ring.height = 2.0
	ring.radial_segments = 24
	ring.rings = 12
	for index: int in PARTS:
		var body := EchoBody.create(ring, material, Palette.SELF)
		body.top_level = true
		body.set_glow(0.1)
		body.set_ambient_share(0.0)
		add_child(body)
		_parts.append(body)
	var lips := TorusMesh.new()
	lips.inner_radius = 0.82
	lips.outer_radius = 1.0
	lips.rings = 32
	lips.ring_segments = 8
	_lips = EchoBody.create(lips, material, Palette.SELF)
	_lips.top_level = true
	_lips.set_ambient_share(0.0)
	add_child(_lips)


func _place_parts() -> void:
	var spacing := _tuning.body_length * size / PARTS
	for index: int in PARTS:
		var back := index * spacing
		var place := path.at(back)
		var ahead := path.at(back - spacing) if index > 0 else place + heading * spacing
		var along := index / float(PARTS - 1)
		var width := radius() * lerpf(1.0, 0.2, pow(along, 1.8)) * (0.85 if index == 0 else 1.0)
		var way := ahead - place
		if way.is_zero_approx() or way.cross(Vector3.UP).is_zero_approx():
			way = heading
		var basis_now := Basis.looking_at(way, Vector3.UP)
		var shape := Vector3(width, width, maxf(spacing * 0.8, width * 0.55))
		_parts[index].global_transform = Transform3D(basis_now.scaled_local(shape), place)
	# The lips spread as far as the mouth reaches, so the player sees what it will take.
	var face := _parts[0].global_basis.orthonormalized() * Basis(Vector3.RIGHT, PI / 2.0)
	var spread := lerpf(radius() * 0.8, mouth_reach(), _gape)
	_lips.global_transform = Transform3D(
		face.scaled_local(Vector3(spread, radius(), spread)), mouth()
	)
