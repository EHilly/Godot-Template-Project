shader_type canvas_item;

uniform float progress : hint_range(0.0, 1.0) = 1.0;

uniform bool is_atlas_texture = false;
uniform vec2 atlas_size = vec2(1, 1);
uniform vec2 region_size = vec2(1, 1);
uniform vec2 region_top_left_coordinates = vec2(0, 0);

vec2 get_uv_normalized_to_atlas_region(vec2 uv) {
	if (is_atlas_texture) {
		vec2 region_top_left_uv = region_top_left_coordinates / atlas_size;
		vec2 region_size_in_uv_units = region_size / atlas_size;
		
		vec2 uv_relative_to_top_left_of_region = uv - region_top_left_uv;
		vec2 normalized_coordinates_within_region = uv_relative_to_top_left_of_region / region_size_in_uv_units;
		return normalized_coordinates_within_region;
	} else {
		return uv;
	}
}

void fragment() {
	vec2 corrected_uv = get_uv_normalized_to_atlas_region(UV);
	vec2 uv_relative_to_center = corrected_uv - vec2(0.5, 0.5);
	
	float angle = atan(uv_relative_to_center.y, uv_relative_to_center.x); //yields values from -PI to PI
	float positive_angle = (angle + PI); //Get it within the range [0, 2PI]
	float shifted_angle = mod(positive_angle+(1.5*PI), (2.0*PI)); //shift the angle 90 degrees clockwise, then normalize back to the range [0, 2PI]
	float angle_as_ratio_of_full_circle = shifted_angle / (2.0 * PI);

	if (COLOR.a > 0.0) {
		if (angle_as_ratio_of_full_circle <= progress) {
			COLOR.a = 1.0;
		} else {
			COLOR.a = 0.0;
		}
	}
	
}
