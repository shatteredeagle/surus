class_name PlaceholderSounds
extends RefCounted
## Makes simple stand-in sounds from maths, so there is no outside audio to license.
## The final soundscape replaces them.

const RATE := 22050


static func make(kind: NoiseEvent.Kind) -> AudioStreamWAV:
	var recipes: Dictionary[NoiseEvent.Kind, Array] = {
		NoiseEvent.Kind.PING: [0.7, _ping],
		NoiseEvent.Kind.DIG: [0.55, _dig],
		NoiseEvent.Kind.DRAIN: [0.35, _drain],
		NoiseEvent.Kind.FOOTSTEP: [0.22, _step],
		NoiseEvent.Kind.BURROW: [0.4, _burrow],
		NoiseEvent.Kind.DASH: [0.5, _dash],
		NoiseEvent.Kind.RING: [1.4, _ring],
		NoiseEvent.Kind.ECHO: [1.0, _echo],
		NoiseEvent.Kind.RUMBLE: [1.0, _rumble],
		NoiseEvent.Kind.CREAK: [0.9, _creak],
		NoiseEvent.Kind.HUM: [1.5, _hum],
		NoiseEvent.Kind.CALL: [2.0, _call],
		NoiseEvent.Kind.MACHINE: [0.8, _machine],
		NoiseEvent.Kind.SWIM: [0.9, _swim],
		NoiseEvent.Kind.GULP: [0.25, _gulp],
	}
	var recipe: Array = recipes[kind]
	return _render(recipe[0] as float, recipe[1] as Callable)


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


static func _ring(time: float, _noise: float) -> float:
	var hum := sin(TAU * 110.0 * time) * 0.6 + sin(TAU * 166.0 * time) * 0.4
	return hum * exp(-2.2 * time) * minf(time / 0.02, 1.0)


static func _echo(time: float, _noise: float) -> float:
	var beat := 0.5 + 0.5 * cos(TAU * 7.0 * time)
	return sin(TAU * (620.0 * time - 120.0 * time * time)) * exp(-3.0 * time) * beat


static func _rumble(time: float, noise: float) -> float:
	return (noise * 0.9 + sin(TAU * 38.0 * time) * 0.4) * sin(PI * time)


## A slow, rough groan, like stone about to slip. High enough for small speakers.
static func _creak(time: float, noise: float) -> float:
	var phase := TAU * (420.0 * time + 12.0 * sin(TAU * 1.4 * time))
	var grip := maxf(0.0, sin(TAU * 19.0 * time + 2.0 * sin(TAU * 3.0 * time)))
	var tone := sin(phase) * 0.45 + sin(phase * 1.56) * 0.3 + noise * 0.15
	return tone * grip * sin(PI * time / 0.9)


## Food: thousands of tiny clicks over a soft chord.
static func _hum(time: float, noise: float) -> float:
	var chord := sin(TAU * 392.0 * time) * 0.2 + sin(TAU * 494.0 * time) * 0.14
	var clicks := noise * maxf(0.0, sin(TAU * 31.0 * time) * sin(TAU * 47.0 * time)) * 1.6
	return (chord + clicks) * sin(PI * time / 1.5)


## A creature: one long note that slides down.
static func _call(time: float, _noise: float) -> float:
	var phase := TAU * (420.0 * time - 55.0 * time * time) + 1.5 * sin(TAU * 5.0 * time)
	return (sin(phase) * 0.5 + sin(phase * 2.0) * 0.15) * sin(PI * time / 2.0)


## A machine: a thud with a clank in it.
static func _machine(time: float, noise: float) -> float:
	var thud := sin(TAU * 58.0 * time) * exp(-9.0 * time) * 0.8
	var clank := (sin(TAU * 830.0 * time) + sin(TAU * 1270.0 * time)) * exp(-14.0 * time) * 0.22
	return thud + clank + noise * exp(-18.0 * time) * 0.4


static func _swim(time: float, noise: float) -> float:
	return (noise * 0.8 + sin(TAU * 44.0 * time) * 0.4) * sin(PI * time / 0.9)


static func _gulp(time: float, noise: float) -> float:
	return (sin(TAU * (260.0 * time + 500.0 * time * time)) * 0.5 + noise * 0.4) * exp(-9.0 * time)


static func _dig(time: float, noise: float) -> float:
	# The scrape is high enough for laptop speakers, which hardly play the growl.
	var growl := signf(sin(TAU * 47.0 * time)) * 0.24
	var scrape := noise * (1.0 + 0.6 * sin(TAU * 23.0 * time))
	return (scrape + growl) * sin(PI * time / 0.55) * 0.8


## Endless rushing sand. The end is blended into the start, so the loop has no click.
static func rushing() -> AudioStreamWAV:
	var stream := _render(4.0, func(_time: float, noise: float) -> float: return noise * 0.8)
	var data := stream.data
	var blend := RATE / 2
	var length := data.size() / 2 - blend
	for index: int in blend:
		var part := float(index) / blend
		var start := data.decode_s16(index * 2) * sqrt(part)
		var end := data.decode_s16((length + index) * 2) * sqrt(1.0 - part)
		data.encode_s16(index * 2, clampi(roundi(start + end), -32768, 32767))
	data.resize(length * 2)
	stream.data = data
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_end = length
	return stream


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
