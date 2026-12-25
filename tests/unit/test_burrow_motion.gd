extends GutTest

const AHEAD := Vector3.FORWARD


func _run(start: Vector3, heading: Vector3, thrust: float, seconds: float, fps: int) -> Vector3:
	var velocity := start
	for _frame: int in roundi(seconds * fps):
		velocity = BurrowMotion.step_velocity(
			velocity, heading, thrust, 9.0, 2.2, 0.9, 2.6, 1.0 / fps
		)
	return velocity


func test_thrust_builds_toward_top_speed_without_passing_it() -> void:
	assert_between(_run(Vector3.ZERO, AHEAD, 1.0, 0.2, 60).length(), 1.0, 5.0)
	assert_almost_eq(_run(Vector3.ZERO, AHEAD, 1.0, 5.0, 60).length(), 9.0, 0.05)


func test_keeps_drifting_after_thrust_stops() -> void:
	var drifting := _run(AHEAD * 9.0, AHEAD, 0.0, 0.5, 60).length()
	assert_between(drifting, 4.0, 8.0)
	assert_lt(_run(AHEAD * 9.0, AHEAD, 0.0, 6.0, 60).length(), 0.1)


func test_turning_curves_instead_of_snapping() -> void:
	var after := _run(AHEAD * 9.0, Vector3.RIGHT, 1.0, 0.1, 60)
	assert_gt(after.dot(AHEAD), 5.0, "still carried by the old direction")
	assert_gt(after.dot(Vector3.RIGHT), 0.5, "already bending into the turn")


func test_result_does_not_depend_on_frame_rate() -> void:
	var slow := _run(AHEAD * 4.0, Vector3.RIGHT, 1.0, 1.0, 30)
	var fast := _run(AHEAD * 4.0, Vector3.RIGHT, 1.0, 1.0, 240)
	assert_almost_eq(slow, fast, Vector3.ONE * 0.001)


func test_heading_points_up_with_positive_pitch() -> void:
	assert_almost_eq(BurrowMotion.heading_from(0.0, 0.0), AHEAD, Vector3.ONE * 0.001)
	assert_gt(BurrowMotion.heading_from(0.0, 0.5).y, 0.0)


func test_turn_takes_the_short_way_and_respects_the_limit() -> void:
	var angle := BurrowMotion.turn_toward(deg_to_rad(170.0), deg_to_rad(-170.0), 0.1)
	assert_almost_eq(angle, deg_to_rad(170.0) + 0.1, 0.0001)
