extends GutTest
## Swims the real scene. Game time runs faster than the clock, with the same physics steps.

const HASTE := 4

var _ticks := 0


func before_all() -> void:
	_ticks = Engine.physics_ticks_per_second


func after_each() -> void:
	Engine.time_scale = 1.0
	Engine.physics_ticks_per_second = _ticks
	Engine.max_physics_steps_per_frame = 8
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _hurry() -> void:
	Engine.time_scale = HASTE
	Engine.physics_ticks_per_second = _ticks * HASTE
	Engine.max_physics_steps_per_frame = 8 * HASTE


func _phase(played: bool = false) -> LeviathanPhase:
	var scene := load("res://src/leviathan/leviathan_phase.tscn") as PackedScene
	var phase := scene.instantiate() as LeviathanPhase
	phase.player_controlled = played
	add_child_autofree(phase)
	return phase


## Seconds and width of half a turn at top speed, for any creature.
func _half_turn(swimmer: Swimmer, run_up: float) -> Vector2:
	swimmer.controls.aim(Vector3.FORWARD)
	swimmer.controls.thrust = 1.0
	await wait_physics_frames(roundi(run_up * _ticks))
	var start := swimmer.global_position.x
	var first := Engine.get_physics_frames()
	var frames := 0
	var widest := 0.0
	while swimmer.heading.z < 0.99 and frames < 30 * _ticks:
		swimmer.controls.yaw = -(PI - 0.02)
		await wait_physics_frames(1)
		frames = Engine.get_physics_frames() - first
		widest = maxf(widest, absf(swimmer.global_position.x - start))
	return Vector2(frames / float(_ticks), widest)


func test_half_a_turn_is_far_longer_and_wider_than_the_hoarders() -> void:
	_hurry()
	var phase := _phase()
	var huge: Vector2 = await _half_turn(phase.leviathan, 6.0)
	phase.queue_free()
	var scene := load("res://src/hoarder/hoarder_phase.tscn") as PackedScene
	var small_phase := scene.instantiate() as HoarderPhase
	small_phase.player_controlled = false
	add_child_autofree(small_phase)
	small_phase.hoarder.global_position = Vector3(0, -10, 40)
	small_phase.hunter.set_physics_process(false)
	var small: Vector2 = await _half_turn(small_phase.hoarder, 2.0)
	gut.p("Half a turn: leviathan %s, hoarder %s (seconds, width)" % [huge, small])
	assert_gt(huge.x, small.x * 3.0)
	assert_gt(huge.y, small.y * 3.0)
	assert_between(huge.x, 6.0, 11.0, "about 8 seconds")


func test_the_body_follows_the_head_and_everything_stays_near_the_origin() -> void:
	_hurry()
	assert_lt(LeviathanWorld.bounds().size.length() / 2.0, 4000.0)
	var phase := _phase()
	var been: Array[Vector3] = []
	for index: int in 40:
		been.append(LeviathanWorld.START + Vector3(0, 0, index * 2.0))
	phase.leviathan.controls.thrust = 1.0
	for _step: int in 240:
		phase.leviathan.controls.yaw += 0.02
		await wait_physics_frames(2)
		been.append(phase.leviathan.global_position)
	for part: EchoBody in phase.leviathan.parts():
		var nearest := INF
		for place: Vector3 in been:
			nearest = minf(nearest, place.distance_to(part.global_position))
		assert_lt(nearest, 2.0)


func test_it_gets_away_after_ramming_rock() -> void:
	_hurry()
	var phase := _phase()
	var leviathan := phase.leviathan
	leviathan.controls.aim(Vector3.DOWN)
	leviathan.controls.thrust = 1.0
	await wait_physics_frames(12 * _ticks)
	assert_almost_eq(
		leviathan.depth(), LeviathanWorld.DEPTH - Leviathan.RADIUS, 2.0, "on the floor"
	)
	leviathan.controls.aim(Vector3.UP)
	await wait_physics_frames(14 * _ticks)
	assert_lt(leviathan.depth(), LeviathanWorld.DEPTH - 40.0)


func test_the_camera_sees_the_whole_body_and_levels_itself() -> void:
	_hurry()
	var phase := _phase()
	phase.leviathan.controls.thrust = 1.0
	for _step: int in 2 * _ticks:
		phase.leviathan.controls.yaw += 0.01
		await wait_physics_frames(1)
	var camera := phase.camera_rig.camera()
	assert_gt(absf(camera.global_basis.x.y), 0.01, "leans into the turn")
	await wait_physics_frames(8 * _ticks)
	assert_almost_eq(camera.global_basis.x.y, 0.0, 0.01)
	for part: EchoBody in phase.leviathan.parts():
		assert_true(camera.is_position_in_frustum(part.global_position))


func _value(phase: LeviathanPhase, property: StringName) -> float:
	for source: Resource in [phase.tuning, phase.hunger_tuning, phase.food_tuning]:
		if property in source:
			return source.get(property)
	return NAN


func test_sliders_change_the_swim_and_the_hint_names_only_what_works() -> void:
	var phase := _phase(true)
	await wait_physics_frames(2)
	for spec: Array in LeviathanSliders.SLIDERS:
		var bar := phase.panel.slider(spec[0] as StringName)
		assert_almost_eq(bar.value, _value(phase, spec[0] as StringName), 0.001, spec[0] as String)
	phase.panel.slider(&"top_speed").value = 50.0
	assert_eq(phase.tuning.top_speed, 50.0)
	assert_false(phase.hud.hint_text().contains("ping"))


func test_the_start_list_opens_both_creatures() -> void:
	var list := (load(StartList.SCENE) as PackedScene).instantiate() as StartList
	list.picked.disconnect(list._on_picked)
	add_child_autofree(list)
	watch_signals(list)
	assert_true(list.buttons[0].has_focus(), "a controller can choose at once")
	for index: int in StartList.CREATURES.size():
		var scene: String = StartList.CREATURES[index][2]
		assert_true(ResourceLoader.exists(scene))
		list.buttons[index].pressed.emit()
		assert_signal_emitted_with_parameters(list, "picked", [scene])


func test_the_camera_pulls_in_when_rock_is_behind() -> void:
	var phase := _phase()
	var wall := LeviathanWorld.HALF_WIDTH
	phase.leviathan.restart(Vector3(0, -40, wall - 20.0), Vector3.FORWARD)
	phase.camera_rig.snap()
	await wait_physics_frames(5)
	assert_lt(phase.camera_rig.camera().global_position.z, wall)
	phase.leviathan.restart(LeviathanWorld.START, Vector3.FORWARD)
	phase.camera_rig.snap()
	await wait_physics_frames(5)
	var gap := phase.camera_rig.camera().global_position.z - LeviathanWorld.START.z
	assert_gt(gap, phase.tuning.camera_distance * 0.9, "and is far back in open sand")
