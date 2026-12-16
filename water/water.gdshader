shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

uniform bool first;
uniform bool second;
uniform bool third;
uniform bool fourth;
uniform vec4 empty_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);

const vec4 first_red = vec4(1.0, 0.0, 0.0, 1.0);
const vec4 second_yellow = vec4(1.0, 1.0, 0.0, 1.0);
const vec4 third_green = vec4(0.0, 1.0, 0.0, 1.0);
const vec4 fourth_pink = vec4(1.0, 0.0, 1.0, 1.0);

const float tolerance = 0.5;

const vec4 blue = vec4(0.0, 0.0, 1.0, 1.0);
const vec4 black = vec4(0.0, 0.0, 0.0, 1.0);


bool close(vec4 input, vec4 target, float d) {
    return input.r > target.r - d/2.0 && input.r <= target.r + d/2.0
		&& input.g > target.g - d/2.0  && input.g <= target.g + d/2.0
		&& input.b > target.b - d/2.0  && input.b <= target.b + d/2.0;
}

void fragment() {
	if (close(COLOR, first_red, tolerance))
		if (first) COLOR = blue; else COLOR = empty_color;
	else if (close(COLOR, second_yellow, tolerance))
		if (second) COLOR = blue; else COLOR = empty_color;
	else if (close(COLOR, third_green, tolerance))
		if (third) COLOR = blue; else COLOR = empty_color;
	else if (close(COLOR, fourth_pink, tolerance))
		if (fourth) COLOR = blue; else COLOR = empty_color;
	else if (COLOR.a > 0.5 && COLOR.a < 1.1)
		COLOR = black;
	else COLOR = COLOR;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
