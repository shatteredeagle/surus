class_name RushCue
extends CanvasLayer
## Lets the player see and hear that speed drowns out the world.

const LOUDEST_DB := -9.0
const SILENT_DB := -60.0
## Screens the streaks cross each second when nothing is left to hear.
const STREAK_SPEED := 1.6

var _sheet := ColorRect.new()
var _look := ShaderMaterial.new()
var _sound := AudioStreamPlayer.new()
var _travel := 0.0
var _strength := 0.0


func _init() -> void:
	# Under the energy bar and hints.
	layer = 0


func _ready() -> void:
	_look.shader = preload("res://src/leviathan/rush.gdshader")
	_sheet.material = _look
	_sheet.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_sheet)
	_sound.stream = PlaceholderSounds.rushing()
	_sound.volume_db = SILENT_DB
	add_child(_sound)
	_sound.play()


## [param lost] is the share of hearing that is gone.
func show_lost(lost: float, delta: float) -> void:
	_strength = lost
	_travel += lost * STREAK_SPEED * delta
	_look.set_shader_parameter(&"strength", lost)
	_look.set_shader_parameter(&"travel", _travel)
	_sound.volume_db = maxf(LOUDEST_DB + linear_to_db(maxf(lost, 0.0001)), SILENT_DB)


func strength() -> float:
	return _strength


func volume_db() -> float:
	return _sound.volume_db
