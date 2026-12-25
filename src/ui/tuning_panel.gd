class_name TuningPanel
extends CanvasLayer
## Live sliders for the questions that only playing can answer. Changes apply at once and the
## game keeps running. "Copy values" gives text to paste into a Backlog card.

const LONGEST_FADE := 31.0
## Property, label, lowest, highest, step.
const SLIDERS: Array[Array] = [
	[&"echo_fade", "Echo fade (seconds)", 1.0, LONGEST_FADE, 0.5],
	[&"hearing_range", "Hearing range (metres)", 8.0, 90.0, 1.0],
	[&"ambient_brightness", "Ambient brightness", 0.0, 0.3, 0.005],
	[&"camera_distance", "Camera distance (metres)", 2.5, 20.0, 0.5],
	[&"burrow_speed", "Burrow speed (metres per second)", 3.0, 25.0, 0.5],
	[&"stick_turn_rate", "Stick turn speed (degrees per second)", 40.0, 165.0, 5.0],
	[&"mouse_sensitivity", "Mouse and trackpad speed", 0.02, 0.5, 0.01],
]

var _tuning: HoarderTuning
var _defaults: HoarderTuning
var _sliders: Dictionary[StringName, HSlider] = {}
var _values: Dictionary[StringName, Label] = {}
var _status := Label.new()
var _copy := Button.new()
var _invert := Button.new()
## Everything the D-pad can reach, top to bottom.
var _entries: Array[Control] = []
var _selected := 0


func setup(tuning: HoarderTuning) -> void:
	_tuning = tuning
	_defaults = tuning.duplicate() as HoarderTuning
	var panel := PanelContainer.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	panel.offset_right = -20
	panel.offset_top = 20
	add_child(panel)
	var rows := VBoxContainer.new()
	rows.custom_minimum_size.x = 380
	panel.add_child(rows)
	rows.add_child(_status)
	for spec: Array in SLIDERS:
		_add_slider(rows, spec)
	_add_button(rows, _invert, toggle_invert)
	_add_button(rows, _copy, copy_values)
	var reset_button := Button.new()
	reset_button.text = "Reset to defaults"
	_add_button(rows, reset_button, reset)
	visibility_changed.connect(_refresh_buttons)
	_refresh_buttons()
	move_selection(0)
	hide()


func _process(_delta: float) -> void:
	if visible:
		_status.text = (
			"Build %s   %d frames per second"
			% [BuildInfo.version(), roundi(Engine.get_frames_per_second())]
		)


## All current values as text, changed ones marked with their default.
func values_as_text() -> String:
	var lines: Array[String] = ["Surus tuning, build %s" % BuildInfo.version()]
	for spec: Array in SLIDERS:
		var property: StringName = spec[0]
		var value: float = _tuning.get(property)
		var line := "%s = %s" % [property, snappedf(value, 0.001)]
		if not is_equal_approx(value, _defaults.get(property) as float):
			line += "  (default %s)" % snappedf(_defaults.get(property) as float, 0.001)
		lines.append(line)
	lines.append("invert_pitch = %s" % _tuning.invert_pitch)
	for device: int in Input.get_connected_joypads():
		lines.append("controller = %s" % Input.get_joy_name(device))
	lines.append("echo_fade 0 means never. Upgrades are not included.")
	return "\n".join(lines)


func copy_values() -> void:
	DisplayServer.clipboard_set(values_as_text())
	_copy.text = "Copied"


func toggle_invert() -> void:
	_tuning.invert_pitch = not _tuning.invert_pitch
	_refresh_buttons()


## Moves the D-pad highlight by [param step] rows, wrapping round at the ends.
func move_selection(step: int) -> void:
	_selected = wrapi(_selected + step, 0, _entries.size())
	for index: int in _entries.size():
		var chosen := index == _selected
		_entries[index].modulate = Palette.SURFACE if chosen else Color(1, 1, 1, 0.7)
	for property: StringName in _sliders:
		var active := _sliders[property] == _entries[_selected]
		_values[property].modulate = Palette.SURFACE if active else Color.WHITE


func is_slider_selected() -> bool:
	return _entries[_selected] is HSlider


## Moves the highlighted slider, or presses the highlighted button.
func nudge(direction: int) -> void:
	var bar := _entries[_selected] as HSlider
	if bar != null:
		bar.value += direction * maxf(bar.step, (bar.max_value - bar.min_value) / 40.0)
		return
	(_entries[_selected] as Button).pressed.emit()


func reset() -> void:
	for property: StringName in _sliders:
		var value: float = _defaults.get(property)
		_sliders[property].value = _to_slider(property, value)
	_tuning.invert_pitch = _defaults.invert_pitch
	_refresh_buttons()


func slider(property: StringName) -> HSlider:
	return _sliders[property]


func _add_slider(rows: VBoxContainer, spec: Array) -> void:
	var property: StringName = spec[0]
	var label := Label.new()
	label.add_theme_font_size_override(&"font_size", 14)
	rows.add_child(label)
	_values[property] = label
	var bar := HSlider.new()
	bar.min_value = spec[2]
	bar.max_value = spec[3]
	bar.step = spec[4]
	bar.focus_mode = Control.FOCUS_NONE
	rows.add_child(bar)
	_sliders[property] = bar
	_entries.append(bar)
	bar.value = _to_slider(property, _tuning.get(property) as float)
	_apply(bar.value, property, spec[1] as String)
	bar.value_changed.connect(_apply.bind(property, spec[1] as String))


func _apply(value: float, property: StringName, title: String) -> void:
	var never := property == &"echo_fade" and value >= LONGEST_FADE
	_tuning.set(property, HoarderStats.NEVER if never else value)
	_values[property].text = "%s: %s" % [title, "never" if never else str(snappedf(value, 0.001))]


func _to_slider(property: StringName, value: float) -> float:
	if property == &"echo_fade" and value <= HoarderStats.NEVER:
		return LONGEST_FADE
	return value


func _add_button(rows: VBoxContainer, button: Button, action: Callable) -> void:
	button.focus_mode = Control.FOCUS_NONE
	button.pressed.connect(action)
	rows.add_child(button)
	_entries.append(button)


func _refresh_buttons() -> void:
	_copy.text = "Copy values"
	_invert.text = "Up and down: %s" % ("inverted" if _tuning.invert_pitch else "normal")
