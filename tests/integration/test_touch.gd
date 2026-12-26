extends GutTest
## Plays with real touch events, sent through the engine as a phone would.

const LEFT := 0
const RIGHT := 1
const THIRD := 2

var _phase: HoarderPhase
## The test runner's own window lies over the right stick and would take its touches.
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
	for finger: int in 3:
		_touch(finger, Vector2.ZERO, false)
	await wait_physics_frames(2)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


## [param place] is in the game's own units, and events use the window's.
func _touch(finger: int, place: Vector2, down: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = finger
	event.position = get_viewport().get_screen_transform() * place
	event.pressed = down
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func _drag(finger: int, from: Vector2, to: Vector2) -> void:
	var event := InputEventScreenDrag.new()
	event.index = finger
	event.position = get_viewport().get_screen_transform() * to
	event.relative = to - from
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func _tap(place: Vector2) -> void:
	_touch(THIRD, place, true)
	await wait_physics_frames(3)
	_touch(THIRD, place, false)
	await wait_physics_frames(3)


func _wake() -> void:
	await _tap(Vector2(600, 300))


func _screen() -> Vector2:
	return get_viewport().get_visible_rect().size


func _button(action: StringName) -> Vector2:
	for button: TouchButton in _phase.touch.find_children("*", "TouchScreenButton", true, false):
		if button.action == action:
			return button.global_position
	fail_test("no button for %s" % action)
	return Vector2.ZERO


func test_controls_come_with_a_touch_and_go_with_another_device() -> void:
	assert_false(_phase.touch.visible)
	await _wake()
	assert_true(_phase.touch.visible)
	assert_eq(_phase.field.ping_count(), 0, "a touch is not a click")
	var key := InputEventKey.new()
	key.physical_keycode = KEY_W
	key.pressed = true
	Input.parse_input_event(key)
	Input.flush_buffered_events()
	await wait_physics_frames(2)
	assert_false(_phase.touch.visible)
	assert_eq(get_window().content_scale_factor, 1.0)
	key = key.duplicate() as InputEventKey
	key.pressed = false
	Input.parse_input_event(key)
	Input.flush_buffered_events()


func test_mouse_movement_during_a_touch_changes_nothing() -> void:
	await _wake()
	_touch(LEFT, Vector2(120, _screen().y - 90), true)
	await wait_physics_frames(2)
	var motion := InputEventMouseMotion.new()
	motion.relative = Vector2(5, 5)
	Input.parse_input_event(motion)
	Input.flush_buffered_events()
	await wait_physics_frames(2)
	assert_true(_phase.touch.visible)


func test_three_fingers_burrow_steer_and_ping_at_once() -> void:
	await _wake()
	var left := Vector2(120, _screen().y - 90)
	var right := _screen() - Vector2(120, 90)
	_touch(LEFT, left, true)
	_touch(RIGHT, right, true)
	await wait_physics_frames(2)
	_drag(LEFT, left, left + Vector2(0, -80))
	_drag(RIGHT, right, right + Vector2(80, 0))
	await wait_physics_frames(20)
	assert_almost_eq(_phase.hoarder.controls.thrust, 1.0, 0.01)
	assert_gt(_phase.hoarder.heading.x, 0.1, "turned right")
	await _tap(_button(&"ping"))
	assert_eq(_phase.field.ping_count(), 1)
	assert_almost_eq(_phase.hoarder.controls.thrust, 1.0, 0.01, "still burrowing")


func test_a_gentle_push_is_quiet_and_letting_go_stops() -> void:
	await _wake()
	var left := Vector2(120, _screen().y - 90)
	_touch(LEFT, left, true)
	await wait_physics_frames(2)
	_drag(LEFT, left, left + Vector2(0, -32))
	await wait_physics_frames(3)
	assert_between(_phase.hoarder.controls.thrust, 0.2, _phase.tuning.burrow_quiet_share)
	_touch(LEFT, left, false)
	await wait_physics_frames(3)
	assert_eq(_phase.hoarder.controls.thrust, 0.0)


func test_every_ability_and_upgrade_has_a_button() -> void:
	await _wake()
	_phase.shop.earn(200.0)
	for index: int in _phase.shop.defs.size():
		await _tap(_button(StringName("upgrade_%d" % (index + 1))))
		assert_eq(_phase.shop.owned(_phase.shop.defs[index].id), 1)
	await _tap(_button(&"dash"))
	assert_gt(_phase.hoarder.speed(), 1.0)
	await _tap(_button(&"listen"))
	assert_eq(_phase.field.mode, EchoField.Mode.LISTEN)


func test_tuning_opens_lets_go_of_the_sticks_and_closes() -> void:
	await _wake()
	var left := Vector2(120, _screen().y - 90)
	_touch(LEFT, left, true)
	await wait_physics_frames(2)
	_drag(LEFT, left, left + Vector2(0, -80))
	await wait_physics_frames(3)
	await _tap(_button(&"tuning"))
	assert_true(_phase.panel.visible)
	assert_eq(_phase.hoarder.controls.thrust, 0.0, "no thumb holds a hidden stick")
	await _tap(_button(&"tuning"))
	assert_false(_phase.panel.visible)
	assert_eq(Input.mouse_mode, Input.MOUSE_MODE_VISIBLE, "a phone has no mouse to catch")
