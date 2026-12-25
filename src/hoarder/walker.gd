class_name Walker
extends Node3D
## Someone crossing the surface. From below only the footsteps show.

const SPEED := 1.7
const STEP_SECONDS := 0.55
const STEP_REACH := 34.0
const STEP_LOUDNESS := 0.55

var _bus: NoiseBus
var _rng: RandomNumberGenerator
var _target := Vector3.ZERO
var _until_step := 0.0
var _left_foot := false


func setup(bus: NoiseBus, rng: RandomNumberGenerator) -> void:
	_bus = bus
	_rng = rng
	position = _random_place()
	_target = _random_place()
	_until_step = rng.randf() * STEP_SECONDS


func _physics_process(delta: float) -> void:
	if position.distance_to(_target) < 1.0:
		_target = _random_place()
	var direction := position.direction_to(_target)
	position += direction * SPEED * delta
	_until_step -= delta
	if _until_step <= 0.0:
		_until_step += STEP_SECONDS
		_left_foot = not _left_foot
		var side := direction.cross(Vector3.UP) * (0.3 if _left_foot else -0.3)
		_bus.make(
			NoiseEvent.Kind.FOOTSTEP,
			global_position + side,
			STEP_REACH,
			STEP_LOUDNESS,
			get_instance_id()
		)


func _random_place() -> Vector3:
	var half := HoarderWorld.HALF_WIDTH - 8.0
	return Vector3(_rng.randf_range(-half, half), 0, _rng.randf_range(-half, half))
