class_name SandEdge
extends CanvasLayer
## Colours the edge of the screen while the hoarder is in special sand, and names the sand.
## Ringing sand pulses and the others are steady, so colour is never the only sign.

## Slower than one pulse a second, far below the rate that is a risk for some players.
const PULSE_SECONDS := 1.2
const LOOKS: Dictionary[HazardField.Sand, Array] = {
	HazardField.Sand.RINGING: [Palette.DANGER, "Ringing sand: hunters hear you"],
	HazardField.Sand.CLAY: [Palette.CLAY, "Clay sand: sound hardly carries"],
	HazardField.Sand.CURRENT: [Palette.CURRENT, "Current"],
}

var _sheet := ColorRect.new()
var _label := Label.new()
var _look := ShaderMaterial.new()
var _sand := HazardField.Sand.PLAIN
var _strength := 0.0
var _time := 0.0


func _init() -> void:
	# Under the water count and hints.
	layer = 0


func _ready() -> void:
	_look.shader = preload("res://src/ui/sand_edge.gdshader")
	_sheet.material = _look
	_sheet.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_sheet)
	_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_label.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_label.position.y = 24
	_label.add_theme_color_override(&"font_outline_color", Color(0, 0, 0, 0.85))
	_label.add_theme_constant_override(&"outline_size", 6)
	add_child(_label)


func enter(sand: HazardField.Sand) -> void:
	_sand = sand
	_time = 0.0
	if LOOKS.has(sand):
		_look.set_shader_parameter(&"edge_color", LOOKS[sand][0])
		_label.text = LOOKS[sand][1]


func strength() -> float:
	return _strength


func text() -> String:
	return _label.text if _label.modulate.a > 0.1 else ""


func _process(delta: float) -> void:
	_time += delta
	var wanted := 0.0
	if _sand == HazardField.Sand.RINGING:
		wanted = 0.55 + 0.35 * cos(TAU * _time / PULSE_SECONDS)
	elif _sand != HazardField.Sand.PLAIN:
		wanted = 0.6
	_strength = move_toward(_strength, wanted, delta * 3.0)
	_look.set_shader_parameter(&"strength", _strength)
	_label.modulate.a = move_toward(_label.modulate.a, 0.0 if wanted == 0.0 else 1.0, delta * 4.0)
