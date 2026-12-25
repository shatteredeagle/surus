extends GutTest


func test_game_name_comes_from_project_settings() -> void:
	assert_eq(BuildInfo.game_name(), "Surus")


func test_version_is_never_blank() -> void:
	assert_ne(BuildInfo.version(), "")
