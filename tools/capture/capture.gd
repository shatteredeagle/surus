extends Node
## Runs a scenario against a real scene and saves the frames it asks for.
## Started by tools/capture.sh; arguments follow "--" as key=value.

var _out_dir := "res://captures"


func _ready() -> void:
	var args := _parse_args()
	_out_dir = args.get("out", _out_dir)
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(_out_dir))
	var packed := load(args.get("scene", "res://src/hoarder/hoarder_phase.tscn")) as PackedScene
	var scene: Node = packed.instantiate()
	add_child(scene)
	var scenario := (load(args["scenario"]) as GDScript).new() as CaptureScenario
	scenario.capture = self
	scenario.scene = scene
	add_child(scenario)
	await scenario.play()
	get_tree().quit()


## Saves the current frame as a PNG.
func shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	var path := ProjectSettings.globalize_path(_out_dir.path_join(shot_name + ".png"))
	var error := get_viewport().get_texture().get_image().save_png(path)
	print("CAPTURED ", path if error == OK else "FAILED " + error_string(error))


func _parse_args() -> Dictionary[String, String]:
	var args: Dictionary[String, String] = {}
	for arg: String in OS.get_cmdline_user_args():
		var parts := arg.split("=", true, 1)
		if parts.size() == 2:
			args[parts[0]] = parts[1]
	return args
