extends GutTest
## Plays the real scene without a screen and checks what the prototype cards promise.

const SCENE := preload("res://src/hoarder/hoarder_phase.tscn")

var _phase: HoarderPhase


func before_each() -> void:
	_phase = SCENE.instantiate() as HoarderPhase
	_phase.player_controlled = false
	add_child_autofree(_phase)
	await wait_physics_frames(3)


## Keeps the hunter out of tests that are not about it.
func _remove_hunter() -> void:
	_phase.hunter.set_physics_process(false)
	_phase.hunter.global_position = Vector3(0, -500, 0)


func _swim(direction: Vector3, seconds: float) -> void:
	_phase.hoarder.controls.aim(direction)
	_phase.hoarder.controls.thrust = 1.0
	await wait_physics_frames(roundi(seconds * 60.0))


func test_hoarder_stays_inside_the_sand_in_every_direction() -> void:
	_remove_hunter()
	_phase.tuning.burrow_speed = 60.0
	var sides: Array[Vector3] = [
		Vector3.RIGHT,
		Vector3.LEFT,
		Vector3.FORWARD,
		Vector3.BACK,
		Vector3(1, 3, 0),
		Vector3(1, -3, 0)
	]
	for side: Vector3 in sides:
		await _swim(side, 1.5)
		var place := _phase.hoarder.global_position
		assert_between(place.y, -HoarderWorld.DEPTH, Hoarder.HIGHEST)
		assert_lt(absf(place.x), HoarderWorld.HALF_WIDTH)
		assert_lt(absf(place.z), HoarderWorld.HALF_WIDTH)


func test_rock_stops_the_hoarder_without_trapping_it() -> void:
	_remove_hunter()
	var hoarder := _phase.hoarder
	hoarder.global_position = Vector3(HoarderWorld.HALF_WIDTH - 3.0, -20, 0)
	await _swim(Vector3.RIGHT, 1.0)
	assert_lt(hoarder.global_position.x, HoarderWorld.HALF_WIDTH)
	var held := hoarder.global_position.x
	await _swim(Vector3.LEFT, 2.5)
	assert_lt(hoarder.global_position.x, held - 3.0)


func test_layout_is_the_same_every_time() -> void:
	var worlds: Array[HoarderWorld] = []
	for _copy: int in 2:
		var world := HoarderWorld.new()
		add_child_autofree(world)
		world.setup(null)
		worlds.append(world)
	assert_gt(worlds[0].get_child_count(), HoarderWorld.BOULDERS)
	assert_eq(worlds[0].get_child_count(), worlds[1].get_child_count())
	for index: int in worlds[0].get_child_count():
		var first := worlds[0].get_child(index) as Node3D
		var second := worlds[1].get_child(index) as Node3D
		if first.transform != second.transform:
			fail_test("Rock %d moved" % index)
			return


func test_camera_never_flips_and_levels_out() -> void:
	_remove_hunter()
	var camera := _phase.camera_rig.camera()
	for direction: Vector3 in [Vector3(0, 1, -0.01), Vector3(0.01, -1, 0), Vector3(1, 0, 0)]:
		_phase.hoarder.controls.aim(direction)
		for _frame: int in 40:
			await wait_physics_frames(1)
			assert_gt(camera.global_basis.y.y, 0.05, "camera up still points up")
			assert_lt(camera.global_position.y, 0.0, "camera stays under the surface")
	await wait_physics_frames(120)
	assert_almost_eq(camera.global_basis.x.y, 0.0, 0.01, "horizon is level again")


func test_listening_turns_pings_off_and_forgets_old_ones() -> void:
	assert_true(_phase.ping())
	assert_eq(_phase.field.ping_count(), 1)
	_phase.toggle_listening()
	assert_eq(_phase.field.ping_count(), 0)
	await wait_seconds(_phase.tuning.ping_cooldown + 0.1)
	assert_false(_phase.ping())
	_phase.toggle_listening()
	assert_true(_phase.ping())


func test_heard_noise_lights_its_maker_and_unheard_noise_does_not() -> void:
	_remove_hunter()
	var body: EchoBody = autofree(EchoBody.new())
	_phase.field.register(99, body)
	var here := _phase.hoarder.global_position
	_phase.bus.make(NoiseEvent.Kind.DIG, here + Vector3(100, 0, 0), 20.0, 1.0, 99)
	assert_null(body.get_instance_shader_parameter(&"own_noise"))
	_phase.bus.make(NoiseEvent.Kind.DIG, here + Vector3(5, 0, 0), 20.0, 1.0, 99)
	var lit: Vector2 = body.get_instance_shader_parameter(&"own_noise")
	assert_gt(lit.y, 0.0)


