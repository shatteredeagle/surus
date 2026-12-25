shader_type canvas_item;
// A soft frame of colour. The middle of the screen always stays clear.

uniform vec4 edge_color : source_color = vec4(1.0);
uniform float strength = 0.0;

void fragment() {
	vec2 out_from_middle = abs(UV - 0.5) * 2.0;
	float edge = smoothstep(0.78, 1.15, length(pow(out_from_middle, vec2(4.0))));
	COLOR = vec4(edge_color.rgb, edge * strength);
}
