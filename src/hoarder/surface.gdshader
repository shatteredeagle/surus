shader_type spatial;
render_mode unshaded, cull_disabled;
// The desert surface seen from below: a faint ceiling that ripples where feet land and bulges
// above the hoarder. Homemade: see decision-004 and card SURUS-015.

#include "../sound/echo.gdshaderinc"

const int MAX_STEPS = 32;

uniform vec4 step_place_time[MAX_STEPS]; // xz place, z start time, w strength
uniform int step_count = 0;
uniform vec3 hoarder_position = vec3(0.0, -1000.0, 0.0);
uniform float bulge_height = 0.0;
uniform float bulge_width = 4.0;
uniform vec3 surface_color : source_color = vec3(0.95, 0.72, 0.42);
uniform float base_glow = 0.05;
uniform float near_glow = 0.3;
uniform float ripple_speed = 5.0;
uniform float ripple_seconds = 2.4;

varying vec3 world;

float ripple(vec2 place) {
	float total = 0.0;
	for (int i = 0; i < step_count; i++) {
		float age = now - step_place_time[i].z;
		if (age < 0.0 || age > ripple_seconds) {
			continue;
		}
		float gap = distance(place, step_place_time[i].xy) - age * ripple_speed;
		float fade = 1.0 - age / ripple_seconds;
		total += step_place_time[i].w * fade * fade * exp(-gap * gap * 3.0);
	}
	return total;
}

float smooth_noise(vec2 p) {
	vec2 cell = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash13(vec3(cell, 1.0));
	float b = hash13(vec3(cell + vec2(1.0, 0.0), 1.0));
	float c = hash13(vec3(cell + vec2(0.0, 1.0), 1.0));
	float d = hash13(vec3(cell + vec2(1.0, 1.0), 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float mound(vec2 place) {
	float gap = distance(place, hoarder_position.xz);
	return bulge_height * exp(-gap * gap / (bulge_width * bulge_width));
}

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float lift = mound(world.xz) + ripple(world.xz) * 0.35;
	VERTEX.y += lift;
	world.y += lift;
}

void fragment() {
	// Long wind ridges, so the ceiling has a direction and a texture the floor does not.
	float bend = smooth_noise(world.xz * unit_scale * 0.06) * 14.0;
	float ridge = pow(0.5 + 0.5 * sin((world.x * 0.55 + world.z * 0.18) * unit_scale + bend), 5.0);
	float depth = max(-hoarder_position.y, 0.0) * unit_scale;
	float near = exp(-distance(world.xz, hoarder_position.xz) * unit_scale * 0.07) * exp(-depth * 0.09);
	float light = (base_glow + near_glow * near) * (0.3 + 0.7 * ridge);
	light += ripple(world.xz) * 0.9;
	light *= 1.0 + mound(world.xz) * 1.2;
	light += echo_at(world, 2.0, 1.0).x * 0.12;
	light *= mix(0.55, 1.3, grain(world, length(VERTEX))) * exp(-length(VERTEX) * unit_scale * 0.012);
	float ring = ring_light(world) * 0.3;
	ALBEDO = surface_color * screen_light(light) + ring_color * screen_light(ring);
}
