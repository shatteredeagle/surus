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

// Ripples from hunters. A separate short list, so they never crowd out pings.
const int MAX_RINGS = 8;
uniform vec4 ring_origin_time[MAX_RINGS]; // xyz origin, w start time
uniform vec4 ring_reach_strength[MAX_RINGS]; // x reach, y strength
uniform int ring_count = 0;
uniform float ring_speed = 12.0;
uniform float ring_fade = 1.5;
uniform float ring_brightness = 0.8;
uniform vec3 ring_color : source_color = vec3(1.0, 0.24, 0.16);

// Curtains of dense sand that stop light from pings and ripples.
const int MAX_WALLS = 4;
uniform vec4 wall_ends[MAX_WALLS]; // xz of one end, xz of the other
uniform vec2 wall_heights[MAX_WALLS]; // bottom, top
uniform int wall_count = 0;

float cross2(vec2 a, vec2 b) {
	return a.x * b.y - a.y * b.x;
}

// The same test as SoundWall.is_between.
bool is_walled_off(vec3 one, vec3 other) {
	vec2 way = other.xz - one.xz;
	for (int i = 0; i < wall_count; i++) {
		vec2 along = wall_ends[i].zw - wall_ends[i].xy;
		vec2 gap = wall_ends[i].xy - one.xz;
		float turn = cross2(way, along);
		if (abs(turn) < 0.0001) {
			continue;
		}
		float share = cross2(gap, along) / turn;
		float place = cross2(gap, way) / turn;
		float height = mix(one.y, other.y, share);
		if (share > 0.0 && share < 1.0 && place >= 0.0 && place <= 1.0
				&& height >= wall_heights[i].x && height <= wall_heights[i].y) {
			return true;
		}
	}
	return false;
}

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
		bool lit = dist < reach && age >= 0.0 && (seconds <= 0.0 || age < seconds);
		if (lit && !is_walled_off(ping_origin_time[i].xyz, world)) {
			float edge = 1.0 - smoothstep(0.6, 1.0, dist / reach);
			float strength = ping_reach_strength[i].y * mix(0.25, 1.0, edge);
			light.x = max(light.x, strength * fade_for(age, seconds));
			light.y = max(light.y, strength * smoothstep(0.12, 0.0, age));
		}
	}
	return light;
}

// What hunters' ripples light up here: a flash as the edge passes, then a short fade.
float ring_light(vec3 world) {
	float light = 0.0;
	for (int i = 0; i < ring_count; i++) {
		float dist = distance(world, ring_origin_time[i].xyz);
		float reach = ring_reach_strength[i].x;
		float age = now - ring_origin_time[i].w - dist / ring_speed;
		if (dist < reach && age >= 0.0 && !is_walled_off(ring_origin_time[i].xyz, world)) {
			float edge = 1.0 - smoothstep(0.5, 1.0, dist / reach);
			float shown = 0.6 * fade_for(age, ring_fade) + 0.6 * smoothstep(0.15, 0.0, age);
			light = max(light, ring_reach_strength[i].y * edge * shown);
		}
	}
	return light * ring_brightness;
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
