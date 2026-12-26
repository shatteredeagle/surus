shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled;
// A soft round glow that always faces the camera. Rock in front hides its middle, and the rest
// spills past the edge. Billboard halos like this are an established way to fake glow.

#include "screen_light.gdshaderinc"

instance uniform vec4 halo_color : source_color = vec4(1.0);
instance uniform float strength = 0.0;

void vertex() {
	MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0], INV_VIEW_MATRIX[1],
			INV_VIEW_MATRIX[2], MODEL_MATRIX[3]);
}

void fragment() {
	float edge = clamp(1.0 - length(UV - 0.5) * 2.0, 0.0, 1.0);
	ALBEDO = halo_color.rgb * screen_light(strength * edge * edge);
}
