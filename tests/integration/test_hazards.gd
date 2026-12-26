extends GutTest
## Every hazard, in the real scene.

const SCENE := preload("res://src/hoarder/hoarder_phase.tscn")
const AWAY := Vector3(0, -500, 0)

var _phase: HoarderPhase
var _made: Array[NoiseEvent] = []


func before_each() -> void:
	_phase = SCENE.instantiate() as HoarderPhase
	_phase.player_controlled = false
	add_child_autofree(_phase)
	_made.clear()
	_phase.bus.noise_made.connect(func(noise: NoiseEvent) -> void: _made.append(noise))
	await wait_physics_frames(3)
	_phase.hunter.set_physics_process(false)
	_phase.hunter.global_position = AWAY


func _count(kind: NoiseEvent.Kind) -> int:
	return _made.filter(func(noise: NoiseEvent) -> bool: return noise.kind == kind).size()


func _put(place: Vector3) -> void:
	_phase.hoarder.velocity = Vector3.ZERO
	_phase.hoarder.global_position = place


func _is_rock(shape: Shape3D, where: Transform3D) -> bool:
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform = where
	query.collision_mask = Layers.ROCK
	var space := _phase.get_world_3d().direct_space_state
	return not space.intersect_shape(query, 1).is_empty()


func test_fixed_hazards_are_clear_of_rock() -> void:
	for current: SandCurrent in HazardMap.currents():
		var lane := BoxShape3D.new()
		lane.size = Vector3(8, 8, current.from.distance_to(current.to))
		var turn := Basis.looking_at(current.direction(), Vector3.UP)
		assert_false(_is_rock(lane, Transform3D(turn, current.from.lerp(current.to, 0.5))))
	for place: Vector3 in HazardMap.TUNNELS:
		var inside := BoxShape3D.new()
		# The slabs round each mouth lean in and cut its corners.
		inside.size = Vector3(5.5, 5.5, 28)
		assert_false(_is_rock(inside, Transform3D(Basis.IDENTITY, place)))


func test_ringing_sand_rings_loudly_and_is_clear_of_other_things() -> void:
	assert_eq(_phase.hazards.ringing().size(), _phase.hazard_tuning.ringing_count)
	var patch := _phase.hazards.ringing()[0].global_position
	assert_gt(patch.distance_to(HoarderWorld.START), 15.0)
	for pocket: WaterPocket in _phase.water.pockets():
		for ringing: EchoBody in _phase.hazards.ringing():
			var gap := pocket.global_position.distance_to(ringing.global_position)
			assert_gt(gap, _phase.hazard_tuning.ringing_radius + WaterPocket.RADIUS)
	_phase.hunter.global_position = patch + Vector3(0, 0, 50)
	_put(patch)
	_phase.hoarder.controls.thrust = 1.0
	await wait_seconds(0.5)
	assert_eq(_count(NoiseEvent.Kind.RING), 1)
	assert_gt(_phase.hunter.brain.recent.level, 0.3, "heard from 50 metres away")


func test_wall_dims_noise_for_a_hunter_but_lets_bodies_through() -> void:
	var here := Vector3(-20, -6, -45)
	var beyond := Vector3(-32, -6, -45)
	var noise := NoiseEvent.new(NoiseEvent.Kind.DASH, here, 30.0, 1.0)
	var dimmed := _phase.bus.loudness_at(noise, beyond)
	_phase.hazard_tuning.walls_on = false
	assert_almost_eq(dimmed, _phase.bus.loudness_at(noise, beyond) * 0.2, 0.001)
	_phase.hazard_tuning.walls_on = true
	_put(here)
	_phase.hoarder.controls.aim(Vector3.LEFT)
	_phase.hoarder.controls.thrust = 1.0
	await wait_seconds(2.0)
	assert_lt(_phase.hoarder.global_position.x, -27.0)


