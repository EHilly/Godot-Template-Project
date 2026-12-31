class_name AtlasShaderParameters
extends Node

#If you use a shader on an AtlasTexture, the UV is given relative to the entire atlas
#The shader code in the commented-out block below normalizes the UV to the region
#But of course, that requires passing some parameters into the shader

func set_shader_parameters_based_on_texture(shader_material: ShaderMaterial, atlas_texture: AtlasTexture):
	shader_material.set_shader_parameter("is_atlas_texture", true)
	shader_material.set_shader_parameter("atlas_size", atlas_texture.get_size())
	shader_material.set_shader_parameter("region_size", atlas_texture.region.size)
	shader_material.set_shader_parameter("region_top_left_coordinates", atlas_texture.region.position)

'''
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
'''
