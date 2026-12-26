class_name Hoarder
extends CharacterBody3D
## The second-phase creature: quick, tight turns, with enough weight to drift.

const RADIUS := 0.7
## How sharply a dash builds speed.
const DASH_RESPONSE := 18.0
## How quickly a current takes hold.
const FLOW_GRIP := 4.0
## The hoarder can press against the surface but never leaves the sand.
const HIGHEST := -0.6

var controls := HoarderControls.new()
var heading := Vector3.FORWARD
## Signed turn speed as a share of the fastest turn, for the camera to lean into.
var turning := 0.0
## Speed and direction of the current it is in, or zero.
var flow := Vector3.ZERO
## Share of its own push that works in a current.
var flow_steering := 0.25
## How near a hunter must come to feel it, as a share of normal.
var cover := 1.0
## How fast the sand it is in lets it move, as a share of normal.
var pace := 1.0

var _stats: HoarderStats
var _yaw := 0.0
var _pitch := 0.0
var _model: Node3D
var _dash := Dash.new()


func setup(stats: HoarderStats, material: Material) -> void:
	_stats = stats
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	collision_layer = Layers.HOARDER
	collision_mask = Layers.ROCK
	var shape := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = RADIUS
	shape.shape = sphere
	add_child(shape)
	_build_model(material)


func _physics_process(delta: float) -> void:
	var tuning := _stats.tuning
	var limit := deg_to_rad(tuning.pitch_limit)
	controls.pitch = clampf(controls.pitch, -limit, limit)
	var max_step := deg_to_rad(tuning.turn_rate) * delta
	var new_yaw := BurrowMotion.turn_toward(_yaw, controls.yaw, max_step)
	turning = lerpf(turning, (new_yaw - _yaw) / max_step, 1.0 - exp(-6.0 * delta))
	_yaw = new_yaw
	_pitch = BurrowMotion.turn_toward(_pitch, controls.pitch, max_step)
	heading = BurrowMotion.heading_from(_yaw, _pitch)
	_dash.tick(delta)
	var before := velocity
	var full := _stats.burrow_speed() * pace
	var dashing := _dash.is_active()
	# Speed left over from a dash is lost quickly, or letting go would glide a long way.
	var coast := tuning.response if speed() > full else tuning.coast
	velocity = BurrowMotion.step_velocity(
		velocity,
		heading,
		1.0 if dashing else controls.thrust,
		full * tuning.dash_speed if dashing else full,
		DASH_RESPONSE if dashing else tuning.response,
		coast,
		tuning.grip,
		delta
	)
	if flow != Vector3.ZERO:
		var wanted := flow + heading * controls.thrust * full * flow_steering
		velocity = before.lerp(wanted, 1.0 - exp(-FLOW_GRIP * delta))
	move_and_slide()
	if position.y > HIGHEST:
		position.y = HIGHEST
		velocity.y = minf(velocity.y, 0.0)
	_model.basis = Basis.from_euler(
		Vector3(_pitch, _yaw, turning * deg_to_rad(_stats.tuning.bank_degrees) * 2.0)
	)


## Puts it still at a place, looking ahead, as at the start of the game.
func restart(place: Vector3) -> void:
	global_position = place
	velocity = Vector3.ZERO
	flow = Vector3.ZERO
	controls = HoarderControls.new()
	heading = Vector3.FORWARD
	_yaw = 0.0
	_pitch = 0.0


func push(impulse: Vector3) -> void:
	velocity += impulse


## Bursts forward, or returns false if it is too soon after the last time.
func dash() -> bool:
	return _dash.start(_stats.tuning.dash_seconds, _stats.tuning.dash_wait)


func speed() -> float:
	return velocity.length()


func depth() -> float:
	return -global_position.y


func _build_model(material: Material) -> void:
	_model = Node3D.new()
	_model.scale = Vector3.ONE * 0.8
	add_child(_model)
	var bulk := SphereMesh.new()
	bulk.radius = 0.5
	bulk.height = 1.0
	var parts: Array[Array] = [
		[Vector3(0, 0, 0), Vector3(1.1, 0.7, 1.7)],
		[Vector3(0, 0, 1.0), Vector3(0.75, 0.5, 1.1)],
		[Vector3(0, 0, 1.7), Vector3(0.4, 0.3, 0.9)],
		[Vector3(0.65, 0, 0.3), Vector3(0.8, 0.12, 0.5)],
		[Vector3(-0.65, 0, 0.3), Vector3(0.8, 0.12, 0.5)],
	]
	for part: Array in parts:
		var body := EchoBody.create(bulk, material, Palette.SELF)
		body.position = part[0]
		body.scale = part[1]
		body.set_glow(0.16)
		body.set_longest_fade(0.3)
		_model.add_child(body)