func test_clay_hides_noise_and_shortens_pings() -> void:
	var clay := HazardMap.CLAY[0]
	_put(Vector3(clay.x, clay.y, clay.z))
	await wait_physics_frames(3)
	assert_eq(_phase.hazards.sand, HazardField.Sand.CLAY)
	assert_eq(_phase.hoarder.cover, _phase.hazard_tuning.clay_touch)
	_phase.hunter.global_position = _phase.hoarder.global_position + Vector3(0, 0, 20)
	_phase.ping()
	assert_almost_eq(_made[-1].reach, _phase.stats.ping_reach() * 0.25, 0.01)
	_phase.dash()
	assert_eq(_phase.hunter.brain.recent.level, 0.0)
	_phase.hazard_tuning.clay_on = false
	_phase.bus.make(
		NoiseEvent.Kind.DASH,
		_phase.hoarder.global_position,
		30.0,
		1.0,
		_phase.hoarder.get_instance_id()
	)
	assert_gt(_phase.hunter.brain.recent.level, 0.0)


func test_current_carries_silently_and_can_be_left() -> void:
	var current := HazardMap.currents()[0]
	_put(current.from + current.direction() * 2.0)
	_phase.hoarder.controls.thrust = 0.0
	await wait_seconds(1.0)
	assert_gt(_phase.hoarder.speed(), _phase.stats.burrow_speed() * 1.5)
	_phase.hoarder.controls.aim(Vector3.RIGHT)
	_phase.hoarder.controls.thrust = 1.0
	_made.clear()
	await wait_seconds(0.5)
	assert_eq(_count(NoiseEvent.Kind.BURROW), 0)
	await wait_seconds(2.0)
	assert_false(current.has(_phase.hoarder.global_position), "pushed out at the side")


func test_loud_noise_closes_a_tunnel_and_burrowing_does_not() -> void:
	var tunnel := _phase.hazards.tunnels()[0]
	_phase.hazard_tuning.tunnel_closed = 1.5
	_put(tunnel.global_position + Vector3(0, 0, 13))
	_phase.hoarder.controls.aim(Vector3.FORWARD)
	_phase.hoarder.controls.thrust = 1.0
	await wait_seconds(1.6)
	assert_eq(tunnel.state, LooseTunnel.State.OPEN, "burrowing through is safe")
	_put(tunnel.global_position + Vector3(0.5, 0, 0.5))
	_phase.hoarder.controls.thrust = 0.0
	_phase.hunter.global_position = tunnel.global_position + Vector3(-0.5, 0, -0.5)
	_phase.ping()
	assert_eq(tunnel.state, LooseTunnel.State.WARNING)
	await wait_seconds(_phase.hazard_tuning.tunnel_warning + 0.3)
	assert_true(tunnel.is_closed())
	for creature: CharacterBody3D in [_phase.hoarder, _phase.hunter]:
		var gap := absf(tunnel.to_local(creature.global_position).z)
		assert_gt(gap, LooseTunnel.PLUG / 2.0, "nobody is inside the rock")
	_phase.hoarder.controls.aim(Vector3.FORWARD)
	_phase.hoarder.controls.thrust = 1.0
	var side := signf(tunnel.to_local(_phase.hoarder.global_position).z)
	await wait_seconds(0.8)
	assert_eq(signf(tunnel.to_local(_phase.hoarder.global_position).z), side, "rock stops it")
	await wait_seconds(1.0)
	assert_eq(tunnel.state, LooseTunnel.State.OPEN)


func test_ping_near_a_shelf_gives_the_hoarder_away() -> void:
	var shelf := HazardMap.SHELVES[0]
	_put(shelf + Vector3(0, 5, 0))
	_phase.hunter.global_position = shelf + Vector3(0, 0, -50)
	_phase.ping()
	await wait_seconds(HazardField.SHELF_DELAY + 0.2)
	assert_eq(_count(NoiseEvent.Kind.ECHO), 1)
	assert_gt(_phase.hunter.brain.recent.level, 0.1)
	_made.clear()
	_put(shelf + Vector3(0, 14, 0))
	await wait_seconds(_phase.tuning.ping_cooldown)
	_phase.ping()
	await wait_seconds(HazardField.SHELF_DELAY + 0.2)
	assert_eq(_count(NoiseEvent.Kind.ECHO), 0, "too far from the shelf")


func test_ghost_gives_nothing_vanishes_and_returns() -> void:
	_phase.hazard_tuning.ghost_gone = 0.5
	assert_eq(_phase.hazards.sereth().size(), _phase.hazard_tuning.sereth_count)
	var pocket := _phase.hazards.sereth()[0]
	var ghost := pocket.ghosts()[0]
	assert_lt(ghost.global_position.distance_to(pocket.global_position), 15.0)
	_put(ghost.global_position)
	await wait_physics_frames(3)
	assert_false(ghost.visible)
	assert_eq(_phase.shop.currency, 0.0)
	assert_string_contains(_phase.hud.message(), "ghost")
	_put(HoarderWorld.START)
	await wait_seconds(0.7)
	assert_true(ghost.visible)


