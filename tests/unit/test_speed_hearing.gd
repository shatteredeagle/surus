extends GutTest


func test_faster_means_less_hearing_and_zero_cost_means_none() -> void:
	var last := 1.0
	assert_eq(SpeedHearing.share_at(0.0, 0.65, 1.5), 1.0)
	for step: int in range(1, 11):
		var share := SpeedHearing.share_at(step / 10.0, 0.65, 1.5)
		assert_lt(share, last)
		assert_eq(SpeedHearing.share_at(step / 10.0, 0.0, 1.5), 1.0)
		last = share
	assert_almost_eq(last, 0.35, 0.001, "35 percent is left at top speed")


func test_it_changes_smoothly_and_comes_back() -> void:
	var rush := SpeedHearing.new()
	var last := 1.0
	for _tick: int in 300:
		rush.tick(1.0 / 60.0, 1.0, 1.5)
		var share := rush.share(0.65, 1.5)
		assert_lte(share, last)
		assert_lt(last - share, 0.02, "no jump")
		last = share
	for _tick: int in 300:
		rush.tick(1.0 / 60.0, 0.0, 1.5)
	assert_gt(rush.share(0.65, 1.5), 0.99)


func test_the_frame_rate_does_not_matter() -> void:
	var slow := SpeedHearing.new()
	var fast := SpeedHearing.new()
	for _tick: int in 30:
		slow.tick(1.0 / 30.0, 1.0, 1.5)
	for _tick: int in 120:
		fast.tick(1.0 / 120.0, 1.0, 1.5)
	assert_almost_eq(slow.share(0.65, 1.5), fast.share(0.65, 1.5), 0.001)


func test_everything_the_leviathan_hears_shrinks_together() -> void:
	var tuning := LeviathanTuning.new()
	var ears := LeviathanEars.new(tuning)
	var pings := ears.far_pings()
	assert_eq(ears.hearing(), 1.0)
	for _tick: int in 600:
		ears.rush.tick(1.0 / 60.0, 1.0, tuning.speed_response)
	assert_almost_eq(ears.hearing(), 0.35, 0.01)
	assert_almost_eq(ears.far_pings(), pings * ears.hearing(), 0.001)
	tuning.speed_cost = 0.0
	assert_eq(ears.hearing(), 1.0)
