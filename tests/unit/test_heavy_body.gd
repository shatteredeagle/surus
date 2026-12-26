extends GutTest


func _turned(fps: int, gap: float, seconds: float) -> Array[float]:
	var angle := 0.0
	var spin := 0.0
	var farthest := 0.0
	for _tick: int in roundi(seconds * fps):
		spin = HeavyTurn.step(spin, gap - angle, 0.4, 2.5, 1.0 / fps)
		angle += spin / fps
		farthest = maxf(farthest, angle)
	return [angle, farthest]


func test_a_turn_builds_slowly_arrives_and_does_not_swing_past() -> void:
	assert_lt(HeavyTurn.step(0.0, 1.0, 0.4, 2.5, 1.0 / 60.0), 0.03)
	var result := _turned(60, 1.0, 12.0)
	assert_almost_eq(result[0], 1.0, 0.01)
	assert_lt(result[1], 1.03)


func test_turning_does_not_depend_on_the_frame_rate() -> void:
	assert_almost_eq(_turned(30, 1.0, 2.0)[0], _turned(120, 1.0, 2.0)[0], 0.03)


func test_aim_cannot_run_past_half_a_turn() -> void:
	assert_almost_eq(HeavyTurn.hold_near(0.0, 3.0, 1.4), 1.4, 0.001)
	assert_almost_eq(HeavyTurn.hold_near(0.0, -3.0, 1.4), -1.4, 0.001)
	assert_almost_eq(HeavyTurn.hold_near(10.0, 10.5, 1.4), 10.5, 0.001)


func test_the_body_goes_round_a_corner_and_not_across_it() -> void:
	var path := BodyPath.new(40.0)
	path.restart(Vector3.ZERO, Vector3.FORWARD)
	assert_almost_eq(path.at(30.0), Vector3(0, 0, 30), Vector3.ONE * 0.001)
	for step: int in 200:
		path.move_head(Vector3(0, 0, -step * 0.1))
	for step: int in 201:
		path.move_head(Vector3(step * 0.1, 0, -20))
	for back: int in 40:
		var place := path.at(back)
		assert_lt(minf(absf(place.x), absf(place.z + 20.0)), 0.6, "on one of the two legs")
	assert_almost_eq(path.at(10.0), Vector3(10, 0, -20), Vector3.ONE * 0.2)
	assert_almost_eq(path.at(35.0), Vector3(0, 0, -5), Vector3.ONE * 0.6)
