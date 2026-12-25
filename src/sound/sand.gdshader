shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled;
// Special sand that can be swum through: loose grains that sound lights up. It only ever adds
// light, so it never hides what is behind it.

#include "echo.gdshaderinc"

instance uniform vec4 echo_color : source_color = vec4(1.0);
instance uniform float echo_boost = 1.0;
instance uniform vec3 flow = vec3(0.0);
instance uniform vec2 own_noise = vec2(-1000.0, 0.0);

varying vec3 world;

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec2 echo = echo_at(world, 3.0, 1.0);
	float own = own_noise.y * fade_for(max(now - own_noise.x, 0.0), 1.2);
	float speck = smoothstep(0.45, 0.85, grain(world - flow * now, length(VERTEX)));
	ALBEDO = echo_color.rgb * screen_light((echo.x + echo.y * 0.5) * echo_boost + own) * (speck * 0.8 + 0.12);
}
