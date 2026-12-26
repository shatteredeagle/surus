extends GutTest
## Plays from one hoarder run into the next, with real key, controller, mouse and touch events.

var _phase: HoarderPhase
## The test runner's own window would take clicks meant for the screen.
var _runner: CanvasLayer


func before_all() -> void:
	_runner = get_tree().root.find_child("GutLayer", true, false) as CanvasLayer
	if _runner != null:
		_runner.hide()


func after_all() -> void:
	if _runner != null:
		_runner.show()


func before_each() -> void:
	var scene := load("res://src/hoarder/hoarder_phase.tscn") as PackedScene
	_phase = scene.instantiate() as HoarderPhase
	add_child_autofree(_phase)
	await wait_physics_frames(3)


func after_each() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _end_run(found: float) -> void:
	_phase.clock.found = found
	_phase.clock.energy = 0.001
	await wait_physics_frames(3)


func _wait_for_screen() -> void:
	await wait_until(_phase.between.is_ready_for_input, 3.0)
	await wait_process_frames(3)


func _send(event: InputEvent) -> void:
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func _key(code: Key) -> void:
	for down: bool in [true, false]:
		var event := InputEventKey.new()
		event.physical_keycode = code
		event.keycode = code
		event.pressed = down
		_send(event)
		await wait_process_frames(2)


func _pad(button: JoyButton) -> void:
	for down: bool in [true, false]:
		var event := InputEventJoypadButton.new()
		event.button_index = button
		event.pressed = down
		_send(event)
		await wait_process_frames(2)


func _find(text: String) -> Button:
	for button: Button in _phase.between.find_children("*", "Button", true, false):
		if button.text.contains(text) and button.is_visible_in_tree():
			return button
	return null


func _place(text: String) -> Vector2:
	var button := _find(text)
	return get_viewport().get_screen_transform() * button.get_global_rect().get_center()


func _click(text: String) -> void:
	var at := _place(text)
	for down: bool in [true, false]:
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.position = at
		event.global_position = at
		event.pressed = down
		_send(event)
		await wait_process_frames(2)


func _finger(text: String) -> void:
	var at := _place(text)
	for down: bool in [true, false]:
		var event := InputEventScreenTouch.new()
		event.position = at
		event.pressed = down
		_send(event)
		await wait_process_frames(2)


func test_a_run_ends_pays_out_and_the_next_one_starts_fresh() -> void:
	var clock := _phase.clock
	var old := _phase.water.pockets()[0].global_position
	_phase.hoarder.global_position = Vector3(20, -20, 0)
	await _end_run(30.0)
	assert_false(clock.is_running())
	assert_true(_phase.between.visible)
	assert_eq(_phase.shop.currency, 30.0)
	assert_eq(clock.life_total, 30.0)
	assert_false(_phase.ping())
	assert_false(_phase.dash())
	var place := _phase.hunter.global_position
	await wait_seconds(0.5)
	assert_eq(_phase.hunter.global_position, place, "everything stands still")
	assert_eq(_phase.shop.currency, 30.0, "paid once")

	_phase.start_run()
	await wait_physics_frames(3)
	assert_true(clock.is_running())
	assert_false(_phase.between.visible)
	assert_lt(_phase.hoarder.global_position.distance_to(HoarderWorld.START), 1.0)
	assert_eq(_phase.water.pockets().size(), _phase.tuning.pocket_count)
	assert_ne(_phase.water.pockets()[0].global_position, old)
	assert_eq(clock.found, 0.0)
	assert_gt(clock.energy_share(), 0.99)
	assert_eq(_phase.shop.currency, 30.0)
	assert_true(_phase.ping())


func test_upgrades_are_bought_between_runs_only_and_last() -> void:
	_phase.shop.earn(100.0)
	assert_false(_phase.buy_upgrade(0), "not during a run")
	var normal := _phase.stats.ping_reach()
	await _end_run(0.0)
	_phase.offer.defs[0] = _phase.shop.defs[0]
	var index := 0
	assert_true(_phase.buy_upgrade(index))
	assert_false(_phase.buy_upgrade(index), "one level each visit")
	for _run: int in 2:
		_phase.start_run()
		await wait_physics_frames(3)
		assert_gt(_phase.stats.ping_reach(), normal)
		await _end_run(0.0)


func test_water_lands_clear_of_rock_on_later_runs() -> void:
	for _run: int in 3:
		await _end_run(0.0)
		_phase.start_run()
		await wait_physics_frames(3)
		for pocket: WaterPocket in _phase.water.pockets():
			var query := PhysicsShapeQueryParameters3D.new()
			var ball := SphereShape3D.new()
			ball.radius = WaterPocket.RADIUS
			query.shape = ball
			query.transform = Transform3D(Basis.IDENTITY, pocket.global_position)
			query.collision_mask = Layers.ROCK
			var space := _phase.get_world_3d().direct_space_state
			assert_true(space.intersect_shape(query, 1).is_empty())


