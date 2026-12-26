extends GutTest
## Sends real device events through the engine, so a broken input map cannot pass.

## The on and off switches and the one for all of them come before the sliders.
const SWITCH_ROWS := 9

var _phase: HoarderPhase


func before_each() -> void:
	var scene := load("res://src/hoarder/hoarder_phase.tscn") as PackedScene
	_phase = scene.instantiate() as HoarderPhase
	add_child_autofree(_phase)
	await wait_physics_frames(3)


func after_each() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _key(code: Key, pressed: bool) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.keycode = code
	event.pressed = pressed
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func _button(button: JoyButton, pressed: bool) -> void:
	var event := InputEventJoypadButton.new()
	event.button_index = button
	event.pressed = pressed
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func _axis(axis: JoyAxis, value: float) -> void:
	var event := InputEventJoypadMotion.new()
	event.axis = axis
	event.axis_value = value
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func test_keyboard_burrows_turns_pings_and_listens() -> void:
	_key(KEY_W, true)
	_key(KEY_D, true)
	_key(KEY_SPACE, true)
	await wait_physics_frames(20)
	_key(KEY_W, false)
	_key(KEY_D, false)
	_key(KEY_SPACE, false)
	assert_gt(_phase.hoarder.velocity.length(), 1.0)
	assert_gt(_phase.hoarder.heading.x, 0.1, "D turns right")
	assert_eq(_phase.field.ping_count(), 1)
	_key(KEY_L, true)
	await wait_physics_frames(3)
	_key(KEY_L, false)
	assert_eq(_phase.field.mode, EchoField.Mode.LISTEN)


func test_keyboard_buys_and_opens_tuning() -> void:
	_phase.shop.earn(50.0)
	_key(KEY_3, true)
	_key(KEY_TAB, true)
	await wait_physics_frames(3)
	_key(KEY_3, false)
	_key(KEY_TAB, false)
	assert_eq(_phase.shop.owned(&"burrow_faster"), 1)
	assert_true(_phase.panel.visible)


func test_gamepad_burrows_climbs_and_pings() -> void:
	_axis(JOY_AXIS_TRIGGER_RIGHT, 1.0)
	_axis(JOY_AXIS_LEFT_Y, -1.0)
	_button(JOY_BUTTON_A, true)
	await wait_physics_frames(20)
	_axis(JOY_AXIS_TRIGGER_RIGHT, 0.0)
	_axis(JOY_AXIS_LEFT_Y, 0.0)
	_button(JOY_BUTTON_A, false)
	assert_gt(_phase.hoarder.velocity.length(), 1.0)
	assert_gt(_phase.hoarder.heading.y, 0.1, "stick up climbs")
	assert_eq(_phase.field.ping_count(), 1)


func _tap(button: JoyButton) -> void:
	_button(button, true)
	await wait_physics_frames(3)
	_button(button, false)
	await wait_physics_frames(2)


func test_controller_listens_buys_and_works_the_tuning_panel() -> void:
	_phase.shop.earn(50.0)
	await _tap(JOY_BUTTON_DPAD_RIGHT)
	assert_eq(_phase.shop.owned(&"burrow_faster"), 1)
	await _tap(JOY_BUTTON_Y)
	assert_eq(_phase.field.mode, EchoField.Mode.LISTEN)

	await _tap(JOY_BUTTON_BACK)
	assert_true(_phase.panel.visible)
	await _tap(JOY_BUTTON_DPAD_RIGHT)
	assert_false(_phase.hazard_tuning.ringing_on, "first row is a switch")
	await _tap(JOY_BUTTON_DPAD_RIGHT)
	assert_true(_phase.hazard_tuning.ringing_on)
	_phase.panel.move_selection(SWITCH_ROWS)
	var fade := _phase.tuning.echo_fade
	await _tap(JOY_BUTTON_DPAD_RIGHT)
	assert_gt(_phase.tuning.echo_fade, fade, "first slider moved")
	assert_eq(_phase.shop.owned(&"burrow_faster"), 1, "and nothing was bought")
	var hearing := _phase.tuning.hearing_range
	await _tap(JOY_BUTTON_DPAD_DOWN)
	await _tap(JOY_BUTTON_DPAD_LEFT)
	assert_lt(_phase.tuning.hearing_range, hearing)

	await _tap(JOY_BUTTON_DPAD_UP)
	_phase.panel.move_selection(-SWITCH_ROWS)
	await _tap(JOY_BUTTON_DPAD_UP)
	await _tap(JOY_BUTTON_DPAD_RIGHT)
	assert_eq(_phase.tuning.echo_fade, fade, "last row resets everything")


func test_holding_the_dpad_keeps_moving_a_slider() -> void:
	await _tap(JOY_BUTTON_BACK)
	_phase.panel.move_selection(SWITCH_ROWS)
	var fade := _phase.tuning.echo_fade
	await _tap(JOY_BUTTON_DPAD_RIGHT)
	var one_press := _phase.tuning.echo_fade - fade
	_button(JOY_BUTTON_DPAD_RIGHT, true)
	await wait_seconds(1.0)
	_button(JOY_BUTTON_DPAD_RIGHT, false)
	assert_gt(_phase.tuning.echo_fade - fade, one_press * 4.0)


func test_inverting_swaps_up_and_down() -> void:
	_phase.panel.toggle_invert()
	_axis(JOY_AXIS_LEFT_Y, -1.0)
	await wait_physics_frames(20)
	_axis(JOY_AXIS_LEFT_Y, 0.0)
	assert_lt(_phase.hoarder.heading.y, -0.1)


func test_right_stick_and_shoulder_also_work() -> void:
	_axis(JOY_AXIS_RIGHT_X, 1.0)
	_button(JOY_BUTTON_RIGHT_SHOULDER, true)
	await wait_physics_frames(20)
	_axis(JOY_AXIS_RIGHT_X, 0.0)
	_button(JOY_BUTTON_RIGHT_SHOULDER, false)
	assert_gt(_phase.hoarder.heading.x, 0.1)
	assert_eq(_phase.field.ping_count(), 1)


func test_no_controller_button_can_free_the_mouse_or_quit() -> void:
	for event: InputEvent in InputMap.action_get_events(&"release_mouse"):
		assert_true(event is InputEventKey, "Escape only")


func test_hints_follow_the_device_in_use() -> void:
	assert_string_contains(_phase.hud.controls_text(), "Space ping")
	_axis(JOY_AXIS_LEFT_X, 0.25)
	await wait_physics_frames(2)
	assert_string_contains(_phase.hud.controls_text(), "Space ping", "stick drift is ignored")
	_axis(JOY_AXIS_LEFT_X, 0.0)
	await _tap(JOY_BUTTON_X)
	assert_string_contains(_phase.hud.controls_text(), "Stick steer")
	_key(KEY_F5, true)
	_key(KEY_F5, false)
	await wait_physics_frames(2)
	assert_string_contains(_phase.hud.controls_text(), "Space ping")
