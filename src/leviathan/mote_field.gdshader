shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled;
// Food. Each mote is a soft dot that shows when its field hums or when a ping reaches it.

#include "../sound/echo.gdshaderinc"

instance uniform vec2 own_noise = vec2(-1000.0, 0.0);
instance uniform float own_noise_fade = 2.4;
uniform vec3 food_color : source_color = vec3(0.55, 0.95, 0.4);
uniform float mote_size = 1.1;

varying float light;

void vertex() {
	// x: when an eaten mote is back. y: a random number for each mote.
	float grown = smoothstep(INSTANCE_CUSTOM.x, INSTANCE_CUSTOM.x + 3.0, now + 3.0);
	if (now < INSTANCE_CUSTOM.x) {
		grown = 0.0;
	}
	vec3 center = MODEL_MATRIX[3].xyz;
	float turn = INSTANCE_CUSTOM.y * 6.283;
	center += vec3(sin(now * 0.7 + turn), cos(now * 0.5 + turn * 2.0), sin(now * 0.6 + turn * 3.0));
	float own = own_noise.y * fade_for(max(now - own_noise.x, 0.0), own_noise_fade);
	light = own + echo_at(center, 0.0, 1.0).x;
	vec4 seen = VIEW_MATRIX * vec4(center, 1.0);
	seen.xy += VERTEX.xy * mote_size * grown * mix(0.6, 1.3, INSTANCE_CUSTOM.y);
	POSITION = PROJECTION_MATRIX * seen;
}

void fragment() {
	float edge = clamp(1.0 - length(UV - 0.5) * 2.0, 0.0, 1.0);
	ALBEDO = food_color * screen_light(light * edge);
}
