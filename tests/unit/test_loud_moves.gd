extends GutTest


func test_louder_noise_raises_the_level_more_and_never_past_full() -> void:
	var soft := RecentNoise.new()
	var loud := RecentNoise.new()
	soft.add(0.2)
	loud.add(0.6)
	assert_gt(loud.level, soft.level)
	for _noise: int in 50:
		loud.add(1.0)
	assert_eq(loud.level, 1.0)


func test_level_drains_smoothly_to_zero_at_any_frame_rate() -> void:
	var fast := RecentNoise.new()
	var slow := RecentNoise.new()
	fast.add(1.0)
	slow.add(1.0)
	for _frame: int in 120:
		fast.tick(1.0 / 120.0, 6.0)
	for _frame: int in 30:
		slow.tick(1.0 / 30.0, 6.0)
	assert_almost_eq(fast.level, slow.level, 0.001)
	assert_between(fast.level, 0.4, 0.8)
	for _frame: int in 300:
		fast.tick(1.0 / 30.0, 6.0)
	assert_eq(fast.level, 0.0)


func test_burrowing_is_louder_with_speed_and_silent_when_drifting() -> void:
	assert_eq(BurrowNoise.loudness(1.0, 0.0, 0.5), 0.0, "coasting")
	assert_eq(BurrowNoise.loudness(0.5, 1.0, 0.5), 0.0, "slow")
	assert_gt(BurrowNoise.loudness(0.9, 1.0, 0.5), BurrowNoise.loudness(0.6, 1.0, 0.5))
	assert_eq(BurrowNoise.loudness(1.0, 1.0, 0.5), 1.0)
	assert_eq(BurrowNoise.loudness(3.0, 1.0, 0.5), 1.0)


func test_dash_ends_and_then_makes_you_wait() -> void:
	var dash := Dash.new()
	assert_true(dash.start(0.3, 2.0))
	assert_true(dash.is_active())
	assert_false(dash.start(0.3, 2.0))
	dash.tick(0.4)
	assert_false(dash.is_active())
	assert_false(dash.start(0.3, 2.0), "still waiting")
	dash.tick(2.0)
	assert_true(dash.start(0.3, 2.0))


func test_hints_name_the_dash_for_each_maker() -> void:
	assert_string_contains(InputHints.keyboard(true), "Shift dash")
	assert_string_contains(InputHints.controller("8BitDo Ultimate 2C Wireless"), "X dash")
	assert_string_contains(InputHints.controller("DualSense Wireless Controller"), "Square dash")
	assert_string_contains(InputHints.controller("Nintendo Switch Pro Controller"), "Y dash")
