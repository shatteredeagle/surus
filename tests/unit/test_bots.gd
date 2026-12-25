extends GutTest


func test_every_style_is_complete_and_only_careful_is_silent() -> void:
	var quiet: float = (load("res://data/hoarder/tuning.tres") as HoarderTuning).burrow_quiet_share
	for title: StringName in BotStyle.NAMES:
		var style := BotStyle.named(title)
		assert_gt(style.ping_seconds, 0.0)
		assert_eq(style.thrust < quiet, title == &"careful")


func test_memory_keeps_one_of_each_place_and_forgets() -> void:
	var memory := BotMemory.new()
	assert_null(memory.nearest_water(Vector3.ZERO))
	memory.see_water(Vector3(10, 0, 0))
	memory.see_water(Vector3(10.5, 0, 0))
	memory.see_water(Vector3(4, 0, 0))
	assert_eq(memory.water.size(), 2)
	assert_eq(memory.nearest_water(Vector3.ZERO), Vector3(4, 0, 0))
	memory.forget_water(Vector3(4, 0, 0))
	assert_eq(memory.nearest_water(Vector3.ZERO), Vector3(10, 0, 0))


func test_a_noticed_hunter_is_soon_out_of_date() -> void:
	var memory := BotMemory.new()
	assert_false(memory.is_hunter_near(Vector3.ZERO, 100.0))
	memory.notice_hunter(Vector3(5, 0, 0))
	assert_true(memory.is_hunter_near(Vector3.ZERO, 10.0))
	assert_false(memory.is_hunter_near(Vector3.ZERO, 3.0))
	memory.tick(4.0)
	assert_false(memory.is_hunter_near(Vector3.ZERO, 10.0))


func test_goes_around_ringing_sand_only_when_it_is_in_the_way() -> void:
	var memory := BotMemory.new()
	memory.see_ringing(Vector3(0, 0, -8))
	var way := Vector3(0, 0, -20)
	assert_ne(memory.around_ringing(Vector3.ZERO, way, 4.0), way)
	assert_eq(memory.around_ringing(Vector3(9, 0, 0), way, 4.0), way)
	assert_eq(memory.around_ringing(Vector3(0, 0, -20), way, 4.0), way, "behind it")
