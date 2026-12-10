shader_type canvas_item;

uniform vec4 flash_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform float intensity : hint_range(0.0, 1.0) = 0.0;

void fragment(){
	COLOR = flash_color * intensity;
}
