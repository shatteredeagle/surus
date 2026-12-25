extends GutTest


func test_wall_is_only_between_places_on_both_sides_and_beside_its_length() -> void:
	var wall := SoundWall.new(Vector2(0, -10), Vector2(0, 10), -40.0, -1.0)
	assert_true(wall.is_between(Vector3(-5, -10, 0), Vector3(5, -10, 2)))
	assert_true(wall.is_between(Vector3(5, -10, 2), Vector3(-5, -10, 0)), "both ways")
	assert_false(wall.is_between(Vector3(-5, -10, 0), Vector3(-1, -10, 0)), "same side")
	assert_false(wall.is_between(Vector3(-5, -10, 20), Vector3(5, -10, 20)), "past the end")
	assert_false(wall.is_between(Vector3(1, -10, 0), Vector3(1, -10, 9)), "alongside")


func test_current_has_ends_and_a_width() -> void:
	var current := SandCurrent.new(Vector3(0, -10, 0), Vector3(0, -10, 40), 4.0)
	assert_true(current.has(Vector3(3, -10, 20)))
	assert_false(current.has(Vector3(5, -10, 20)))
	assert_false(current.has(Vector3(0, -10, 41)))
	assert_eq(current.direction(), Vector3(0, 0, 1))


func test_bus_changes_how_far_and_how_loudly_a_noise_arrives() -> void:
	var bus := NoiseBus.new()
	var heard: Array[NoiseEvent] = []
	bus.noise_made.connect(func(noise: NoiseEvent) -> void: heard.append(noise))
	bus.make(NoiseEvent.Kind.DASH, Vector3.ZERO, 40.0, 1.0)
	assert_eq(heard[0].reach, 40.0)
	assert_eq(bus.loudness_at(heard[0], Vector3(20, 0, 0)), 0.5)
	bus.muffling = func(_place: Vector3) -> float: return 0.25
	bus.passage = func(_from: Vector3, _to: Vector3) -> float: return 0.2
	bus.make(NoiseEvent.Kind.DASH, Vector3.ZERO, 40.0, 1.0)
	assert_eq(heard[1].reach, 10.0)
	assert_almost_eq(bus.loudness_at(heard[1], Vector3(5, 0, 0)), 0.1, 0.001)