func test_edge_shows_the_sand_and_clears_again() -> void:
	var clay := HazardMap.CLAY[0]
	_put(Vector3(clay.x, clay.y, clay.z))
	await wait_seconds(0.5)
	assert_gt(_phase.edge.strength(), 0.4)
	assert_string_contains(_phase.edge.text(), "Clay")
	_put(HoarderWorld.START)
	await wait_seconds(0.5)
	assert_eq(_phase.edge.strength(), 0.0)


func test_everything_switched_off_leaves_plain_sand() -> void:
	_phase.panel.toggle_all()
	await wait_physics_frames(3)
	var clay := HazardMap.CLAY[0]
	var places: Array[Vector3] = [
		Vector3(clay.x, clay.y, clay.z),
		HazardMap.currents()[0].from.lerp(HazardMap.currents()[0].to, 0.5),
		_phase.hazards.ringing()[0].global_position,
		_phase.hazards.sereth()[0].ghosts()[0].global_position,
	]
	_phase.hoarder.controls.thrust = 0.3
	for place: Vector3 in places:
		_put(place)
		await wait_physics_frames(3)
		assert_eq(_phase.hazards.sand, HazardField.Sand.PLAIN)
	assert_eq(_count(NoiseEvent.Kind.RING), 0)
	assert_true(_phase.hazards.sereth()[0].ghosts()[0].visible, "untouched")
	for tunnel: LooseTunnel in _phase.hazards.tunnels():
		var ball := SphereShape3D.new()
		var wall := tunnel.global_position + Vector3(5, 0, 0)
		assert_false(_is_rock(ball, Transform3D(Basis.IDENTITY, wall)))
	_phase.panel.reset()
	assert_true(_phase.hazard_tuning.clay_on)


func test_every_hunter_in_range_hears_a_ring_and_goes_there() -> void:
	var patch := _phase.hazards.ringing()[0].global_position
	var heard: Array[float] = []
	_phase.bus.noise_made.connect(
		func(noise: NoiseEvent) -> void:
			heard.append(_phase.bus.loudness_at(noise, patch + Vector3(0, 0, -30)))
	)
	var from := patch + Vector3(0, 0, 40)
	from.y = -4.0
	_phase.hunter.global_position = from
	_put(patch)
	_phase.hoarder.controls.thrust = 1.0
	await wait_seconds(0.2)
	_phase.hoarder.controls.thrust = 0.0
	_put(HoarderWorld.START)
	_phase.hunter.set_physics_process(true)
	await wait_seconds(3.0)
	assert_gt(heard[0], 0.0, "a second listener hears it too")
	assert_lt(_phase.hunter.global_position.distance_to(patch), from.distance_to(patch) - 5.0)


func test_closed_tunnel_stops_the_hunter() -> void:
	var tunnel := _phase.hazards.tunnels()[0]
	_phase.bus.make(NoiseEvent.Kind.DASH, tunnel.global_position, 30.0, 1.0)
	await wait_seconds(_phase.hazard_tuning.tunnel_warning + 0.3)
	assert_true(tunnel.is_closed())
	_phase.hunter.global_position = tunnel.global_position + Vector3(0, 0, 7)
	var hit := _phase.hunter.move_and_collide(Vector3(0, 0, -14))
	assert_not_null(hit)
	assert_gt(tunnel.to_local(_phase.hunter.global_position).z, LooseTunnel.PLUG / 2.0)


func test_shelf_and_edge_switches_work_at_once() -> void:
	_phase.hazard_tuning.shelves_on = false
	_put(HazardMap.SHELVES[0] + Vector3(0, 5, 0))
	_phase.ping()
	await wait_seconds(HazardField.SHELF_DELAY + 0.2)
	assert_eq(_count(NoiseEvent.Kind.ECHO), 0)
	var clay := HazardMap.CLAY[0]
	_put(Vector3(clay.x, clay.y, clay.z))
	await wait_seconds(0.4)
	assert_true(_phase.edge.visible)
	_phase.hazard_tuning.edges_on = false
	await wait_process_frames(2)
	assert_false(_phase.edge.visible, "goes away while still in the sand")


