class_name LooseTunnel
extends Node3D
## A rock passage whose roof comes down after a loud noise close by, and later opens again.

enum State { OPEN, WARNING, CLOSED }

const LENGTH := 18.0
const INNER := 8.0
const THICK := 2.0
## Length of the part that fills with rock.
const PLUG := 6.0
## Slabs leaning round each mouth: place across it, turn in degrees, and size. The sides and
## roof lean in and the roof sags, so it reads as a cave about to fall and not as a box.
const MOUTH: Array[Array] = [
	[Vector2(-5.4, -1.5), 14.0, Vector3(3.0, 10.0, 3.0)],
	[Vector2(5.4, -1.2), -17.0, Vector3(2.8, 10.6, 3.2)],
	[Vector2(-2.8, 5.6), -24.0, Vector3(7.0, 2.8, 3.4)],
	[Vector2(3.0, 5.5), 21.0, Vector3(7.2, 2.6, 3.0)],
]
## Teeth hanging from the roof: across, down the tunnel, and length.
const TEETH: Array[Vector3] = [
	Vector3(-2.4, -6.5, 1.9),
	Vector3(1.4, -3.4, 2.4),
	Vector3(-0.8, 0.2, 1.7),
	Vector3(2.5, 3.2, 2.2),
	Vector3(-1.9, 6.4, 2.5),
]
## How brightly a creak shows the tunnel, next to a ping.
const CREAK_LIGHT := 0.45

var state := State.OPEN

var _tuning: HazardTuning
var _bus: NoiseBus
var _field: EchoField
var _creatures: Array[CharacterBody3D] = []
var _left := 0.0
var _plug := StaticBody3D.new()
var _plug_shape := CollisionShape3D.new()
var _solids: Array[CollisionShape3D] = []
var _looks: Array[EchoBody] = []
var _until_creak := 0.0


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
	_build_mouth(LENGTH / 2.0, material)
	_build_mouth(-LENGTH / 2.0, material)
	_build_teeth(material)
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
		_creak(delta)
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


## An open tunnel groans while the hoarder is near, and shows itself faintly as it does. The
## hoarder is always the first creature. Hunters only listen for the hoarder.
func _creak(delta: float) -> void:
	_until_creak -= delta
	if not visible or _until_creak > 0.0:
		return
	var reach := _tuning.tunnel_creak_reach
	if _creatures[0].global_position.distance_to(global_position) > reach:
		return
	_until_creak = _tuning.tunnel_creak_every
	for look: EchoBody in _looks:
		look.sounded(_field.now, CREAK_LIGHT)
	_bus.make(NoiseEvent.Kind.CREAK, global_position, reach, 0.5, get_instance_id())


func _rumble() -> void:
	_bus.make(NoiseEvent.Kind.RUMBLE, global_position, 45.0, 1.0, get_instance_id())


## The leaning slabs are solid, and all lie outside the opening.
func _build_mouth(along: float, material: Material) -> void:
	for slab: Array in MOUTH:
		var across: Vector2 = slab[0]
		var lean: float = slab[1]
		var place := Vector3(across.x, across.y, along)
		_add_slab(place, slab[2] as Vector3, material, deg_to_rad(lean))


## Only to look at, so nothing can snag on them.
func _build_teeth(material: Material) -> void:
	for tooth: Vector3 in TEETH:
		var mesh := CylinderMesh.new()
		mesh.top_radius = 0.75
		mesh.bottom_radius = 0.05
		mesh.height = tooth.z
		mesh.radial_segments = 5
		var look := EchoBody.create(mesh, material, Palette.LOOSE_ROCK)
		look.position = Vector3(tooth.x, (INNER - tooth.z) / 2.0, tooth.y)
		add_child(look)
		_looks.append(look)


func _add_slab(place: Vector3, size: Vector3, material: Material, lean: float = 0.0) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = Layers.ROCK
	body.collision_mask = 0
	body.position = place
	body.rotation.z = lean
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	_solids.append(shape)
	var mesh := BoxMesh.new()
	mesh.size = size
	var look := EchoBody.create(mesh, material, Palette.LOOSE_ROCK)
	body.add_child(look)
	_looks.append(look)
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
