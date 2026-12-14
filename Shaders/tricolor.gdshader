shader_type canvas_item;

uniform vec3 red_color: source_color = vec3( 1.0, 0.0, 0.0 );
uniform vec3 green_color: source_color = vec3( 0.0, 1.0, 0.0 );
uniform vec3 blue_color: source_color = vec3( 0.0, 0.0, 1.0 );

varying vec4 modulate;

void vertex() {
	modulate = COLOR;
}

void fragment() {
	vec4 base_color = texture( TEXTURE, UV );
	vec3 modified_color = vec3( 1.0 );
	
	modified_color = ( red_color * base_color.r ) + ( green_color * base_color.g ) + ( blue_color * base_color.b );
	
	COLOR = vec4( modified_color, base_color.a ) * modulate;
}