func test_clay_slows_the_hoarder() -> void:
	var clay := HazardMap.CLAY[0]
	_phase.hoarder.controls.thrust = 1.0
	for share: float in [1.0, _phase.hazard_tuning.clay_speed]:
		_phase.hazard_tuning.clay_speed = share
		_put(Vector3(clay.x, clay.y, clay.z + 8.0))
		await wait_seconds(1.0)
		assert_eq(_phase.hazards.sand, HazardField.Sand.CLAY)
		assert_lt(_phase.hoarder.speed(), _phase.stats.burrow_speed() * share + 0.1)
		assert_gt(_phase.hoarder.speed(), _phase.stats.burrow_speed() * share * 0.75)
	_put(HoarderWorld.START)
	await wait_physics_frames(3)
	assert_eq(_phase.hoarder.pace, 1.0)


func test_sand_streams_the_way_a_current_carries_and_slows_at_the_edge() -> void:
	var stream := _phase.hazards.stream
	assert_false(stream.visible)
	var current := HazardMap.currents()[0]
	_put(current.from + current.direction() * 5.0)
	await wait_seconds(0.5)
	assert_true(stream.visible)
	assert_eq(stream.strength(), 1.0)
	var middle := current.from.lerp(current.to, 0.5)
	assert_gt(stream.speed_at(middle), stream.speed_at(middle + Vector3(3.5, 0, 0)) * 2.0)
	var before := stream.place_along(0)
	await wait_process_frames(2)
	var after := stream.place_along(0)
	assert_true(after > before or after < before - 6.0, "forward, or wrapped to the back")
	_put(HoarderWorld.START)
	await wait_seconds(0.5)
	assert_false(stream.visible)


func test_a_moving_hunter_is_heard_wherever_a_ping_can_show_it() -> void:
	var tuning := _phase.tuning
	var heard := _phase.hunter_tuning.dig_reach * tuning.dig_heard_farther
	assert_gt(heard, tuning.hearing_range + tuning.camera_distance + 5.0)
	var voices := _phase.find_children("*", "AudioStreamPlayer3D", true, false)
	var from := _phase.hoarder.global_position + Vector3(0, 0, -30)
	_phase.bus.make(
		NoiseEvent.Kind.DIG,
		from,
		_phase.hunter_tuning.dig_reach,
		0.4,
		_phase.hunter.get_instance_id()
	)
	var playing := voices.filter(
		func(voice: AudioStreamPlayer3D) -> bool: return voice.global_position == from
	)
	assert_eq(playing.size(), 1)
	assert_almost_eq((playing[0] as AudioStreamPlayer3D).max_distance, heard, 0.01)


func test_a_near_tunnel_creaks_without_calling_hunters() -> void:
	var tunnel := _phase.hazards.tunnels()[0]
	_put(tunnel.global_position + Vector3(0, 0, 20))
	_phase.hunter.global_position = tunnel.global_position + Vector3(0, 0, 12)
	_made.clear()
	await wait_seconds(_phase.hazard_tuning.tunnel_creak_every + 0.5)
	assert_between(_count(NoiseEvent.Kind.CREAK), 1, 2)
	assert_eq(_phase.hunter.brain.recent.level, 0.0)
	assert_eq(tunnel.state, LooseTunnel.State.OPEN, "its own creak does not break it")
	_put(tunnel.global_position + Vector3(60, 10, -60))
	_made.clear()
	await wait_seconds(_phase.hazard_tuning.tunnel_creak_every + 0.5)
	assert_eq(_made.filter(_is_from.bind(tunnel)).size(), 0, "too far away")


func _is_from(noise: NoiseEvent, maker: Node) -> bool:
	return noise.maker_id == maker.get_instance_id()


func test_tunnel_mouths_leave_the_way_in_clear() -> void:
	var tunnel := _phase.hazards.tunnels()[0]
	for z: float in range(-13, 14, 1):
		var ball := SphereShape3D.new()
		ball.radius = 2.6
		var at := tunnel.global_position + Vector3(0, 0, z)
		assert_false(_is_rock(ball, Transform3D(Basis.IDENTITY, at)), "at %d" % z)
