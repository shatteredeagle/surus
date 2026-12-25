class_name LooseTunnel
extends Node3D
## A rock passage whose roof comes down after a loud noise close by, and later opens again.

enum State { OPEN, WARNING, CLOSED }

const LENGTH := 18.0
const INNER := 8.0
const THICK := 2.0
## Length of the part that fills with rock.
const PLUG := 6.0

var state := State.OPEN

var _tuning: HazardTuning
var _bus: NoiseBus
var _field: EchoField
var _creatures: Array[CharacterBody3D] = []
var _left := 0.0
var _plug := StaticBody3D.new()
var _plug_shape := CollisionShape3D.new()
var _solids: Array[CollisionShape3D] = []


func setup(
	tuning: HazardTuning,
	bus: NoiseBus,
	field: EchoField,
	creatures: Array[CharacterBody3D],
	material: Material
) -> void:
	_tuning = tuning
	_bus = bus
	_field = field
	_creatures = creatures
	var side := (INNER + THICK) / 2.0
	var wide := INNER + THICK * 2.0
	_add_slab(Vector3(side, 0, 0), Vector3(THICK, wide, LENGTH), material)
	_add_slab(Vector3(-side, 0, 0), Vector3(THICK, wide, LENGTH), material)
	_add_slab(Vector3(0, side, 0), Vector3(wide, THICK, LENGTH), material)
	_add_slab(Vector3(0, -side, 0), Vector3(wide, THICK, LENGTH), material)
	_build_plug(material)
	bus.noise_made.connect(_on_noise)


func is_closed() -> bool:
	return state == State.CLOSED


func set_active(active: bool) -> void:
	visible = active
	for solid: CollisionShape3D in _solids:
		solid.set_deferred(&"disabled", not active)
	if not active and state != State.OPEN:
		_open()


func _physics_process(delta: float) -> void:
	if state == State.OPEN:
		return
	_left -= delta
	if state == State.CLOSED:
		_push_out()
	if _left > 0.0:
		return
	if state == State.WARNING:
		_close()
	else:
		_open()


func _on_noise(noise: NoiseEvent) -> void:
	if state != State.OPEN or not visible or noise.maker_id == get_instance_id():
		return
	if _bus.loudness_at(noise, global_position) < _tuning.tunnel_loudness:
		return
	state = State.WARNING
	_left = _tuning.tunnel_warning
	_rumble()


func _close() -> void:
	state = State.CLOSED
	_left = _tuning.tunnel_closed
	_plug.show()
	_plug_shape.set_deferred(&"disabled", false)
	_plug.position.y = INNER
	create_tween().tween_property(_plug, ^"position:y", 0.0, 0.3).set_ease(Tween.EASE_IN)
	for part: Node in _plug.get_children():
		if part is EchoBody:
			(part as EchoBody).sounded(_field.now, 1.0)
	_push_out()
	_rumble()


func _open() -> void:
	state = State.OPEN
	_plug.hide()
	_plug_shape.set_deferred(&"disabled", true)


## Anyone under the falling rock is moved to the nearer end, so nobody is ever stuck in it.
func _push_out() -> void:
	for creature: CharacterBody3D in _creatures:
		var place := to_local(creature.global_position)
		var room := PLUG / 2.0 + 1.2
		if absf(place.x) < INNER / 2.0 and absf(place.y) < INNER / 2.0 and absf(place.z) < room:
			place.z = room if place.z >= 0.0 else -room
			creature.global_position = to_global(place)


func _rumble() -> void:
	_bus.make(NoiseEvent.Kind.RUMBLE, global_position, 45.0, 1.0, get_instance_id())


func _add_slab(place: Vector3, size: Vector3, material: Material) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = Layers.ROCK
	body.collision_mask = 0
	body.position = place
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	_solids.append(shape)
	var mesh := BoxMesh.new()
	mesh.size = size
	body.add_child(EchoBody.create(mesh, material, Palette.LOOSE_ROCK))
	add_child(body)


func _build_plug(material: Material) -> void:
	_plug.collision_layer = Layers.ROCK
	_plug.collision_mask = 0
	var box := BoxShape3D.new()
	box.size = Vector3(INNER, INNER, PLUG)
	_plug_shape.shape = box
	_plug_shape.disabled = true
	_plug.add_child(_plug_shape)
	var mesh := BoxMesh.new()
	mesh.size = Vector3(4.6, 4.6, 5.0)
	for index: int in 4:
		var rock := EchoBody.create(mesh, material, Palette.LOOSE_ROCK)
		rock.position = Vector3(2 if index % 2 == 0 else -2, 2 if index < 2 else -2, 0)
		rock.rotation = Vector3(0.12, 0.2, 0.15) * (index - 1.5)
		_plug.add_child(rock)
	_plug.hide()
	add_child(_plug)
