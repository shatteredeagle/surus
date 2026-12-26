class_name LeviathanPhase
extends Node3D
## The leviathan phase. For now it is only a place to swim, to find out how the huge body
## should feel. Hunger and food come next.

@export var tuning: LeviathanTuning
@export var body_material: ShaderMaterial
@export var surface_material: ShaderMaterial
## Off for scripted runs, which steer the leviathan themselves.
@export var player_controlled := true

var leviathan := Leviathan.new()
var world := LeviathanWorld.new()
var camera_rig := FollowCamera.new()
var panel := TuningPanel.new()
## Only there when a person plays.
var touch: TouchControls

var _hint := Label.new()


func _ready() -> void:
	tuning = tuning.duplicate() as LeviathanTuning
	add_child(Darkness.new())
	add_child(world)
	world.setup(body_material, surface_material)
	add_child(DriftingSand.new())
	leviathan.position = LeviathanWorld.START
	add_child(leviathan)
	leviathan.setup(tuning, body_material)
	add_child(camera_rig)
	camera_rig.setup(leviathan, tuning)
	camera_rig.snap()
	_add_hint()
	add_child(panel)
	panel.sliders = LeviathanSliders.SLIDERS
	panel.leave_asked.connect(StartList.open.bind(get_tree()))
	panel.setup([tuning])
	if player_controlled:
		_add_player()


func _process(_delta: float) -> void:
	body_material.set_shader_parameter(&"ambient", tuning.ambient_brightness)
	world.show_near(leviathan.global_position)


func toggle_tuning() -> void:
	panel.visible = not panel.visible
	var needs_pointer := panel.visible or touch.visible
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if needs_pointer else Input.MOUSE_MODE_CAPTURED


func hint_text() -> String:
	return _hint.text


func _add_player() -> void:
	var input := PlayerInput.new()
	add_child(input)
	input.device_changed.connect(_on_device_changed)
	touch = TouchControls.new()
	add_child(touch)
	touch.setup(panel, false)
	input.setup(leviathan, tuning, panel)
	input.tuning_pressed.connect(toggle_tuning)


func _on_device_changed(device: PlayerInput.Device, pad_name: String) -> void:
	_hint.text = InputHints.swimming(pad_name, OS.has_feature("web"))
	_hint.visible = device != PlayerInput.Device.TOUCH
	touch.show_for_touch(device == PlayerInput.Device.TOUCH)


func _add_hint() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	_hint.text = InputHints.swimming("", OS.has_feature("web"))
	_hint.modulate = Color(1, 1, 1, 0.45)
	_hint.add_theme_font_size_override(&"font_size", 13)
	_hint.set_anchors_and_offsets_preset(
		Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 24
	)
	_hint.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_hint.grow_vertical = Control.GROW_DIRECTION_BEGIN
	layer.add_child(_hint)
