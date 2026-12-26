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
	[&"investigate_speed", "Hunter: slowest chase", 3.0, 15.0, 0.5],
	[&"chase_fastest", "Hunter: fastest chase", 5.0, 25.0, 0.5],
	[&"noise_fade", "Hunter: noise forgotten (seconds)", 1.0, 20.0, 0.5],
	[&"noise_curve", "Hunter: noise curve (1 is even)", 0.4, 3.0, 0.1],
	[&"rest_after", "Hunter: quiet until dark (seconds)", 2.0, 30.0, 1.0],
	[&"rest_show_range", "Hunter: seen in the dark (metres)", 1.0, 15.0, 0.5],
	[&"rest_faintness", "Hunter: brightness at rest", 0.0, 1.0, 0.05],
	[&"burrow_quiet_share", "Burrowing: silent below this speed", 0.1, 0.95, 0.05],
	[&"burrow_loudness", "Burrowing: loudness", 0.0, 1.0, 0.05],
	[&"burrow_reach", "Burrowing: heard within (metres)", 5.0, 50.0, 1.0],
	[&"full_energy", "Run: energy at the start", 20.0, 300.0, 5.0],
	[&"drain_at_start", "Run: energy lost each second", 0.0, 3.0, 0.05],
	[&"drain_growth", "Run: loses faster each second by", 0.001, 0.05, 0.001],
	[&"energy_per_water", "Run: energy from each water", 0.0, 3.0, 0.05],
	[&"water_lost", "Caught: share of found water lost", 0.0, 1.0, 0.05],
	[&"glow_range", "Glow: seen within (metres)", 5.0, 80.0, 1.0],
	[&"glow_brightness", "Glow: brightness", 0.0, 1.5, 0.05],
	[&"dash_speed", "Dash: speed (times full speed)", 1.0, 5.0, 0.1],
	[&"dash_seconds", "Dash: length (seconds)", 0.1, 1.5, 0.05],
	[&"dash_wait", "Dash: wait (seconds)", 0.0, 10.0, 0.25],
	[&"dash_loudness", "Dash: loudness", 0.0, 1.0, 0.05],
	[&"ring_reach", "Ripples: reach (metres)", 2.0, 40.0, 1.0],
	[&"ring_fade", "Ripples: fade (seconds)", 0.2, 6.0, 0.1],
	[&"ring_brightness", "Ripples: brightness", 0.0, 2.0, 0.05],
	[&"dig_heard_farther", "Hunter: heard farther than seen", 1.0, 4.0, 0.1],
	[&"ringing_faintness", "Ringing sand: brightness", 0.0, 1.0, 0.05],
	[&"sand_brightness", "Clay, walls, currents: brightness", 0.0, 1.5, 0.05],
	[&"ringing_reach", "Ringing sand: heard within (metres)", 10.0, 140.0, 5.0],
	[&"wall_leak", "Sound walls: noise let through", 0.0, 1.0, 0.05],
	[&"clay_reach", "Clay: how far sound carries", 0.05, 1.0, 0.05],
	[&"clay_touch", "Clay: how near a hunter feels you", 0.1, 1.0, 0.05],
	[&"clay_speed", "Clay: your speed", 0.2, 1.0, 0.05],
	[&"current_speed", "Currents: speed", 5.0, 50.0, 1.0],
	[&"current_steering", "Currents: steering", 0.0, 1.5, 0.05],
	[&"grain_brightness", "Currents: streaming sand brightness", 0.0, 2.0, 0.1],
	[&"tunnel_loudness", "Tunnels: noise that breaks them", 0.1, 1.0, 0.05],
	[&"tunnel_closed", "Tunnels: closed for (seconds)", 3.0, 60.0, 1.0],
	[&"tunnel_creak_reach", "Tunnels: creak heard within (metres)", 0.0, 80.0, 2.0],
	[&"shelf_range", "Echo shelves: ping within (metres)", 3.0, 30.0, 1.0],
	[&"shelf_reach", "Echo shelves: heard within (metres)", 10.0, 140.0, 5.0],
]
## Property and label of everything that can be switched off.
const SWITCHES: Array[Array] = [
	[&"ringing_on", "Ringing sand"],
	[&"walls_on", "Sound walls"],
	[&"clay_on", "Clay sand"],
	[&"currents_on", "Currents"],
	[&"tunnels_on", "Loose tunnels"],
	[&"shelves_on", "Echo shelves"],
	[&"sereth_on", "Sereth ghosts"],
	[&"edges_on", "Coloured screen edge"],
]

## Switches that are not hazards, so "all" leaves them alone.
const EXTRAS: Array[Array] = [
	[&"glow_always", "Water glows without the upgrade"],
	[&"glow_hunters", "Hunters glow when water does"],
]

