class_name TouchControls
extends CanvasLayer
## On-screen sticks and buttons for phones. They send the same input actions as a controller.
## The left thumb burrows and the right thumb steers. The heading holds while the right thumb
## leaves its stick, so the abilities sit there.

## Everything on screen is drawn this much larger, because a phone is small.
const SCALE := 1.5
## Phones have far more dots than they can light in time.
const PHONE_SHARPNESS := 0.6
const STICK_SIZE := 130.0
const STICK_AREA := Vector2(250, 200)
## The left stick only goes up. The other ways need an action that does nothing.
const UNUSED := &"touch_unused"

## Middle of the tuning button. The hoarder has text in the corner.
var tuning_place := Vector2(340, 42)

var _panel: TuningPanel
var _burrow := VirtualJoystick.new()
var _steer := VirtualJoystick.new()
var _play := Node2D.new()
var _ping := TouchButton.new()
var _dash := TouchButton.new()
var _listen := TouchButton.new()
var _tuning := TouchButton.new()
var _turn_phone := Label.new()
var _sticks_shown := true
var _playing := true


func _init() -> void:
	# Above the screen between runs, so it can ask for the phone to be turned there too.
	layer = 4
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()


## [param names] are for the ping, dash and listen buttons. One without a name is left out.
func setup(panel: TuningPanel, names: Array[String] = ["Ping", "Dash", "Listen"]) -> void:
	_panel = panel
	if not InputMap.has_action(UNUSED):
		InputMap.add_action(UNUSED)
	_add_stick(_burrow, [UNUSED, UNUSED, &"thrust", UNUSED])
	_add_stick(_steer, [&"steer_left", &"steer_right", &"steer_up", &"steer_down"])
	add_child(_play)
	_add_button(_play, _ping, &"ping", Vector2(92, 92), "Ping")
	_add_button(_play, _dash, &"dash", Vector2(78, 78), "Dash")
	_add_button(_play, _listen, &"listen", Vector2(78, 78), "Listen")
	var buttons: Array[TouchButton] = [_ping, _dash, _listen]
	for index: int in buttons.size():
		buttons[index].set_text(names[index])
		buttons[index].visible = names[index] != ""
	_add_button(self, _tuning, &"tuning", Vector2(92, 63), "Tuning")
	_turn_phone.text = "Turn your phone sideways"
	_turn_phone.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	_turn_phone.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_turn_phone.add_theme_font_size_override(&"font_size", 40)
	add_child(_turn_phone)
	panel.visibility_changed.connect(_lay_out)
	get_viewport().size_changed.connect(_lay_out)
	_lay_out()


func show_for_touch(touching: bool) -> void:
	visible = touching
	var window := get_window()
	window.content_scale_factor = SCALE if touching else 1.0
	window.scaling_3d_scale = PHONE_SHARPNESS if touching and PlayerInput.is_phone() else 1.0
	_panel.fit_height()
	_lay_out()


## Off between runs, where the screen has its own buttons.
func set_playing(playing: bool) -> void:
	_playing = playing
	_lay_out()


func _exit_tree() -> void:
	get_window().content_scale_factor = 1.0
	get_window().scaling_3d_scale = 1.0


func _lay_out() -> void:
	var screen := get_viewport().get_visible_rect().size
	var upright := screen.y > screen.x
	_turn_phone.visible = upright
	_play.visible = visible and _playing and not upright and not _panel.visible
	_tuning.visible = visible and _playing and not upright
	_show_sticks(_play.visible)
	_burrow.position = Vector2(0, screen.y - STICK_AREA.y)
	_steer.position = screen - STICK_AREA
	_ping.position = screen + Vector2(-305, -62)
	_dash.position = screen + Vector2(-300, -160)
	_listen.position = screen + Vector2(-210, -275)
	_tuning.position = tuning_place


## A stick hidden under a thumb would stay pushed, and only a new size makes it let go.
func _show_sticks(shown: bool) -> void:
	if shown == _sticks_shown:
		return
	_sticks_shown = shown
	for stick: VirtualJoystick in [_burrow, _steer]:
		stick.visible = shown
		stick.joystick_size = STICK_SIZE + 1.0
		stick.joystick_size = STICK_SIZE


func _add_stick(stick: VirtualJoystick, actions: Array[StringName]) -> void:
	stick.action_left = actions[0]
	stick.action_right = actions[1]
	stick.action_up = actions[2]
	stick.action_down = actions[3]
	stick.joystick_mode = VirtualJoystick.JOYSTICK_DYNAMIC
	stick.joystick_size = STICK_SIZE
	stick.tip_size = STICK_SIZE * 0.45
	stick.size = STICK_AREA
	stick.initial_offset_ratio = Vector2(0.5, 0.6)
	add_child(stick)


func _add_button(
	parent: Node, button: TouchButton, action: StringName, size: Vector2, text: String
) -> void:
	button.setup(action, size, text)
	parent.add_child(button)
