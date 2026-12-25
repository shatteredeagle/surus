// Shared echo lighting. Each ping is a growing sphere: a point lights up when the front
// reaches it, then fades. Expanding scan rings are an established technique; this version
// works per surface and keeps the last MAX_PINGS pings so that echoes can overlap.
const int MAX_PINGS = 32;

uniform vec4 ping_origin_time[MAX_PINGS]; // xyz origin, w start time
uniform vec4 ping_reach_strength[MAX_PINGS]; // x reach, y strength
uniform int ping_count = 0;
uniform float now = 0.0;
uniform float ping_speed = 38.0;
uniform float echo_fade = 4.0; // zero or less: never fades
uniform float ambient = 0.02;

float fade_for(float age, float seconds) {
	return seconds <= 0.0 ? 1.0 : pow(clamp(1.0 - age / seconds, 0.0, 1.0), 1.5);
}

// x: lasting echo brightness, y: bright flash of the passing front.
vec2 echo_at(vec3 world, float longest_fade, float reach_scale) {
	vec2 light = vec2(0.0);
	float seconds = echo_fade;
	if (longest_fade > 0.0) {
		seconds = seconds <= 0.0 ? longest_fade : min(seconds, longest_fade);
	}
	for (int i = 0; i < ping_count; i++) {
		float dist = distance(world, ping_origin_time[i].xyz);
		float reach = ping_reach_strength[i].x * reach_scale;
		float age = now - ping_origin_time[i].w - dist / ping_speed;
		if (dist < reach && age >= 0.0) {
			float edge = 1.0 - smoothstep(0.6, 1.0, dist / reach);
			float strength = ping_reach_strength[i].y * mix(0.25, 1.0, edge);
			light.x = max(light.x, strength * fade_for(age, seconds));
			light.y = max(light.y, strength * smoothstep(0.12, 0.0, age));
		}
	}
	return light;
}

float hash13(vec3 p) {
	p = fract(p * 0.1031);
	p += dot(p, p.zyx + 31.32);
	return fract((p.x + p.y) * p.z);
}

// One layer of round grains, one at a random spot in each cell.
float grain_layer(vec3 world, float cell) {
	vec3 scaled = world / cell;
	vec3 corner = floor(scaled);
	vec3 spot = vec3(hash13(corner), hash13(corner + 17.3), hash13(corner + 41.7)) * 0.5 + 0.25;
	return smoothstep(0.5, 0.2, distance(scaled - corner, spot));
}

// Grains fixed to the world, so echoes look like sand settling on a shape. Two sizes are
// blended by distance, which keeps grains about the same size on screen near and far.
float grain(vec3 world, float view_distance) {
	float level = log2(max(view_distance, 0.5) * 0.011);
	float size = exp2(floor(level));
	return mix(grain_layer(world, size), grain_layer(world, size * 2.0), fract(level));
}

// The browser's Compatibility renderer draws these unshaded colours straight to the screen,
// without the last step that brightens dark tones. Doing that step on the light alone keeps
// the hue the same as in the desktop renderer.
float screen_light(float light) {
#if CURRENT_RENDERER == RENDERER_COMPATIBILITY
	return pow(max(light, 0.0), 1.0 / 2.2);
#else
	return light;
#endif
}
