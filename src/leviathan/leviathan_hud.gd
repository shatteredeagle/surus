class_name LeviathanHud
extends CanvasLayer
## Energy, controls, and the screen at the end of a life.

signal again_asked
signal leave_asked

## Presses are ignored this long, so that a held button does not skip the screen.
const GUARD := 0.7
## The bar marks the energy that hunger takes in this many seconds.
const LOOK_AHEAD := 10.0

var _energy := EnergyBar.new()
var _hint := Label.new()
var _message := Label.new()
var _message_left := 0.0
var _over := ColorRect.new()
var _story := Label.new()
var _again := Button.new()
var _leave := Button.new()
var _guard := 0.0


func _init() -> void:
	layer = 3
	process_mode = Node.PROCESS_MODE_ALWAYS


func setup() -> void:
	add_child(_energy)
	_energy.setup()
	_hint.modulate = HoarderHud.DIM
	_hint.add_theme_font_size_override(&"font_size", 13)
	_hint.set_anchors_and_offsets_preset(
		Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 24
	)
	_hint.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_hint.grow_vertical = Control.GROW_DIRECTION_BEGIN
	add_child(_hint)
	_message.add_theme_font_size_override(&"font_size", 22)
	_message.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_message.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_message.position.y = 90
	add_child(_message)
	for label: Label in [_hint, _message]:
		HoarderHud.outline(label)
	_build_over()


## A larger body has a longer bar.
func show_energy(hunger: HungerClock, speed_share: float) -> void:
	_energy.show_room(hunger.reserve() / hunger.full_at_start())
	_energy.show_loss(hunger.drain_rate(speed_share) * LOOK_AHEAD / maxf(hunger.reserve(), 0.01))
	_energy.show_title("Energy" if hunger.size < 1.05 else "Energy   size %.1f" % hunger.size)
	if _energy.show_share(hunger.share(), hunger.seconds):
		say("Starving")


func say(text: String) -> void:
	_message.text = text
	_message_left = 2.5


func show_hint(text: String, shown: bool = true) -> void:
	_hint.text = text
	_hint.visible = shown


func hint_text() -> String:
	return _hint.text


## Shows how the life went.
func end(seconds: float, eaten: int, size: float) -> void:
	var whole := roundi(seconds)
	_story.text = (
		"You starved after %d:%02d, having eaten %d motes. Size %.1f."
		% [whole / 60, whole % 60, eaten, size]
	)
	_over.show()
	_guard = GUARD
	_again.grab_focus()


func start() -> void:
	_over.hide()


func is_over() -> bool:
	return _over.visible


func _process(delta: float) -> void:
	_guard -= delta
	_message_left -= delta
	_message.modulate.a = clampf(_message_left, 0.0, 1.0)


func _build_over() -> void:
	_over.color = Color(0, 0, 0, 0.75)
	_over.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_over.hide()
	add_child(_over)
	var middle := CenterContainer.new()
	middle.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_over.add_child(middle)
	var rows := VBoxContainer.new()
	rows.add_theme_constant_override(&"separation", 16)
	middle.add_child(rows)
	_story.add_theme_font_size_override(&"font_size", 22)
	rows.add_child(_story)
	for part: Array in [
		[_again, "Live again", again_asked], [_leave, "Choose another creature", leave_asked]
	]:
		var button: Button = part[0]
		button.text = part[1]
		button.custom_minimum_size = Vector2(300, 56)
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		button.pressed.connect(_press.bind(part[2] as Signal))
		rows.add_child(button)


func _press(asked: Signal) -> void:
	if _guard <= 0.0:
		asked.emit()
