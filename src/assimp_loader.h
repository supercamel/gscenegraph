#pragma once

#ifdef __cplusplus
extern "C" {
#endif

typedef struct _GsgLoadedModel GsgLoadedModel;

int gsg_assimp_is_available (void);
GsgLoadedModel *gsg_assimp_load_model (const char *path);
void gsg_loaded_model_free (GsgLoadedModel *model);

const char *gsg_loaded_model_get_error (GsgLoadedModel *model);
int gsg_loaded_model_get_mesh_count (GsgLoadedModel *model);
const char *gsg_loaded_model_get_mesh_name (GsgLoadedModel *model, int mesh_index);
int gsg_loaded_model_get_mesh_float_count (GsgLoadedModel *model, int mesh_index);
float gsg_loaded_model_get_mesh_float (GsgLoadedModel *model, int mesh_index, int float_index);
float gsg_loaded_model_get_mesh_material_albedo (GsgLoadedModel *model, int mesh_index, int channel);
float gsg_loaded_model_get_mesh_material_specular (GsgLoadedModel *model, int mesh_index, int channel);
float gsg_loaded_model_get_mesh_material_emission (GsgLoadedModel *model, int mesh_index, int channel);
float gsg_loaded_model_get_mesh_material_shininess (GsgLoadedModel *model, int mesh_index);
float gsg_loaded_model_get_mesh_material_metallic (GsgLoadedModel *model, int mesh_index);
float gsg_loaded_model_get_mesh_material_roughness (GsgLoadedModel *model, int mesh_index);
const char *gsg_loaded_model_get_mesh_material_texture_path (GsgLoadedModel *model, int mesh_index);

int gsg_loaded_model_get_node_count (GsgLoadedModel *model);
const char *gsg_loaded_model_get_node_name (GsgLoadedModel *model, int node_index);
int gsg_loaded_model_get_node_parent_index (GsgLoadedModel *model, int node_index);
int gsg_loaded_model_get_node_mesh_count (GsgLoadedModel *model, int node_index);
int gsg_loaded_model_get_node_mesh_index (GsgLoadedModel *model, int node_index, int mesh_slot);
float gsg_loaded_model_get_node_position (GsgLoadedModel *model, int node_index, int axis);
float gsg_loaded_model_get_node_rotation (GsgLoadedModel *model, int node_index, int axis);
float gsg_loaded_model_get_node_scale (GsgLoadedModel *model, int node_index, int axis);

int gsg_loaded_model_get_animation_count (GsgLoadedModel *model);
const char *gsg_loaded_model_get_animation_name (GsgLoadedModel *model, int animation_index);
double gsg_loaded_model_get_animation_duration (GsgLoadedModel *model, int animation_index);
double gsg_loaded_model_get_animation_ticks_per_second (GsgLoadedModel *model, int animation_index);
int gsg_loaded_model_get_animation_channel_count (GsgLoadedModel *model, int animation_index);
const char *gsg_loaded_model_get_animation_channel_node_name (GsgLoadedModel *model, int animation_index, int channel_index);

int gsg_loaded_model_get_position_key_count (GsgLoadedModel *model, int animation_index, int channel_index);
double gsg_loaded_model_get_position_key_time (GsgLoadedModel *model, int animation_index, int channel_index, int key_index);
float gsg_loaded_model_get_position_key_value (GsgLoadedModel *model, int animation_index, int channel_index, int key_index, int axis);

int gsg_loaded_model_get_rotation_key_count (GsgLoadedModel *model, int animation_index, int channel_index);
double gsg_loaded_model_get_rotation_key_time (GsgLoadedModel *model, int animation_index, int channel_index, int key_index);
float gsg_loaded_model_get_rotation_key_value (GsgLoadedModel *model, int animation_index, int channel_index, int key_index, int axis);

int gsg_loaded_model_get_scaling_key_count (GsgLoadedModel *model, int animation_index, int channel_index);
double gsg_loaded_model_get_scaling_key_time (GsgLoadedModel *model, int animation_index, int channel_index, int key_index);
float gsg_loaded_model_get_scaling_key_value (GsgLoadedModel *model, int animation_index, int channel_index, int key_index, int axis);

#ifdef __cplusplus
}
#endif
