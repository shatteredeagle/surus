extends GutTest


func test_louder_when_closer_and_silent_past_its_reach() -> void:
	var noise := NoiseEvent.new(NoiseEvent.Kind.PING, Vector3.ZERO, 30.0, 0.8)
	assert_almost_eq(noise.loudness_at(Vector3.ZERO), 0.8, 0.001)
	assert_gt(noise.loudness_at(Vector3(5, 0, 0)), noise.loudness_at(Vector3(20, 0, 0)))
	assert_eq(noise.loudness_at(Vector3(30.1, 0, 0)), 0.0)


func test_better_hearing_extends_the_reach() -> void:
	var noise := NoiseEvent.new(NoiseEvent.Kind.DIG, Vector3.ZERO, 30.0, 1.0)
	assert_gt(noise.loudness_at(Vector3(40, 0, 0), 2.0), 0.0)


func test_bus_delivers_every_field() -> void:
	var bus := NoiseBus.new()
	var heard: Array[NoiseEvent] = []
	bus.noise_made.connect(func(noise: NoiseEvent) -> void: heard.append(noise))
	bus.make(NoiseEvent.Kind.DRAIN, Vector3.ONE, 14.0, 0.3, 42)
	assert_eq(heard.size(), 1)
	assert_eq(heard[0].kind, NoiseEvent.Kind.DRAIN)
	assert_eq(heard[0].position, Vector3.ONE)
	assert_eq(heard[0].reach, 14.0)
	assert_eq(heard[0].loudness, 0.3)
	assert_eq(heard[0].maker_id, 42)


func test_a_noise_does_not_follow_its_maker() -> void:
	var maker: Node3D = add_child_autofree(Node3D.new())
	var noise := NoiseEvent.new(
		NoiseEvent.Kind.PING, maker.global_position, 30.0, 1.0, maker.get_instance_id()
	)
	maker.global_position = Vector3(50, 0, 0)
	assert_eq(noise.position, Vector3.ZERO)
