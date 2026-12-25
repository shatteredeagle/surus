extends SceneTree
## Plays one game with one test player and prints one line of results as JSON.
## Usage: godot --headless --fixed-fps 60 -s tools/bots/run_bot.gd -- <hazards> <style> <seed>
## <minutes>. Hazards is none, all, or one switch such as clay.

const SCENE := "res://src/hoarder/hoarder_phase.tscn"
const FPS := 60
## Everything is placed by now, so the map is the same whatever is switched off.
const START_FRAME := 5
const HAZARDS: Array[StringName] = [
	&"ringing", &"walls", &"clay", &"currents", &"tunnels", &"shelves", &"sereth"
]

var _phase: HoarderPhase
var _bot := BotPlayer.new()
var _args: PackedStringArray
var _frame := 0
var _frames := 0


func _initialize() -> void:
	_args = OS.get_cmdline_user_args()
	var known := _args.size() == 4 and StringName(_args[1]) in BotStyle.NAMES
	if not known or not (_args[0] in ["none", "all"] or StringName(_args[0]) in HAZARDS):
		printerr("ERROR: expected <hazards> <style> <seed> <minutes>")
		quit(1)
		return
	_frames = roundi(_args[3].to_float() * 60.0 * FPS)
	_phase = (load(SCENE) as PackedScene).instantiate() as HoarderPhase
	_phase.player_controlled = false
	_phase.play_seed = _args[2].to_int()
	root.add_child(_phase)


func _physics_process(delta: float) -> bool:
	_frame += 1
	if _phase == null or _frame < START_FRAME:
		return false
	if _frame == START_FRAME:
		_begin()
	_bot.tick(delta)
	if _frame < _frames:
		return false
	var result: Dictionary = {
		"hazards": _args[0],
		"style": _args[1],
		"seed": _phase.play_seed,
		"minutes": _args[3].to_float(),
	}
	for key: StringName in _bot.counts:
		result[String(key)] = snappedf(_bot.counts[key], 0.01)
	print("RESULT ", JSON.stringify(result))
	quit(0)
	return true


func _begin() -> void:
	for hazard: StringName in HAZARDS:
		var on := _args[0] == "all" or _args[0] == hazard
		_phase.hazard_tuning.set(StringName(hazard + "_on"), on)
	_bot.setup(_phase, BotStyle.named(StringName(_args[1])), _phase.play_seed)
