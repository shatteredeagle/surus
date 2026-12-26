class_name NoiseMaker
extends Node3D
## A plain stand-in for something alive or mechanical: it makes one kind of noise now and
## then, and wanders. Real people and machines come with SURUS-036.

var kind: NoiseEvent.Kind
var reach := 300.0
var loudness := 1.0
## Shortest and longest wait between noises.
var wait := Vector2(4.0, 7.0)
var speed := 0.0
## Heights it wanders between.
var heights := Vector2(-220.0, -40.0)

var _bus: NoiseBus
var _field: EchoField
var _rng: RandomNumberGenerator
var _until := 0.0
var _target := Vector3.ZERO


static func creature(material: Material) -> NoiseMaker:
	var maker := NoiseMaker.new()
	maker.kind = NoiseEvent.Kind.CALL
	maker.speed = 7.0
	maker.name = "Creature"
	var bulk := SphereMesh.new()
	bulk.radius = 7.0
	bulk.height = 14.0
	maker._add_body(bulk, material, Palette.CREATURE, Vector3(0.7, 0.55, 2.2))
	return maker


static func machine(material: Material) -> NoiseMaker:
	var maker := NoiseMaker.new()
	maker.kind = NoiseEvent.Kind.MACHINE
	maker.wait = Vector2(1.3, 1.3)
	maker.reach = 360.0
	maker.speed = 2.0
	maker.heights = Vector2(-6.0, -6.0)
	maker.name = "Machine"
	var hull := BoxMesh.new()
	hull.size = Vector3(26, 12, 16)
	maker._add_body(hull, material, Palette.MACHINE, Vector3.ONE)
	return maker


static func hoarder(material: Material, tuning: LeviathanTuning) -> NoiseMaker:
	var maker := NoiseMaker.new()
	maker.kind = NoiseEvent.Kind.PING
	maker.reach = tuning.hoarder_ping_reach
	maker.wait = Vector2(tuning.hoarder_wait_shortest, tuning.hoarder_wait_longest)
	maker.speed = 5.0
	maker.name = "DistantHoarder"
	var bulk := SphereMesh.new()
	bulk.radius = 2.0
	bulk.height = 4.0
	maker._add_body(bulk, material, Palette.SELF, Vector3(1.0, 0.7, 1.7))
	return maker


func setup(bus: NoiseBus, field: EchoField, rng: RandomNumberGenerator) -> void:
	_bus = bus
	_field = field
	_rng = rng
	position = _random_place()
	_target = _random_place()
	_until = rng.randf() * wait.y
	field.register(get_instance_id(), get_child(0) as EchoBody)


func _exit_tree() -> void:
	_field.unregister(get_instance_id())


func _physics_process(delta: float) -> void:
	if position.distance_to(_target) < 10.0:
		_target = _random_place()
	var way := position.direction_to(_target)
	position += way * speed * delta
	if not way.cross(Vector3.UP).is_zero_approx():
		basis = Basis.looking_at(way, Vector3.UP)
	_until -= delta
	if _until > 0.0:
		return
	_until = _rng.randf_range(wait.x, wait.y)
	_bus.make(kind, global_position, reach, loudness, get_instance_id())


func _add_body(mesh: Mesh, material: Material, color: Color, size: Vector3) -> void:
	var body := EchoBody.create(mesh, material, color)
	body.scale = size
	body.set_boost(0.0)
	body.set_ambient_share(0.0)
	body.set_noise_fade(2.5)
	add_child(body)


func _random_place() -> Vector3:
	var half := LeviathanWorld.HALF_WIDTH - 120.0
	return Vector3(
		_rng.randf_range(-half, half),
		_rng.randf_range(heights.x, heights.y),
		_rng.randf_range(-half, half)
	)
