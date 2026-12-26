class_name TouchButton
extends TouchScreenButton
## One on-screen button. It sends an input action, just as a key or controller button does.

const FILL := Color(1, 1, 1, 0.1)
const FILL_PRESSED := Color(1, 1, 1, 0.35)
const EDGE := Color(1, 1, 1, 0.45)

var size := Vector2.ZERO

var _box := StyleBoxFlat.new()
var _label := Label.new()


func setup(p_action: StringName, p_size: Vector2, text: String) -> void:
	action = p_action
	size = p_size
	var area := RectangleShape2D.new()
	area.size = size
	shape = area
	shape_visible = false
	_box.set_corner_radius_all(roundi(minf(size.x, size.y) / 2.0))
	_box.set_border_width_all(2)
	_box.border_color = EDGE
	_label.size = size
	_label.position = -size / 2.0
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.add_theme_color_override(&"font_outline_color", Color(0, 0, 0, 0.85))
	_label.add_theme_constant_override(&"outline_size", 5)
	add_child(_label)
	set_text(text)
	pressed.connect(queue_redraw)
	released.connect(queue_redraw)


func set_text(text: String) -> void:
	_label.text = text


func _draw() -> void:
	_box.bg_color = FILL_PRESSED if is_pressed() else FILL
	draw_style_box(_box, Rect2(-size / 2.0, size))
