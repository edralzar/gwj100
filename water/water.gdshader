shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

uniform bool first = true;
uniform vec4 first_color : source_color = vec4(1.0, 0.0, 0.0, 1.0); //red
uniform bool second = true;
uniform vec4 second_color : source_color  = vec4(1.0, 1.0, 0.0, 1.0); //yellow
uniform bool third = true;
uniform vec4 third_color : source_color  = vec4(0.0, 1.0, 0.0, 1.0); //green
uniform bool fourth = true;
uniform vec4 fourth_color : source_color  = vec4(1.0, 0.0, 1.0, 1.0); //pink


uniform vec4 water_off_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec4 water_on_color : source_color = vec4(0.0, 0.0, 1.0, 1.0);

const float tolerance = 0.5;
const vec4 black = vec4(0.0, 0.0, 0.0, 1.0);


bool close(vec4 input, vec4 target, float d) {
    return input.r > target.r - d/2.0 && input.r <= target.r + d/2.0
		&& input.g > target.g - d/2.0  && input.g <= target.g + d/2.0
		&& input.b > target.b - d/2.0  && input.b <= target.b + d/2.0;
}

void fragment() {
	if (close(COLOR, first_color, tolerance))
		if (first) COLOR = water_on_color; else COLOR = water_off_color;
	else if (close(COLOR, second_color, tolerance))
		if (second) COLOR = water_on_color; else COLOR = water_off_color;
	else if (close(COLOR, third_color, tolerance))
		if (third) COLOR = water_on_color; else COLOR = water_off_color;
	else if (close(COLOR, fourth_color, tolerance))
		if (fourth) COLOR = water_on_color; else COLOR = water_off_color;
	else COLOR = COLOR;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
