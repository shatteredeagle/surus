shader_type spatial;
render_mode unshaded;
// Any solid thing underground. Dark until sound reaches it.

#include "echo.gdshaderinc"

// The leviathan's own rumble: it shows rock close to it while it moves.
uniform vec3 rumble_place = vec3(0.0);
uniform float rumble_reach = 0.0;
uniform float rumble_strength = 0.0;

instance uniform vec4 echo_color : source_color = vec4(0.55, 0.62, 0.75, 1.0);
instance uniform float echo_boost = 1.0;
// Things that answer pings from farther away than rock does.
instance uniform float reach_scale = 1.0;
// Moving things fade within this time even when echoes last forever, or a single ping would
// track them live.
instance uniform float longest_fade = 0.0;
// Light from the thing's own noise: x when it was heard, y how loudly.
instance uniform vec2 own_noise = vec2(-1000.0, 0.0);
instance uniform float own_noise_fade = 1.2;
instance uniform float glow = 0.0;
// 0 hides it even from the faint light around the hoarder.
instance uniform float ambient_share = 1.0;

varying vec3 world;

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

// Slow waves run outward, so it reads as shaking sand and not as a lamp.
float rumble_light() {
	if (rumble_strength <= 0.0) {
		return 0.0;
	}
	float gap = distance(world, rumble_place);
	float wave = 0.65 + 0.35 * sin(gap * unit_scale * 3.0 - now * 7.0);
	return rumble_strength * smoothstep(rumble_reach, rumble_reach * 0.15, gap) * wave;
}

void fragment() {
	float facing = clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0);
	float shape = mix(0.35, 1.0, facing) + 0.9 * pow(1.0 - facing, 3.0);
	vec2 echo = echo_at(world, longest_fade, reach_scale);
	float own = own_noise.y * fade_for(max(now - own_noise.x, 0.0), own_noise_fade);
	float speckle = mix(0.3, 1.25, grain(world, length(VERTEX)));
	float lit = (echo.x * echo_boost + own) * shape * speckle + echo.y * 0.8 * min(echo_boost, 1.0);
	float nearby = ambient * shape * exp(-length(VERTEX) * unit_scale * 0.14) * ambient_share;
	nearby += rumble_light() * shape * speckle * ambient_share;
	vec3 color = echo_color.rgb * screen_light(lit + nearby + glow * shape * shape);
	float ring = ring_light(world) * shape * speckle;
	ALBEDO = color + mix(ring_color, echo_color.rgb, 0.3) * screen_light(ring);
}