var _tuning: HoarderTuning
## Every tuning the panel edits, and an untouched copy of each.
var _sources: Array[Resource] = []
var _defaults: Array[Resource] = []
var _switches: Dictionary[StringName, Button] = {}
var _all := Button.new()
var _scroll := ScrollContainer.new()
var _sliders: Dictionary[StringName, HSlider] = {}
var _values: Dictionary[StringName, Label] = {}
var _status := Label.new()
var _copy := Button.new()
var _invert := Button.new()
## Everything the D-pad can reach, top to bottom.
var _entries: Array[Control] = []
var _selected := 0


func setup(sources: Array[Resource]) -> void:
	_sources = sources
	_tuning = sources[0] as HoarderTuning
	for source: Resource in sources:
		_defaults.append(source.duplicate())
	var panel := PanelContainer.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	panel.offset_right = -20
	panel.offset_top = 20
	add_child(panel)
	var rows := VBoxContainer.new()
	rows.custom_minimum_size.x = 380
	_scroll.custom_minimum_size = Vector2(400, 480)
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(_scroll)
	_scroll.add_child(rows)
	rows.add_child(_status)
	for spec: Array in SWITCHES:
		_switches[spec[0]] = Button.new()
		_add_button(rows, _switches[spec[0]], toggle.bind(spec[0]))
	_add_button(rows, _all, toggle_all)
	for spec: Array in EXTRAS:
		_switches[spec[0]] = Button.new()
		_add_button(rows, _switches[spec[0]], toggle.bind(spec[0]))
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


## Keeps the whole list on screen, however large things are drawn.
func fit_height() -> void:
	var room := get_viewport().get_visible_rect().size.y - 60.0
	_scroll.custom_minimum_size.y = minf(480.0, room)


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
		var value: float = _source(property).get(property)
		var line := "%s = %s" % [property, snappedf(value, 0.001)]
		if not is_equal_approx(value, _default(property)):
			line += "  (default %s)" % snappedf(_default(property), 0.001)
		lines.append(line)
	for spec: Array in SWITCHES + EXTRAS:
		lines.append("%s = %s" % [spec[0], is_on(spec[0] as StringName)])
	lines.append("invert_pitch = %s" % _tuning.invert_pitch)
	for device: int in Input.get_connected_joypads():
		lines.append("controller = %s" % Input.get_joy_name(device))
	lines.append("echo_fade 0 means never. Upgrades are not included.")
	return "\n".join(lines)


func copy_values() -> void:
	DisplayServer.clipboard_set(values_as_text())
	_copy.text = "Copied"


func is_on(property: StringName) -> bool:
	return _source(property).get(property)


func toggle(property: StringName) -> void:
	_source(property).set(property, not is_on(property))
	_refresh_buttons()


## Turns every hazard off, or all of them on if they are off already.
func toggle_all() -> void:
	var turn_on := not _any_on()
	for spec: Array in SWITCHES:
		_source(spec[0] as StringName).set(spec[0] as StringName, turn_on)
	_refresh_buttons()


func _any_on() -> bool:
	return SWITCHES.any(func(spec: Array) -> bool: return is_on(spec[0] as StringName))


func toggle_invert() -> void:
	_tuning.invert_pitch = not _tuning.invert_pitch
	_refresh_buttons()


## Moves the D-pad highlight by [param step] rows, wrapping round at the ends.
func move_selection(step: int) -> void:
	_selected = wrapi(_selected + step, 0, _entries.size())
	if visible:
		_scroll.ensure_control_visible(_entries[_selected])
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
		_sliders[property].value = _to_slider(property, _default(property))
	_tuning.invert_pitch = (_defaults[0] as HoarderTuning).invert_pitch
	for spec: Array in SWITCHES + EXTRAS:
		var switch: StringName = spec[0]
		_source(switch).set(switch, _defaults[_index_of(switch)].get(switch))
	_refresh_buttons()


func slider(property: StringName) -> HSlider:
	return _sliders[property]


## Which tuning holds this property.
func _index_of(property: StringName) -> int:
	for index: int in _sources.size():
		if property in _sources[index]:
			return index
	push_error("No tuning has %s" % property)
	return 0


func _source(property: StringName) -> Resource:
	return _sources[_index_of(property)]


func _default(property: StringName) -> float:
	return _defaults[_index_of(property)].get(property)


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
	# The wheel scrolls the panel and must not change a value on the way.
	bar.scrollable = false
	rows.add_child(bar)
	_sliders[property] = bar
	_entries.append(bar)
	bar.value = _to_slider(property, _default(property))
	_apply(bar.value, property, spec[1] as String)
	bar.value_changed.connect(_apply.bind(property, spec[1] as String))


func _apply(value: float, property: StringName, title: String) -> void:
	var never := property == &"echo_fade" and value >= LONGEST_FADE
	_source(property).set(property, HoarderStats.NEVER if never else value)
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
	for spec: Array in SWITCHES + EXTRAS:
		var state := "on" if is_on(spec[0] as StringName) else "off"
		_switches[spec[0]].text = "%s: %s" % [spec[1], state]
	_all.text = "Turn all hazards off" if _any_on() else "Turn all hazards on"
	_invert.text = "Up and down: %s" % ("inverted" if _tuning.invert_pitch else "normal")
