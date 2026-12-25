class_name BuildInfo
extends RefCounted
## Name and version of this build. CI writes the commit into the project's version setting.


static func game_name() -> String:
	return str(ProjectSettings.get_setting("application/config/name"))


static func version() -> String:
	return str(ProjectSettings.get_setting("application/config/version"))
