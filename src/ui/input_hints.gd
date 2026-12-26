class_name InputHints
extends RefCounted
## Names the controls for the device in use. Godot numbers buttons by position, so the same
## button has a different name on each maker's controller.

enum Pad { XBOX, PLAYSTATION, NINTENDO }

const KEYBOARD := "Mouse steer   W burrow   Space ping   Shift dash   L listen   " + "Tab tuning   "
## Ping, listen, burrow, tuning and dash, in that order.
const PAD_NAMES: Dictionary[Pad, Array] = {
	Pad.XBOX: ["A", "Y", "RT", "View", "X"],
	Pad.PLAYSTATION: ["Cross", "Triangle", "R2", "Create", "Square"],
	Pad.NINTENDO: ["B", "X", "ZR", "Minus", "Y"],
}


static func keyboard(in_browser: bool) -> String:
	# A browser only gives the game the mouse after a click, and Escape hands it back.
	return KEYBOARD + ("Click to steer   Esc to stop" if in_browser else "Esc twice to quit")


## For a creature that only swims.
static func swimming(pad_name: String, in_browser: bool) -> String:
	if pad_name != "":
		var names := PAD_NAMES[pad_from_name(pad_name)]
		return "Stick steer   %s swim   %s mouth   %s tuning" % [names[2], names[0], names[3]]
	var mouse := "Click to steer   Esc to stop" if in_browser else "Esc twice to quit"
	return "Mouse steer   W swim   Hold Space to eat   Tab tuning   " + mouse


## For menus, where Godot's own focus actions apply.
static func menu(pad_name: String) -> String:
	if pad_name == "":
		return "Mouse, or arrow keys and Enter"
	return "D-pad or stick choose   %s select" % PAD_NAMES[pad_from_name(pad_name)][0]


static func pad_from_name(joy_name: String) -> Pad:
	var lower := joy_name.to_lower()
	for word: String in ["dualsense", "dualshock", "playstation", "ps4", "ps5", "sony"]:
		if lower.contains(word):
			return Pad.PLAYSTATION
	for word: String in ["nintendo", "switch", "joy-con", "joycon"]:
		if lower.contains(word):
			return Pad.NINTENDO
	return Pad.XBOX


static func controller(joy_name: String) -> String:
	var names := PAD_NAMES[pad_from_name(joy_name)]
	return (
		"Stick steer   %s burrow   %s ping   %s dash   %s listen   %s tuning"
		% [names[2], names[0], names[4], names[1], names[3]]
	)