func test_ripples_start_where_feet_land() -> void:
	var landed: Array[Vector3] = []
	_phase.bus.noise_made.connect(
		func(noise: NoiseEvent) -> void:
			if noise.kind == NoiseEvent.Kind.FOOTSTEP:
				landed.append(noise.position)
	)
	await wait_seconds(0.8)
	assert_gt(landed.size(), 0)
	assert_almost_eq(_phase.surface.last_step().x, landed[-1].x, 0.001)
	assert_almost_eq(_phase.surface.last_step().y, landed[-1].z, 0.001)


func test_surface_bulges_near_the_hoarder_and_settles() -> void:
	_remove_hunter()
	assert_almost_eq(_phase.surface.bulge(), 0.0, 0.01)
	_phase.hoarder.global_position.y = -1.0
	await wait_seconds(1.5)
	assert_gt(_phase.surface.bulge(), 1.0)
	_phase.hoarder.global_position.y = -20.0
	await wait_seconds(2.0)
	assert_lt(_phase.surface.bulge(), 0.05)


func test_draining_takes_seconds_adds_water_and_moves_the_pocket_out_of_sight() -> void:
	_remove_hunter()
	var pocket := _phase.water.pockets()[0]
	var count := _phase.water.pockets().size()
	_phase.hoarder.global_position = pocket.global_position
	await wait_seconds(0.5)
	assert_between(_phase.shop.currency, 1.0, _phase.tuning.pocket_water - 1.0)
	await wait_seconds(2.5)
	assert_almost_eq(_phase.shop.currency, _phase.tuning.pocket_water, 0.01)
	assert_false(is_instance_valid(pocket))
	assert_eq(_phase.water.pockets().size(), count)
	var newest: WaterPocket = _phase.water.pockets()[-1]
	var gap := newest.global_position.distance_to(_phase.hoarder.global_position)
	assert_gt(gap, _phase.stats.ping_reach() * WaterPocket.REACH_SCALE)


func test_hunter_investigates_a_ping_and_loses_a_hoarder_that_left() -> void:
	var hunter := _phase.hunter
	var pinged_from := _phase.hoarder.global_position
	hunter.global_position = pinged_from + Vector3(0, 0, 18)
	_phase.ping()
	await wait_physics_frames(2)
	assert_eq(hunter.brain.state, HunterBrain.State.INVESTIGATE)
	assert_eq(hunter.brain.target, pinged_from)
	_phase.hoarder.global_position = Vector3(0, -30, -60)
	await wait_seconds(0.5)
	assert_eq(hunter.brain.target, pinged_from, "it does not know the hoarder moved")


func test_being_caught_costs_half_the_water_and_leaves_time_to_escape() -> void:
	_phase.shop.earn(40.0)
	_phase.hunter.global_position = _phase.hoarder.global_position + Vector3(0, 0, 3)
	await wait_seconds(1.0)
	assert_eq(_phase.times_caught, 1)
	assert_almost_eq(_phase.shop.currency, 20.0, 0.01)
	await wait_seconds(2.0)
	assert_eq(_phase.times_caught, 1, "not caught again at once")


func test_upgrades_change_play_at_once_or_say_why_not() -> void:
	assert_false(_phase.buy_upgrade(0))
	assert_string_contains(_phase.hud.message(), "costs")
	var before := _phase.stats.ping_reach()
	_phase.shop.earn(100.0)
	assert_true(_phase.buy_upgrade(0))
	assert_gt(_phase.stats.ping_reach(), before)


func test_sliders_change_values_report_them_and_reset() -> void:
	var normal := _phase.tuning.burrow_speed
	_phase.panel.slider(&"burrow_speed").value = 20.0
	assert_eq(_phase.stats.burrow_speed(), 20.0)
	_phase.panel.slider(&"echo_fade").value = TuningPanel.LONGEST_FADE
	assert_eq(_phase.stats.echo_fade(), HoarderStats.NEVER)
	assert_string_contains(_phase.panel.values_as_text(), "burrow_speed = 20.0")
	_phase.panel.reset()
	assert_eq(_phase.tuning.burrow_speed, normal)
	assert_gt(_phase.stats.echo_fade(), 0.0)


func test_every_noise_has_its_own_placeholder_sound() -> void:
	var seen: Array[PackedByteArray] = []
	for kind: NoiseEvent.Kind in NoiseEvent.Kind.values():
		var data := PlaceholderSounds.make(kind).data
		assert_gt(data.size(), 1000)
		assert_does_not_have(seen, data)
		seen.append(data)
