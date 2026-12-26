class_name Hunter
extends CharacterBody3D
## A desert animal that hunts by sound. [HunterBrain] decides where it goes.

signal caught_hoarder(hunter: Hunter)

const RADIUS := 1.0
const BRIGHTNESS := 1.5
## Seconds to go fully dark or fully bright.
const SETTLE_SECONDS := 1.5
const CLOSE_GLOW := 0.5
const HALO_RADIUS := 6.0

var brain: HunterBrain

var _tuning: HunterTuning
var _stats: HoarderStats
var _halo := Halo.create(HALO_RADIUS, Palette.DANGER)
var _bus: NoiseBus
var _hoarder: Hoarder
var _rng: RandomNumberGenerator
var _model: EchoBody
var _until_dig := 0.0
var _stuck := 0.0
## How brightly echoes show it: 1 while it moves, less at rest.
var _shown := 1.0


func setup(
	tuning: HunterTuning,
	stats: HoarderStats,
	bus: NoiseBus,
	hoarder: Hoarder,
	field: EchoField,
	material: Material,
	rng: RandomNumberGenerator
) -> void:
	_tuning = tuning
	_stats = stats
	_bus = bus
	_hoarder = hoarder
	_rng = rng
	brain = HunterBrain.new(tuning, HoarderWorld.bounds(), rng)
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING
	collision_layer = Layers.HUNTER
	collision_mask = Layers.ROCK
	var shape := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = RADIUS
	shape.shape = sphere
	add_child(shape)
	var spike := CylinderMesh.new()
	spike.top_radius = 0.15
	spike.bottom_radius = 1.1
	spike.height = 3.4
	_model = EchoBody.create(spike, material, Palette.DANGER)
	_model.rotation.x = -PI / 2.0
	_model.set_boost(BRIGHTNESS)
	_model.set_longest_fade(1.6)
	add_child(_model)
	add_child(_halo)
	field.register(get_instance_id(), _model)
	bus.noise_made.connect(_on_noise)


func _physics_process(delta: float) -> void:
	var gap := global_position.distance_to(_hoarder.global_position)
	var resting := brain.is_resting()
	var feels := _tuning.rest_touch_range if resting else _tuning.touch_range
	var touching := gap < feels * _hoarder.cover
	# The live position is passed on only while touching. Everything else is hearsay.
	var felt := _hoarder.global_position if touching else Vector3.ZERO
	brain.tick(delta, global_position, touching, felt)
	_move(delta)
	_dig(delta)
	_show(delta, gap)
	if gap < _tuning.catch_range and brain.state == HunterBrain.State.LUNGE:
		brain.back_off(_hoarder.global_position)
		caught_hoarder.emit(self)


## Starts over at a place, with nothing heard yet.
func restart(place: Vector3) -> void:
	global_position = place
	velocity = Vector3.ZERO
	_stuck = 0.0
	brain = HunterBrain.new(_tuning, HoarderWorld.bounds(), _rng)


func _move(delta: float) -> void:
	var direction := global_position.direction_to(brain.target)
	if get_slide_collision_count() > 0:
		# Follow the rock face instead of pushing into it.
		var along := direction.slide(get_slide_collision(0).get_normal())
		if along.length() > 0.05:
			direction = (along.normalized() + get_slide_collision(0).get_normal() * 0.2)
			direction = direction.normalized()
	velocity = velocity.lerp(direction * brain.speed(), 1.0 - exp(-3.5 * delta))
	var before := global_position
	move_and_slide()
	var expected := brain.speed() * delta
	_stuck = _stuck + delta if before.distance_to(global_position) < expected * 0.25 else 0.0
	if _stuck > 1.2:
		_stuck = 0.0
		brain.blocked(global_position)
	if velocity.length() > 0.5 and not velocity.cross(Vector3.UP).is_zero_approx():
		look_at(global_position + velocity, Vector3.UP)


## A resting hunter is dark, faint under a ping, and visible to a hoarder right beside it.
func _show(delta: float, gap: float) -> void:
	var resting := brain.is_resting()
	var wanted := _tuning.rest_faintness if resting else 1.0
	_shown = move_toward(_shown, wanted, delta / SETTLE_SECONDS)
	_model.set_boost(BRIGHTNESS * _shown)
	_model.set_ambient_share(0.0 if resting else _shown)
	var closeness := clampf(1.0 - gap / maxf(_tuning.rest_show_range, 0.1), 0.0, 1.0)
	_model.set_glow(CLOSE_GLOW * sqrt(closeness) if resting else 0.0)
	# Going dark hides this glow too.
	_halo.shine(_stats.glow_at(gap) * _shown if _stats.tuning.glow_hunters else 0.0)


func _dig(delta: float) -> void:
	if brain.is_resting():
		_until_dig = 0.0
		return
	_until_dig -= delta
	if _until_dig > 0.0:
		return
	# Hurrying makes it dig faster, so danger can be heard coming.
	_until_dig = _tuning.dig_interval * _tuning.wander_speed / maxf(brain.speed(), 0.1) + 0.15
	_bus.make(
		NoiseEvent.Kind.DIG,
		global_position,
		_tuning.dig_reach,
		brain.dig_loudness(),
		get_instance_id()
	)


func _on_noise(noise: NoiseEvent) -> void:
	if noise.maker_id != _hoarder.get_instance_id():
		return
	brain.stir()
	var loudness := _bus.loudness_at(noise, global_position, 1.4)
	if loudness > 0.0:
		brain.hear(noise.position, loudness)
