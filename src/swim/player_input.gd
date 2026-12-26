class_name PlayerInput
extends Node
## Turns keyboard, mouse, gamepad and touch into controls for a creature.

signal ping_pressed
signal dash_pressed
signal listen_pressed
signal tuning_pressed
## Sent when the player picks up another device. The name is empty unless it is a controller.
signal device_changed(device: Device, pad_name: String)

enum Device { KEYBOARD, PAD, TOUCH }

## A resting stick drifts a little, so only a real push counts as using the controller.
const PICKED_UP := 0.5
const NUDGE_REPEAT_SECONDS := 0.12
const TOUCH_ECHO_MSEC := 1000

## Off between runs. It then only notices which device is in use.
var active := true

var _swimmer: Swimmer
var _tuning: SwimTuning
var _panel: TuningPanel
var _device := Device.KEYBOARD
var _until_nudge := 0.0
var _fingers: Dictionary[int, bool] = {}
var _touched_msec := -TOUCH_ECHO_MSEC


func _init() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func setup(swimmer: Swimmer, tuning: SwimTuning, panel: TuningPanel) -> void:
	_swimmer = swimmer
	_tuning = tuning
	_panel = panel
	if is_phone():
		_pick_up(Device.TOUCH)
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


static func is_phone() -> bool:
	return OS.has_feature("web_android") or OS.has_feature("web_ios") or OS.has_feature("mobile")


func is_touching() -> bool:
	return _device == Device.TOUCH


func _process(delta: float) -> void:
	if not active:
		return
	var controls := _swimmer.controls
	controls.thrust = Input.get_action_strength(&"thrust")
	var stick := StickResponse.shape(
		Input.get_vector(&"steer_left", &"steer_right", &"steer_down", &"steer_up"),
		_tuning.stick_curve
	)
	var step := deg_to_rad(_tuning.stick_turn_rate) * delta
	controls.yaw -= stick.x * step
	controls.pitch += stick.y * step * _pitch_sign()
	_repeat_nudge(delta)


func _input(event: InputEvent) -> void:
	_follow_fingers(event)
	var axis := event as InputEventJoypadMotion
	if event is InputEventJoypadButton or (axis != null and absf(axis.axis_value) > PICKED_UP):
		var pad_name := Input.get_joy_name(event.device)
		_pick_up(Device.PAD, pad_name if pad_name != "" else "Controller")
	elif event is InputEventScreenTouch:
		_pick_up(Device.TOUCH)
	elif event is InputEventKey or (event is InputEventMouse and not _is_from_touch(event)):
		_pick_up(Device.KEYBOARD)


func _pick_up(device: Device, pad_name: String = "") -> void:
	if device == _device:
		return
	_device = device
	if device == Device.TOUCH:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	device_changed.emit(device, pad_name)


func _follow_fingers(event: InputEvent) -> void:
	var touch := event as InputEventScreenTouch
	if touch == null:
		return
	_touched_msec = Time.get_ticks_msec()
	if touch.pressed:
		_fingers[touch.index] = true
	else:
		_fingers.erase(touch.index)


## Godot also makes mouse events out of touches, which menus need and the game must ignore.
## In a browser they do not always carry its mark, so any mouse event while a finger is down,
## or just after, counts as one.
func _is_from_touch(event: InputEvent) -> bool:
	if not event is InputEventMouse:
		return false
	var just_now := Time.get_ticks_msec() - _touched_msec < TOUCH_ECHO_MSEC
	return event.device == InputEvent.DEVICE_ID_EMULATION or not _fingers.is_empty() or just_now


func _unhandled_input(event: InputEvent) -> void:
	if not active or _is_from_touch(event):
		return
	var motion := event as InputEventMouseMotion
	if motion != null and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var turn := motion.screen_relative * deg_to_rad(_tuning.mouse_sensitivity)
		_swimmer.controls.yaw -= turn.x
		_swimmer.controls.pitch -= turn.y * _pitch_sign()
	elif event is InputEventMouseButton and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		# The click that returns to the game only returns to the game.
		if event.is_pressed():
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event.is_action_pressed(&"ping"):
		ping_pressed.emit()
	elif event.is_action_pressed(&"dash"):
		dash_pressed.emit()
	elif event.is_action_pressed(&"listen"):
		listen_pressed.emit()
	elif event.is_action_pressed(&"tuning"):
		tuning_pressed.emit()
	elif event.is_action_pressed(&"release_mouse"):
		# Escape only. Godot's own cancel action includes a controller button, which would
		# let a stray press quit the game.
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		elif not OS.has_feature("web"):
			# In a browser, quitting would leave a frozen page. Closing the tab is enough.
			get_tree().quit()
	elif event is InputEventJoypadButton and _panel.visible:
		_steer_panel(event)


## While the panel is open the D-pad works it.
func _steer_panel(event: InputEvent) -> void:
	if event.is_action_pressed(&"panel_up"):
		_panel.move_selection(-1)
	elif event.is_action_pressed(&"panel_down"):
		_panel.move_selection(1)
	elif event.is_action_pressed(&"panel_left"):
		_until_nudge = NUDGE_REPEAT_SECONDS * 3.0
		_panel.nudge(-1)
	elif event.is_action_pressed(&"panel_right"):
		_until_nudge = NUDGE_REPEAT_SECONDS * 3.0
		_panel.nudge(1)


## Holding left or right keeps moving a slider, as it does in any menu.
func _repeat_nudge(delta: float) -> void:
	var direction := roundi(Input.get_axis(&"panel_left", &"panel_right"))
	if not _panel.visible or direction == 0 or not _panel.is_slider_selected():
		return
	_until_nudge -= delta
	if _until_nudge <= 0.0:
		_until_nudge = NUDGE_REPEAT_SECONDS
		_panel.nudge(direction)


func _pitch_sign() -> float:
	return -1.0 if _tuning.invert_pitch else 1.0
