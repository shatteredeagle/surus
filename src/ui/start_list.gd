class_name StartList
extends CanvasLayer
## Chooses which creature to play. It stands in until the phases join up in SURUS-059.

signal picked(scene: String)

const SCENE := "res://src/ui/start_list.tscn"
const CREATURES: Array[Array] = [
	["Hoarder", "Find water by sound", "res://src/hoarder/hoarder_phase.tscn"],
	["Leviathan", "Listen for food before you starve", "res://src/leviathan/leviathan_phase.tscn"],
]

var buttons: Array[Button] = []


## Bound to a tree, so that a panel can call it.
static func open(tree: SceneTree) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	# Not at once: the button that asked is still being handled.
	tree.change_scene_to_file.call_deferred(SCENE)


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if PlayerInput.is_phone():
		get_window().content_scale_factor = TouchControls.SCALE
	var middle := CenterContainer.new()
	middle.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(middle)
	var rows := VBoxContainer.new()
	rows.add_theme_constant_override(&"separation", 16)
	middle.add_child(rows)
	_add_label(rows, "Surus", 44).modulate = Palette.SURFACE
	for creature: Array in CREATURES:
		var button := Button.new()
		button.text = "%s\n%s" % [creature[0], creature[1]]
		button.custom_minimum_size = Vector2(340, 74)
		button.pressed.connect(picked.emit.bind(creature[2]))
		rows.add_child(button)
		buttons.append(button)
	_add_label(rows, "Build %s" % BuildInfo.version(), 13).modulate = Color(1, 1, 1, 0.45)
	buttons[0].grab_focus()


func _exit_tree() -> void:
	get_window().content_scale_factor = 1.0


func _add_label(rows: VBoxContainer, text: String, size: int) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override(&"font_size", size)
	rows.add_child(label)
	return label


func _on_picked(scene: String) -> void:
	get_tree().change_scene_to_file(scene)
