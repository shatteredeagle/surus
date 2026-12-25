class_name HazardField
extends Node3D
## Every hazard in the sand. Each kind has a switch, read all the time, so the tuning panel
## can turn it on and off during play. The noise bus asks this node how sound is changed on
## its way, so hazards never talk to a hunter directly.

signal sand_changed(sand: Sand)
signal ghost_touched

enum Sand { PLAIN, RINGING, CLAY, CURRENT }

const LAYOUT_SEED := 77
const SHELF_SIZE := Vector3(10, 2, 7)
const SHELF_DELAY := 0.35

var sand := Sand.PLAIN
var stream := CurrentGrains.new()

var _tuning: HazardTuning
var _bus: NoiseBus
var _field: EchoField
var _hoarder: Hoarder
var _rock: Material
var _grains: Material
var _rng := RandomNumberGenerator.new()
var _walls := HazardMap.walls()
var _currents := HazardMap.currents()
var _ringing: Array[EchoBody] = []
var _wall_bodies: Array[EchoBody] = []
var _clay_bodies: Array[EchoBody] = []
var _current_bodies: Array[EchoBody] = []
var _shelves: Array[StaticBody3D] = []
var _tunnels: Array[LooseTunnel] = []
var _sereth: Array[SerethPocket] = []
var _until_ring := 0.0
var _placed := false
var _switches: Array[bool] = []


func setup(
	tuning: HazardTuning,
	bus: NoiseBus,
	field: EchoField,
	hoarder: Hoarder,
	hunter: Hunter,
	rock: Material,
	grains: Material
) -> void:
	_tuning = tuning
	_bus = bus
	_field = field
	_hoarder = hoarder
	_rock = rock
	_grains = grains
	_rng.seed = LAYOUT_SEED
	bus.passage = passage
	bus.muffling = muffling
	bus.noise_made.connect(_on_noise)
	for wall: SoundWall in _walls:
		_wall_bodies.append(_add_curtain(wall))
	for ball: Vector4 in HazardMap.CLAY:
		_clay_bodies.append(_add_ball(Vector3(ball.x, ball.y, ball.z), ball.w, Palette.CLAY))
	for current: SandCurrent in _currents:
		_current_bodies.append(_add_stream(current))
	for place: Vector3 in HazardMap.SHELVES:
		_add_shelf(place)
	for place: Vector3 in HazardMap.TUNNELS:
		var tunnel := LooseTunnel.new()
		tunnel.position = place
		add_child(tunnel)
		tunnel.setup(tuning, bus, field, [hoarder, hunter], rock)
		_tunnels.append(tunnel)
	add_child(stream)
	# Its own numbers, so the map does not depend on how many grains there are.
	var grain_rng := RandomNumberGenerator.new()
	grain_rng.seed = LAYOUT_SEED
	stream.setup(hoarder, tuning, grain_rng)
	_apply_switches()


## Share of a noise that gets from one place to another.
func passage(from: Vector3, to: Vector3) -> float:
	if not _tuning.walls_on:
		return 1.0
	var share := 1.0
	for wall: SoundWall in _walls:
		if wall.is_between(from, to):
			share *= _tuning.wall_leak
	return share


## How far a noise made at a place carries, as a share of normal.
func muffling(place: Vector3) -> float:
	return _tuning.clay_reach if _in_clay(place) else 1.0


## True where water and other finds must not be put.
func is_taken(place: Vector3, room: float) -> bool:
	for patch: EchoBody in _ringing:
		if patch.global_position.distance_to(place) < _tuning.ringing_radius + room:
			return true
	for pocket: SerethPocket in _sereth:
		if pocket.global_position.distance_to(place) < 15.0 + room:
			return true
	return false


func tunnels() -> Array[LooseTunnel]:
	return _tunnels


func ringing() -> Array[EchoBody]:
	return _ringing


func sereth() -> Array[SerethPocket]:
	return _sereth


