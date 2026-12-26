shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled;
// Specks that fill a box around the camera and wrap round as it moves, so a few make an
// endless cloud. Games in space use the same trick for dust, to show speed in the dark.

#include "../sound/screen_light.gdshaderinc"

uniform float box_size = 260.0;
uniform float speck_size = 0.35;
uniform vec3 speck_color : source_color = vec3(0.95, 0.72, 0.42);
uniform float brightness = 0.25;

varying float shown;

void vertex() {
	vec3 from_camera = mod(MODEL_MATRIX[3].xyz - CAMERA_POSITION_WORLD, box_size) - box_size * 0.5;
	vec3 center = CAMERA_POSITION_WORLD + from_camera;
	float gap = length(from_camera);
	shown = smoothstep(box_size * 0.5, box_size * 0.3, gap) * smoothstep(4.0, 15.0, gap);
	shown *= step(center.y, -0.5);
	vec4 seen = VIEW_MATRIX * vec4(center, 1.0);
	seen.xy += VERTEX.xy * speck_size;
	POSITION = PROJECTION_MATRIX * seen;
}

void fragment() {
	float edge = clamp(1.0 - length(UV - 0.5) * 2.0, 0.0, 1.0);
	ALBEDO = speck_color * screen_light(brightness * edge * shown);
}