func test_a_press_as_the_run_ends_does_nothing() -> void:
	await _end_run(100.0)
	await _key(KEY_SPACE)
	await _pad(JOY_BUTTON_A)
	assert_eq(_phase.shop.currency, 100.0)
	assert_false(_phase.clock.is_running())


func test_keyboard_buys_and_starts_the_next_run() -> void:
	await _end_run(100.0)
	await _wait_for_screen()
	await _key(KEY_ENTER)
	assert_lt(_phase.shop.currency, 100.0)
	assert_false(_phase.clock.is_running())
	await _key(KEY_DOWN)
	await _key(KEY_SPACE)
	assert_true(_phase.clock.is_running())
	assert_eq(_phase.field.ping_count(), 0, "the same press does not ping")


func test_controller_buys_and_starts_the_next_run() -> void:
	await _end_run(100.0)
	await _wait_for_screen()
	await _pad(JOY_BUTTON_DPAD_RIGHT)
	for index: int in [1, 2]:
		await _pad(JOY_BUTTON_A)
		assert_true(_phase.offer.is_bought(index), "and the next one is chosen after it")
	await _pad(JOY_BUTTON_DPAD_DOWN)
	assert_eq(get_viewport().gui_get_focus_owner(), _find("Start"))
	await _pad(JOY_BUTTON_A)
	assert_true(_phase.clock.is_running())
	assert_eq(_phase.field.ping_count(), 0)


func test_mouse_buys_and_starts_the_next_run() -> void:
	await _end_run(100.0)
	assert_eq(Input.mouse_mode, Input.MOUSE_MODE_VISIBLE)
	await _wait_for_screen()
	await _click(_phase.offer.defs[2].title)
	assert_true(_phase.offer.is_bought(2))
	await _click("Start")
	assert_true(_phase.clock.is_running())


func test_touch_buys_and_starts_the_next_run() -> void:
	await _end_run(100.0)
	await _wait_for_screen()
	await _finger(_phase.offer.defs[0].title)
	await wait_process_frames(3)
	assert_true(_phase.touch.visible, "the phone layout is on")
	if not _phase.offer.is_bought(0):
		await _finger(_phase.offer.defs[0].title)
	assert_true(_phase.offer.is_bought(0))
	await _finger("Start")
	assert_true(_phase.clock.is_running())
	assert_eq(_phase.field.ping_count(), 0)


func test_without_water_the_next_run_can_still_start() -> void:
	await _end_run(0.0)
	await _wait_for_screen()
	await _key(KEY_ENTER)
	assert_true(_phase.clock.is_running())


func test_other_upgrades_can_be_asked_for_once() -> void:
	await _end_run(0.0)
	await _wait_for_screen()
	var before := _phase.offer.defs.duplicate()
	await _click("others")
	assert_ne(_phase.offer.defs, before)
	assert_null(_find("others"))


func _give(id: StringName, levels: int) -> void:
	for def: UpgradeDef in _phase.shop.defs:
		if def.id == id:
			for _level: int in levels:
				_phase.shop.earn(_phase.shop.cost(def))
				_phase.shop.buy(def)


func test_toughness_absorbs_catches_and_comes_back_each_run() -> void:
	_give(HoarderStats.TOUGHER, 1)
	await _end_run(0.0)
	_phase.start_run()
	_phase.hunter.set_physics_process(false)
	_phase.clock.found = 40.0
	_phase.hunter.caught_hoarder.emit(_phase.hunter)
	assert_eq(_phase.clock.found, 40.0)
	assert_string_contains(_phase.hud.message(), "tough")
	_phase.hunter.caught_hoarder.emit(_phase.hunter)
	assert_eq(_phase.clock.found, 20.0)
	await _end_run(0.0)
	_phase.start_run()
	assert_eq(_phase.clock.hits_left, 1)


func _shining(near: Node3D) -> bool:
	return near.find_children("*", "Halo", true, false).any(
		func(halo: Halo) -> bool: return halo.visible
	)


func test_only_the_upgrade_makes_water_glow_and_hunters_have_their_own_switch() -> void:
	_phase.hunter.set_physics_process(false)
	var pocket := _phase.water.pockets()[0]
	_phase.hoarder.global_position = pocket.global_position + Vector3(0, 0, 8)
	await wait_physics_frames(3)
	assert_false(_shining(pocket))
	_give(HoarderStats.GLOW, 1)
	await wait_physics_frames(3)
	assert_true(_shining(pocket))
	_phase.hunter.global_position = _phase.hoarder.global_position + Vector3(0, 0, 10)
	_phase.hunter.set_physics_process(true)
	await wait_physics_frames(3)
	assert_false(_shining(_phase.hunter))
	_phase.panel.toggle(&"glow_hunters")
	await wait_physics_frames(3)
	assert_true(_shining(_phase.hunter))
