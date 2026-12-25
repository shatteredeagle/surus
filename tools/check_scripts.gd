extends SceneTree
## Loads every project script, so parse errors and type errors fail the check even in
## files that no test touches. Godot itself exits 0 after printing such errors.

const ROOTS: Array[String] = ["res://src", "res://tests", "res://tools"]


func _initialize() -> void:
	var bad: Array[String] = []
	var count := 0
	for root: String in ROOTS:
		for path: String in _scripts_in(root):
			count += 1
			var script := load(path) as GDScript
			if script == null or not script.can_instantiate():
				bad.append(path)
	for path: String in bad:
		printerr("BROKEN SCRIPT: ", path)
	print("Loaded %d scripts, %d broken" % [count, bad.size()])
	quit(1 if bad.size() > 0 or count == 0 else 0)


func _scripts_in(dir: String) -> Array[String]:
	var found: Array[String] = []
	for file: String in DirAccess.get_files_at(dir):
		if file.ends_with(".gd"):
			found.append(dir.path_join(file))
	for sub: String in DirAccess.get_directories_at(dir):
		found.append_array(_scripts_in(dir.path_join(sub)))
	return found
