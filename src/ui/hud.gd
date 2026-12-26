class_name HoarderHud
extends CanvasLayer
## Energy, water, sense mode, owned upgrades and controls. It names the controls but never
## explains echoes, because the prototype has to show that on its own.

const DIM := Color(1, 1, 1, 0.45)
const BAR := Vector2(220, 16)
## Below this share the bar blinks.
const LOW := 0.2

var _shop: UpgradeShop
var _clock: RunClock
var _energy := ProgressBar.new()
var _energy_name := Label.new()
var _warned := false
var _water := Label.new()
var _mode := Label.new()
var _tough := Label.new()
var _upgrades: Array[Label] = []
var _upgrade_list := VBoxContainer.new()
var _message := Label.new()
var _controls := Label.new()
var _message_left := 0.0


func setup(shop: UpgradeShop, clock: RunClock) -> void:
	_shop = shop
	_clock = clock
	_add_energy()
	var top := VBoxContainer.new()
	top.position = Vector2(24, 18)
	add_child(top)
	_water.add_theme_font_size_override(&"font_size", 26)
	_water.modulate = Palette.WATER.lightened(0.35)
	top.add_child(_water)
	top.add_child(_mode)
	top.add_child(_tough)

	var list := _upgrade_list
	_pin(list, Control.PRESET_BOTTOM_LEFT)
	list.grow_vertical = Control.GROW_DIRECTION_BEGIN
	add_child(list)
	for _def: UpgradeDef in shop.defs:
		var label := Label.new()
		_upgrades.append(label)
		list.add_child(label)

	_controls.modulate = DIM
	_controls.add_theme_font_size_override(&"font_size", 13)
	_controls.set_anchors_and_offsets_preset(
		Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 24
	)
	_controls.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_controls.grow_vertical = Control.GROW_DIRECTION_BEGIN
	add_child(_controls)

	_message.add_theme_font_size_override(&"font_size", 22)
	_message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_message.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_message.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_message.position.y = 90
	add_child(_message)

	var labels: Array[Label] = [_water, _mode, _tough, _controls, _message, _energy_name]
	labels.append_array(_upgrades)
	for label: Label in labels:
		_add_outline(label)
	shop.changed.connect(_refresh)
	show_controls("")
	_refresh()
	show_mode(EchoField.Mode.SPEAK)


## A bar, so that it never looks like the water, which is a number.
func _add_energy() -> void:
	var holder := VBoxContainer.new()
	holder.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	holder.grow_horizontal = Control.GROW_DIRECTION_BOTH
	holder.position.y = 18
	add_child(holder)
	_energy.custom_minimum_size = BAR
	_energy.max_value = 1.0
	_energy.step = 0.0
	_energy.show_percentage = false
	for part: Array in [[&"background", Color(0, 0, 0, 0.6)], [&"fill", Palette.FOOD]]:
		var box := StyleBoxFlat.new()
		box.bg_color = part[1]
		box.set_corner_radius_all(roundi(BAR.y / 2.0))
		if part[0] == &"background":
			box.border_color = DIM
			box.set_border_width_all(1)
		_energy.add_theme_stylebox_override(part[0] as StringName, box)
	holder.add_child(_energy)
	_energy_name.text = "Energy"
	_energy_name.add_theme_font_size_override(&"font_size", 13)
	_energy_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	holder.add_child(_energy_name)


func _show_energy() -> void:
	var share := _clock.energy_share()
	_energy.value = share
	var low := share < LOW
	if low and not _warned:
		say("Energy is running out")
	_warned = low
	_energy.modulate.a = 0.65 + 0.35 * sin(_clock.seconds * 9.0) if low else 1.0


func _pin(control: Control, corner: Control.LayoutPreset) -> void:
	control.set_anchors_and_offsets_preset(corner, Control.PRESET_MODE_MINSIZE, 24)


func _add_outline(label: Label) -> void:
	label.add_theme_color_override(&"font_outline_color", Color(0, 0, 0, 0.85))
	label.add_theme_constant_override(&"outline_size", 6)


func _process(delta: float) -> void:
	_message_left -= delta
	_message.modulate.a = clampf(_message_left, 0.0, 1.0)
	_water.text = "Water found %d" % floori(_clock.found)
	_tough.visible = _shop.owned(HoarderStats.TOUGHER) > 0
	_tough.text = "Tough: %d left" % _clock.hits_left
	_show_energy()


func show_mode(mode: EchoField.Mode) -> void:
	var listening := mode == EchoField.Mode.LISTEN
	_mode.text = "Listening: you cannot ping" if listening else "Pinging"


## Names the controls for a controller, or for keyboard and mouse when the name is empty.
func show_controls(pad_name: String) -> void:
	if pad_name == "":
		_controls.text = InputHints.keyboard(OS.has_feature("web"))
	else:
		_controls.text = InputHints.controller(pad_name)


## The on-screen buttons name themselves, and a stick is where the upgrades are.
func leave_room_for_touch(touching: bool) -> void:
	_controls.visible = not touching
	_upgrade_list.visible = not touching


func controls_text() -> String:
	return _controls.text


func say(text: String) -> void:
	_message.text = text
	_message_left = 2.5


func message() -> String:
	return _message.text


func _refresh() -> void:
	for index: int in _upgrades.size():
		var def := _shop.defs[index]
		_upgrades[index].text = "%s   level %d" % [def.title, _shop.owned(def.id)]
		_upgrades[index].visible = _shop.owned(def.id) > 0
