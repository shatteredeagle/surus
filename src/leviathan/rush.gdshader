shader_type canvas_item;
// What rushing sand does to the senses: the edges go dark, and streaks of sand run outward
// over them. The middle always stays clear.

uniform float strength = 0.0;
uniform float travel = 0.0;
uniform vec3 streak_color : source_color = vec3(0.95, 0.72, 0.42);

float hash(float n) {
	return fract(sin(n * 127.1) * 43758.5453);
}

void fragment() {
	vec2 out_from_middle = (UV - 0.5) * 2.0;
	float far = length(out_from_middle);
	float edge = smoothstep(mix(1.3, 0.55, strength), 1.35, far) * step(0.001, strength);
	float ray = (atan(out_from_middle.y, out_from_middle.x) / 6.28318 + 0.5) * 220.0;
	float lane = floor(ray);
	float along = fract(far * 1.2 - travel * mix(0.7, 1.3, hash(lane)) + hash(lane + 9.0));
	float streak = smoothstep(0.72, 0.95, along) * smoothstep(1.0, 0.95, along);
	streak *= smoothstep(0.5, 0.1, abs(fract(ray) - 0.5)) * step(0.55, hash(lane + 31.0));
	float shown = streak * edge * strength * 0.3;
	COLOR = vec4(streak_color * shown, max(edge * strength * 0.9, shown));
}
