extends GutTest


func test_small_pushes_are_finer_and_full_pushes_are_full() -> void:
	assert_lt(StickResponse.shape(Vector2(0.3, 0), 1.6).x, 0.2)
	assert_almost_eq(StickResponse.shape(Vector2(1, 0), 1.6).x, 1.0, 0.001)
	assert_eq(StickResponse.shape(Vector2.ZERO, 1.6), Vector2.ZERO)


func test_curve_keeps_the_direction() -> void:
	var stick := Vector2(0.3, 0.4)
	assert_almost_eq(StickResponse.shape(stick, 1.6).angle(), stick.angle(), 0.001)


func test_buttons_are_named_for_each_maker() -> void:
	assert_string_contains(InputHints.controller("Xbox Wireless Controller"), "A ping")
	assert_string_contains(InputHints.controller("DualSense Wireless Controller"), "Cross ping")
	assert_string_contains(InputHints.controller("Nintendo Switch Pro Controller"), "B ping")
	assert_string_contains(InputHints.controller("8BitDo Ultimate Controller"), "A ping")
	assert_string_contains(InputHints.controller("Some Other Pad"), "A ping")


func test_stick_cannot_outrun_the_creature() -> void:
	var tuning := load("res://data/hoarder/tuning.tres") as HoarderTuning
	assert_lt(tuning.stick_turn_rate, tuning.turn_rate)


func test_browser_players_are_told_to_click_and_never_to_quit() -> void:
	assert_string_contains(InputHints.keyboard(true), "Click to steer")
	assert_false(InputHints.keyboard(true).contains("quit"))
	assert_string_contains(InputHints.keyboard(false), "Esc twice to quit")
