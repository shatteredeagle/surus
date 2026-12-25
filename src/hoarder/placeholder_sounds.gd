class_name PlaceholderSounds
extends RefCounted
## Makes simple stand-in sounds from maths, so there is no outside audio to license.
## The final soundscape replaces them.

const RATE := 22050


static func make(kind: NoiseEvent.Kind) -> AudioStreamWAV:
	match kind:
		NoiseEvent.Kind.PING:
			return _render(0.7, _ping)
		NoiseEvent.Kind.DRAIN:
			return _render(0.35, _drain)
		NoiseEvent.Kind.FOOTSTEP:
			return _render(0.22, _step)
		NoiseEvent.Kind.BURROW:
			return _render(0.4, _burrow)
		NoiseEvent.Kind.DASH:
			return _render(0.5, _dash)
	return _render(0.3, _dig)


static func _ping(time: float, _noise: float) -> float:
	return sin(TAU * (720.0 * time - 180.0 * time * time)) * exp(-6.0 * time) * 0.6


static func _drain(time: float, noise: float) -> float:
	var bubble := sin(TAU * (300.0 + 220.0 * sin(TAU * 9.0 * time)) * time)
	return (bubble * 0.4 + noise * 0.15) * sin(PI * time / 0.35)


static func _step(time: float, noise: float) -> float:
	return (sin(TAU * 62.0 * time) * 0.8 + noise * 0.2) * exp(-22.0 * time)


static func _burrow(time: float, noise: float) -> float:
	return noise * 0.7 * sin(PI * time / 0.4)


static func _dash(time: float, noise: float) -> float:
	return (noise * 0.9 + sin(TAU * 90.0 * time) * 0.3) * exp(-6.0 * time)


static func _dig(time: float, noise: float) -> float:
	var growl := signf(sin(TAU * 47.0 * time)) * 0.3
	return (noise * 0.5 + growl) * sin(PI * time / 0.3) * 0.8


static func _render(seconds: float, wave: Callable) -> AudioStreamWAV:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	var samples := int(seconds * RATE)
	var data := PackedByteArray()
	data.resize(samples * 2)
	var smooth := 0.0
	for index: int in samples:
		smooth = lerpf(smooth, rng.randf_range(-1.0, 1.0), 0.25)
		var time := float(index) / RATE
		# A short fade at the end avoids a click.
		var tail := minf(1.0, (seconds - time) / 0.02)
		var value: float = wave.call(time, smooth)
		data.encode_s16(index * 2, int(clampf(value * tail, -1.0, 1.0) * 32767.0))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = RATE
	stream.data = data
	return stream
