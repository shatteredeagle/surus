class_name EnergyBar
extends VBoxContainer
## The energy left, at the top of the screen. It is a bar, so that it never looks like the
## water, which is a number.

const SIZE := Vector2(220, 16)
## Below this share the bar blinks.
const LOW := 0.2

var _bar := ProgressBar.new()
var _loss := ColorRect.new()
var _title := Label.new()
var _warned := false


func setup() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	grow_horizontal = Control.GROW_DIRECTION_BOTH
	position.y = 18
	_bar.custom_minimum_size = SIZE
	_bar.max_value = 1.0
	_bar.step = 0.0
	_bar.show_percentage = false
	for part: Array in [[&"background", Color(0, 0, 0, 0.6)], [&"fill", Palette.FOOD]]:
		var box := StyleBoxFlat.new()
		box.bg_color = part[1]
		box.set_corner_radius_all(roundi(SIZE.y / 2.0))
		if part[0] == &"background":
			box.border_color = HoarderHud.DIM
			box.set_border_width_all(1)
		_bar.add_theme_stylebox_override(part[0] as StringName, box)
	add_child(_bar)
	_loss.color = Color(1.0, 0.75, 0.2)
	_loss.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_loss.hide()
	_bar.add_child(_loss)
	_title.text = "Energy"
	_title.add_theme_font_size_override(&"font_size", 13)
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	HoarderHud.outline(_title)
	add_child(_title)


## Returns true at the moment the energy gets low.
func show_share(share: float, seconds: float) -> bool:
	_bar.value = share
	var low := share < LOW
	var just_now := low and not _warned
	_warned = low
	_bar.modulate.a = 0.65 + 0.35 * sin(seconds * 9.0) if low else 1.0
	return just_now


func show_title(text: String) -> void:
	_title.text = text


## Makes the bar longer for a larger reserve, though not as fast, so that it always fits.
func show_room(room: float) -> void:
	_bar.custom_minimum_size.x = SIZE.x * clampf(sqrt(room), 0.3, 1.8)


## Marks the end of the bar that will be gone soon, so a player sees how fast it falls.
func show_loss(share: float) -> void:
	var part := minf(share, _bar.value)
	_loss.visible = part > 0.0
	_loss.position = Vector2((_bar.value - part) * _bar.size.x, 3)
	_loss.size = Vector2(part * _bar.size.x, _bar.size.y - 6)


func loss_width() -> float:
	return _loss.size.x