func _physics_process(delta: float) -> void:
	if not _placed:
		# Placing needs the physics world to know the rocks.
		_placed = true
		_place_the_rest()
	_apply_switches()
	_until_ring -= delta
	var place := _hoarder.global_position
	var now := _sand_at(place)
	var current := _current_at(place) if now == Sand.CURRENT else null
	_hoarder.flow = Vector3.ZERO
	if current != null:
		_hoarder.flow = current.direction() * _tuning.current_speed
	stream.follow(current)
	_hoarder.flow_steering = _tuning.current_steering
	_hoarder.cover = _tuning.clay_touch if now == Sand.CLAY else 1.0
	_hoarder.pace = _tuning.clay_speed if now == Sand.CLAY else 1.0
	if now != sand:
		sand = now
		sand_changed.emit(sand)
	if sand == Sand.RINGING and _until_ring <= 0.0 and _hoarder.speed() > 1.0:
		_ring(place)
	if _tuning.sereth_on:
		for pocket: SerethPocket in _sereth:
			if pocket.touch(place):
				ghost_touched.emit()


func _sand_at(place: Vector3) -> Sand:
	if _tuning.ringing_on and _ringing_at(place) != null:
		return Sand.RINGING
	if _in_clay(place):
		return Sand.CLAY
	return Sand.CURRENT if _current_at(place) != null else Sand.PLAIN


func _ringing_at(place: Vector3) -> EchoBody:
	for patch: EchoBody in _ringing:
		if patch.global_position.distance_to(place) < _tuning.ringing_radius:
			return patch
	return null


func _in_clay(place: Vector3) -> bool:
	if not _tuning.clay_on:
		return false
	for ball: Vector4 in HazardMap.CLAY:
		if Vector3(ball.x, ball.y, ball.z).distance_to(place) < ball.w:
			return true
	return false


func _current_at(place: Vector3) -> SandCurrent:
	if _tuning.currents_on:
		for current: SandCurrent in _currents:
			if current.has(place):
				return current
	return null


func _ring(place: Vector3) -> void:
	_until_ring = _tuning.ringing_again
	_ringing_at(place).sounded(_field.now, 1.0)
	_bus.make(
		NoiseEvent.Kind.RING,
		place,
		_tuning.ringing_reach,
		_tuning.ringing_loudness,
		_hoarder.get_instance_id()
	)


func _on_noise(noise: NoiseEvent) -> void:
	if noise.kind != NoiseEvent.Kind.PING or not _tuning.shelves_on:
		return
	for shelf: StaticBody3D in _shelves:
		if shelf.global_position.distance_to(noise.position) < _tuning.shelf_range:
			get_tree().create_timer(SHELF_DELAY, false, true).timeout.connect(_answer.bind(shelf))


func _answer(shelf: StaticBody3D) -> void:
	(shelf.get_child(1) as EchoBody).sounded(_field.now, 1.0)
	_bus.make(
		NoiseEvent.Kind.ECHO,
		shelf.global_position,
		_tuning.shelf_reach,
		1.0,
		_hoarder.get_instance_id()
	)


func _apply_switches() -> void:
	for patch: EchoBody in _ringing:
		patch.set_boost(_tuning.ringing_faintness)
	for bodies: Array[EchoBody] in [_wall_bodies, _clay_bodies, _current_bodies]:
		for body: EchoBody in bodies:
			body.set_boost(_tuning.sand_brightness)
	var now: Array[bool] = [
		_tuning.ringing_on,
		_tuning.walls_on,
		_tuning.clay_on,
		_tuning.currents_on,
		_tuning.sereth_on,
		_tuning.tunnels_on,
		_tuning.shelves_on,
		_placed,
	]
	if now == _switches:
		return
	_switches = now
	_show_all(_ringing, _tuning.ringing_on)
	_show_all(_wall_bodies, _tuning.walls_on)
	_show_all(_clay_bodies, _tuning.clay_on)
	_show_all(_current_bodies, _tuning.currents_on)
	for pocket: SerethPocket in _sereth:
		pocket.visible = _tuning.sereth_on
	for tunnel: LooseTunnel in _tunnels:
		tunnel.set_active(_tuning.tunnels_on)
	for shelf: StaticBody3D in _shelves:
		shelf.visible = _tuning.shelves_on
		(shelf.get_child(0) as CollisionShape3D).set_deferred(&"disabled", not _tuning.shelves_on)
	var active: Array[SoundWall] = []
	if _tuning.walls_on:
		active = _walls
	_field.show_walls(active)


