shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled;
// The moving edge of a hunter's noise: a bubble that is only bright at its rim.

#include "echo.gdshaderinc"

instance uniform float strength = 0.0;

void fragment() {
	float facing = abs(dot(normalize(NORMAL), normalize(VIEW)));
	float rim = pow(1.0 - facing, 5.0) * 0.5 + 0.012;
	ALBEDO = ring_color * screen_light(rim * strength);
}