func _show_all(bodies: Array[EchoBody], shown: bool) -> void:
	for body: EchoBody in bodies:
		body.visible = shown


func _place_the_rest() -> void:
	for _index: int in _tuning.ringing_count:
		var place := _free_place(_tuning.ringing_radius)
		_ringing.append(_add_ball(place, _tuning.ringing_radius, Palette.RINGING))
	for _index: int in _tuning.sereth_count:
		var pocket := SerethPocket.new()
		add_child(pocket)
		pocket.global_position = _free_place(SerethPocket.RADIUS + 1.0)
		pocket.setup(_tuning, _rock, _rng)
		_sereth.append(pocket)


## Sand with no rock, away from the start and from what is there already.
func _free_place(room: float) -> Vector3:
	var limits := HoarderWorld.bounds().grow(-10.0)
	var query := PhysicsShapeQueryParameters3D.new()
	var ball := SphereShape3D.new()
	ball.radius = room + 0.5
	query.shape = ball
	query.collision_mask = Layers.ROCK
	for _attempt: int in 400:
		var place := (
			limits.position + Vector3(_rng.randf(), _rng.randf(), _rng.randf()) * limits.size
		)
		if place.distance_to(HoarderWorld.START) < 16.0 or is_taken(place, room + 6.0):
			continue
		if _sand_at(place) != Sand.PLAIN:
			continue
		query.transform = Transform3D(Basis.IDENTITY, place)
		if get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty():
			return place
	push_warning("No free place found for a hazard")
	return limits.get_center()


func _add_ball(place: Vector3, radius: float, color: Color) -> EchoBody:
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	return _add_grains(mesh, Transform3D(Basis.IDENTITY, place), color)


func _add_curtain(wall: SoundWall) -> EchoBody:
	var along := wall.to - wall.from
	var mesh := BoxMesh.new()
	mesh.size = Vector3(0.6, wall.top - wall.bottom, along.length())
	var middle := (wall.from + wall.to) / 2.0
	var turn := Basis(Vector3.UP, atan2(along.x, along.y))
	var place := Vector3(middle.x, (wall.top + wall.bottom) / 2.0, middle.y)
	return _add_grains(mesh, Transform3D(turn, place), Palette.WALL)


func _add_stream(current: SandCurrent) -> EchoBody:
	var mesh := CylinderMesh.new()
	mesh.top_radius = current.radius
	mesh.bottom_radius = current.radius
	mesh.height = current.from.distance_to(current.to)
	mesh.cap_top = false
	mesh.cap_bottom = false
	var turn := Basis(Quaternion(Vector3.UP, current.direction()))
	var middle := current.from.lerp(current.to, 0.5)
	var body := _add_grains(mesh, Transform3D(turn, middle), Palette.CURRENT)
	body.set_instance_shader_parameter(&"flow", current.direction() * 6.0)
	return body


func _add_grains(mesh: Mesh, where: Transform3D, color: Color) -> EchoBody:
	var body := EchoBody.create(mesh, _grains, color)
	body.transform = where
	add_child(body)
	return body


func _add_shelf(place: Vector3) -> void:
	var shelf := StaticBody3D.new()
	shelf.collision_layer = Layers.ROCK
	shelf.collision_mask = 0
	shelf.position = place
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = SHELF_SIZE
	shape.shape = box
	shelf.add_child(shape)
	var mesh := BoxMesh.new()
	mesh.size = SHELF_SIZE
	var body := EchoBody.create(mesh, _rock, Palette.SHELF)
	body.set_boost(1.6)
	shelf.add_child(body)
	add_child(shelf)
	_shelves.append(shelf)
