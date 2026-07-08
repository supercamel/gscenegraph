#include "assimp_loader.h"

#include <math.h>
#include <stdlib.h>
#include <string.h>

#ifdef HAVE_ASSIMP
#include <assimp/cimport.h>
#include <assimp/material.h>
#include <assimp/postprocess.h>
#include <assimp/scene.h>
#endif

typedef struct {
    char *name;
    float *vertices;
    int float_count;
    float albedo[4];
    float specular[4];
    float emission[4];
    float shininess;
    float metallic;
    float roughness;
    char *texture_path;
} GsgLoadedMesh;

typedef struct {
    char *name;
    int parent_index;
    int *mesh_indices;
    int mesh_count;
    float position[3];
    float rotation[3];
    float scale[3];
} GsgLoadedNode;

typedef struct {
    double time;
    float value[3];
} GsgVectorKey;

typedef struct {
    char *node_name;
    GsgVectorKey *position_keys;
    int position_key_count;
    GsgVectorKey *rotation_keys;
    int rotation_key_count;
    GsgVectorKey *scaling_keys;
    int scaling_key_count;
} GsgLoadedChannel;

typedef struct {
    char *name;
    double duration;
    double ticks_per_second;
    GsgLoadedChannel *channels;
    int channel_count;
} GsgLoadedAnimation;

struct _GsgLoadedModel {
    char *error;
    GsgLoadedMesh *meshes;
    int mesh_count;
    GsgLoadedNode *nodes;
    int node_count;
    GsgLoadedAnimation *animations;
    int animation_count;
};

static char *
gsg_strdup (const char *value)
{
    if (!value) {
        return NULL;
    }

    size_t len = strlen (value);
    char *copy = (char *) malloc (len + 1);
    if (!copy) {
        return NULL;
    }

    memcpy (copy, value, len + 1);
    return copy;
}

#ifdef HAVE_ASSIMP
static char *
gsg_assimp_string_dup (const struct aiString *value)
{
    if (!value || value->length == 0 || !value->data[0]) {
        return NULL;
    }

    return gsg_strdup (value->data);
}

static void
gsg_quaternion_to_euler (const struct aiQuaternion *q, float out[3])
{
    double w = q->w;
    double x = q->x;
    double y = q->y;
    double z = q->z;

    double sinr_cosp = 2.0 * (w * x + y * z);
    double cosr_cosp = 1.0 - 2.0 * (x * x + y * y);
    double roll = atan2 (sinr_cosp, cosr_cosp);

    double sinp = 2.0 * (w * y - z * x);
    double pitch;
    if (fabs (sinp) >= 1.0) {
        pitch = sinp < 0.0 ? -1.5707963267948966 : 1.5707963267948966;
    } else {
        pitch = asin (sinp);
    }

    double siny_cosp = 2.0 * (w * z + x * y);
    double cosy_cosp = 1.0 - 2.0 * (y * y + z * z);
    double yaw = atan2 (siny_cosp, cosy_cosp);

    out[0] = (float) roll;
    out[1] = (float) pitch;
    out[2] = (float) yaw;
}

static int
gsg_count_nodes (const struct aiNode *node)
{
    if (!node) {
        return 0;
    }

    int count = 1;
    for (unsigned int i = 0; i < node->mNumChildren; i++) {
        count += gsg_count_nodes (node->mChildren[i]);
    }
    return count;
}

static void
gsg_copy_nodes (GsgLoadedModel *model, const struct aiNode *node, int parent_index, int *cursor)
{
    if (!model || !node || !cursor) {
        return;
    }

    int node_index = (*cursor)++;
    GsgLoadedNode *out = &model->nodes[node_index];
    struct aiVector3D scale = { 1.0f, 1.0f, 1.0f };
    struct aiQuaternion rotation = { 1.0f, 0.0f, 0.0f, 0.0f };
    struct aiVector3D position = { 0.0f, 0.0f, 0.0f };

    out->name = gsg_assimp_string_dup (&node->mName);
    out->parent_index = parent_index;
    out->mesh_count = (int) node->mNumMeshes;
    if (out->mesh_count > 0) {
        out->mesh_indices = (int *) calloc ((size_t) out->mesh_count, sizeof (int));
        for (int i = 0; i < out->mesh_count; i++) {
            out->mesh_indices[i] = (int) node->mMeshes[i];
        }
    }

    aiDecomposeMatrix (&node->mTransformation, &scale, &rotation, &position);
    out->position[0] = position.x;
    out->position[1] = position.y;
    out->position[2] = position.z;
    gsg_quaternion_to_euler (&rotation, out->rotation);
    out->scale[0] = scale.x;
    out->scale[1] = scale.y;
    out->scale[2] = scale.z;

    for (unsigned int i = 0; i < node->mNumChildren; i++) {
        gsg_copy_nodes (model, node->mChildren[i], node_index, cursor);
    }
}

static void
gsg_copy_vector_keys (GsgVectorKey **out_keys, int *out_count, const struct aiVectorKey *keys, unsigned int key_count)
{
    *out_keys = NULL;
    *out_count = (int) key_count;

    if (key_count == 0) {
        return;
    }

    *out_keys = (GsgVectorKey *) calloc ((size_t) key_count, sizeof (GsgVectorKey));
    if (!*out_keys) {
        *out_count = 0;
        return;
    }

    for (unsigned int i = 0; i < key_count; i++) {
        (*out_keys)[i].time = keys[i].mTime;
        (*out_keys)[i].value[0] = keys[i].mValue.x;
        (*out_keys)[i].value[1] = keys[i].mValue.y;
        (*out_keys)[i].value[2] = keys[i].mValue.z;
    }
}

static void
gsg_copy_rotation_keys (GsgVectorKey **out_keys, int *out_count, const struct aiQuatKey *keys, unsigned int key_count)
{
    *out_keys = NULL;
    *out_count = (int) key_count;

    if (key_count == 0) {
        return;
    }

    *out_keys = (GsgVectorKey *) calloc ((size_t) key_count, sizeof (GsgVectorKey));
    if (!*out_keys) {
        *out_count = 0;
        return;
    }

    for (unsigned int i = 0; i < key_count; i++) {
        (*out_keys)[i].time = keys[i].mTime;
        gsg_quaternion_to_euler (&keys[i].mValue, (*out_keys)[i].value);
    }
}

static void
gsg_copy_animations (GsgLoadedModel *model, const struct aiScene *scene)
{
    if (!model || !scene || !scene->mAnimations || scene->mNumAnimations == 0) {
        return;
    }

    model->animation_count = (int) scene->mNumAnimations;
    model->animations = (GsgLoadedAnimation *) calloc ((size_t) model->animation_count, sizeof (GsgLoadedAnimation));
    if (!model->animations) {
        model->animation_count = 0;
        return;
    }

    for (int animation_index = 0; animation_index < model->animation_count; animation_index++) {
        const struct aiAnimation *animation = scene->mAnimations[animation_index];
        GsgLoadedAnimation *out = &model->animations[animation_index];

        out->name = gsg_assimp_string_dup (&animation->mName);
        out->duration = animation->mDuration;
        out->ticks_per_second = animation->mTicksPerSecond;
        out->channel_count = (int) animation->mNumChannels;

        if (out->channel_count <= 0) {
            continue;
        }

        out->channels = (GsgLoadedChannel *) calloc ((size_t) out->channel_count, sizeof (GsgLoadedChannel));
        if (!out->channels) {
            out->channel_count = 0;
            continue;
        }

        for (int channel_index = 0; channel_index < out->channel_count; channel_index++) {
            const struct aiNodeAnim *channel = animation->mChannels[channel_index];
            GsgLoadedChannel *out_channel = &out->channels[channel_index];

            out_channel->node_name = gsg_assimp_string_dup (&channel->mNodeName);
            gsg_copy_vector_keys (
                &out_channel->position_keys,
                &out_channel->position_key_count,
                channel->mPositionKeys,
                channel->mNumPositionKeys
            );
            gsg_copy_rotation_keys (
                &out_channel->rotation_keys,
                &out_channel->rotation_key_count,
                channel->mRotationKeys,
                channel->mNumRotationKeys
            );
            gsg_copy_vector_keys (
                &out_channel->scaling_keys,
                &out_channel->scaling_key_count,
                channel->mScalingKeys,
                channel->mNumScalingKeys
            );
        }
    }
}

static void
gsg_init_mesh_material_defaults (GsgLoadedMesh *mesh)
{
    mesh->albedo[0] = 0.8f;
    mesh->albedo[1] = 0.82f;
    mesh->albedo[2] = 0.86f;
    mesh->albedo[3] = 1.0f;
    mesh->specular[0] = 0.45f;
    mesh->specular[1] = 0.45f;
    mesh->specular[2] = 0.45f;
    mesh->specular[3] = 1.0f;
    mesh->emission[0] = 0.0f;
    mesh->emission[1] = 0.0f;
    mesh->emission[2] = 0.0f;
    mesh->emission[3] = 1.0f;
    mesh->shininess = 32.0f;
    mesh->metallic = 0.0f;
    mesh->roughness = 0.55f;
}

static void
gsg_copy_color (float out[4], const struct aiColor4D *color)
{
    out[0] = color->r;
    out[1] = color->g;
    out[2] = color->b;
    out[3] = color->a;
}

static int
gsg_get_material_float (const struct aiMaterial *material, const char *key, unsigned int type, unsigned int index, float *out)
{
    unsigned int count = 1;
    return aiGetMaterialFloatArray (material, key, type, index, out, &count) == AI_SUCCESS && count > 0;
}

static void
gsg_copy_mesh_material (GsgLoadedMesh *out, const struct aiScene *scene, const struct aiMesh *mesh)
{
    gsg_init_mesh_material_defaults (out);

    if (!scene || !scene->mMaterials || mesh->mMaterialIndex >= scene->mNumMaterials) {
        return;
    }

    const struct aiMaterial *material = scene->mMaterials[mesh->mMaterialIndex];
    struct aiColor4D color;
    float value = 0.0f;

    if (aiGetMaterialColor (material, AI_MATKEY_BASE_COLOR, &color) == AI_SUCCESS ||
        aiGetMaterialColor (material, AI_MATKEY_COLOR_DIFFUSE, &color) == AI_SUCCESS) {
        gsg_copy_color (out->albedo, &color);
    }

    if (aiGetMaterialColor (material, AI_MATKEY_COLOR_SPECULAR, &color) == AI_SUCCESS) {
        gsg_copy_color (out->specular, &color);
    }

    if (aiGetMaterialColor (material, AI_MATKEY_COLOR_EMISSIVE, &color) == AI_SUCCESS) {
        gsg_copy_color (out->emission, &color);
    }

    if (gsg_get_material_float (material, AI_MATKEY_OPACITY, &value)) {
        out->albedo[3] = value;
    }

    if (gsg_get_material_float (material, AI_MATKEY_SHININESS, &value)) {
        out->shininess = value;
    }

    if (gsg_get_material_float (material, AI_MATKEY_METALLIC_FACTOR, &value)) {
        out->metallic = value;
    }

    if (gsg_get_material_float (material, AI_MATKEY_ROUGHNESS_FACTOR, &value)) {
        out->roughness = value;
    }

    struct aiString texture_path;
    if (aiGetMaterialTexture (material, aiTextureType_BASE_COLOR, 0, &texture_path, NULL, NULL, NULL, NULL, NULL, NULL) == AI_SUCCESS ||
        aiGetMaterialTexture (material, aiTextureType_DIFFUSE, 0, &texture_path, NULL, NULL, NULL, NULL, NULL, NULL) == AI_SUCCESS) {
        out->texture_path = gsg_assimp_string_dup (&texture_path);
    }
}
#endif

int
gsg_assimp_is_available (void)
{
#ifdef HAVE_ASSIMP
    return 1;
#else
    return 0;
#endif
}

GsgLoadedModel *
gsg_assimp_load_model (const char *path)
{
    GsgLoadedModel *model = (GsgLoadedModel *) calloc (1, sizeof (GsgLoadedModel));
    if (!model) {
        return NULL;
    }

#ifndef HAVE_ASSIMP
    model->error = gsg_strdup ("Assimp support was not enabled at build time.");
    return model;
#else
    const struct aiScene *scene = aiImportFile (
        path,
        aiProcess_Triangulate |
        aiProcess_GenSmoothNormals |
        aiProcess_JoinIdenticalVertices |
        aiProcess_ImproveCacheLocality |
        aiProcess_FlipUVs
    );

    if (!scene || !scene->mMeshes || scene->mNumMeshes == 0) {
        const char *error = aiGetErrorString ();
        model->error = gsg_strdup (error && error[0] ? error : "Assimp returned an empty scene.");
        if (scene) {
            aiReleaseImport (scene);
        }
        return model;
    }

    model->mesh_count = (int) scene->mNumMeshes;
    model->meshes = (GsgLoadedMesh *) calloc ((size_t) model->mesh_count, sizeof (GsgLoadedMesh));

    for (int mesh_index = 0; mesh_index < model->mesh_count; mesh_index++) {
        const struct aiMesh *mesh = scene->mMeshes[mesh_index];
        GsgLoadedMesh *out = &model->meshes[mesh_index];
        int triangle_count = 0;

        out->name = gsg_assimp_string_dup (&mesh->mName);
        gsg_copy_mesh_material (out, scene, mesh);

        for (unsigned int face_index = 0; face_index < mesh->mNumFaces; face_index++) {
            if (mesh->mFaces[face_index].mNumIndices == 3) {
                triangle_count++;
            }
        }

        out->float_count = triangle_count * 3 * 8;
        out->vertices = (float *) calloc ((size_t) out->float_count, sizeof (float));

        int cursor = 0;
        for (unsigned int face_index = 0; face_index < mesh->mNumFaces; face_index++) {
            const struct aiFace *face = &mesh->mFaces[face_index];
            if (face->mNumIndices != 3) {
                continue;
            }

            for (unsigned int corner = 0; corner < 3; corner++) {
                unsigned int vertex_index = face->mIndices[corner];
                const struct aiVector3D position = mesh->mVertices[vertex_index];
                struct aiVector3D normal = { 0.0f, 1.0f, 0.0f };
                struct aiVector3D uv = { 0.0f, 0.0f, 0.0f };

                if (mesh->mNormals) {
                    normal = mesh->mNormals[vertex_index];
                }
                if (mesh->mTextureCoords[0]) {
                    uv = mesh->mTextureCoords[0][vertex_index];
                }

                out->vertices[cursor++] = position.x;
                out->vertices[cursor++] = position.y;
                out->vertices[cursor++] = position.z;
                out->vertices[cursor++] = normal.x;
                out->vertices[cursor++] = normal.y;
                out->vertices[cursor++] = normal.z;
                out->vertices[cursor++] = uv.x;
                out->vertices[cursor++] = uv.y;
            }
        }
    }

    if (scene->mRootNode) {
        int node_cursor = 0;
        model->node_count = gsg_count_nodes (scene->mRootNode);
        model->nodes = (GsgLoadedNode *) calloc ((size_t) model->node_count, sizeof (GsgLoadedNode));
        if (model->nodes) {
            gsg_copy_nodes (model, scene->mRootNode, -1, &node_cursor);
        } else {
            model->node_count = 0;
        }
    }

    gsg_copy_animations (model, scene);

    aiReleaseImport (scene);
    return model;
#endif
}

void
gsg_loaded_model_free (GsgLoadedModel *model)
{
    if (!model) {
        return;
    }

    free (model->error);
    for (int i = 0; i < model->mesh_count; i++) {
        free (model->meshes[i].name);
        free (model->meshes[i].vertices);
        free (model->meshes[i].texture_path);
    }
    free (model->meshes);

    for (int i = 0; i < model->node_count; i++) {
        free (model->nodes[i].name);
        free (model->nodes[i].mesh_indices);
    }
    free (model->nodes);

    for (int i = 0; i < model->animation_count; i++) {
        GsgLoadedAnimation *animation = &model->animations[i];
        free (animation->name);
        for (int j = 0; j < animation->channel_count; j++) {
            GsgLoadedChannel *channel = &animation->channels[j];
            free (channel->node_name);
            free (channel->position_keys);
            free (channel->rotation_keys);
            free (channel->scaling_keys);
        }
        free (animation->channels);
    }
    free (model->animations);
    free (model);
}

const char *
gsg_loaded_model_get_error (GsgLoadedModel *model)
{
    return model ? model->error : "Invalid model handle.";
}

int
gsg_loaded_model_get_mesh_count (GsgLoadedModel *model)
{
    return model ? model->mesh_count : 0;
}

const char *
gsg_loaded_model_get_mesh_name (GsgLoadedModel *model, int mesh_index)
{
    if (!model || mesh_index < 0 || mesh_index >= model->mesh_count) {
        return NULL;
    }

    return model->meshes[mesh_index].name;
}

int
gsg_loaded_model_get_mesh_float_count (GsgLoadedModel *model, int mesh_index)
{
    if (!model || mesh_index < 0 || mesh_index >= model->mesh_count) {
        return 0;
    }

    return model->meshes[mesh_index].float_count;
}

float
gsg_loaded_model_get_mesh_float (GsgLoadedModel *model, int mesh_index, int float_index)
{
    if (!model || mesh_index < 0 || mesh_index >= model->mesh_count) {
        return 0.0f;
    }

    GsgLoadedMesh *mesh = &model->meshes[mesh_index];
    if (float_index < 0 || float_index >= mesh->float_count) {
        return 0.0f;
    }

    return mesh->vertices[float_index];
}

static GsgLoadedMesh *
gsg_get_mesh (GsgLoadedModel *model, int mesh_index)
{
    if (!model || mesh_index < 0 || mesh_index >= model->mesh_count) {
        return NULL;
    }

    return &model->meshes[mesh_index];
}

float
gsg_loaded_model_get_mesh_material_albedo (GsgLoadedModel *model, int mesh_index, int channel)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    if (!mesh || channel < 0 || channel > 3) {
        return channel == 3 ? 1.0f : 0.0f;
    }
    return mesh->albedo[channel];
}

float
gsg_loaded_model_get_mesh_material_specular (GsgLoadedModel *model, int mesh_index, int channel)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    if (!mesh || channel < 0 || channel > 3) {
        return channel == 3 ? 1.0f : 0.0f;
    }
    return mesh->specular[channel];
}

float
gsg_loaded_model_get_mesh_material_emission (GsgLoadedModel *model, int mesh_index, int channel)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    if (!mesh || channel < 0 || channel > 3) {
        return channel == 3 ? 1.0f : 0.0f;
    }
    return mesh->emission[channel];
}

float
gsg_loaded_model_get_mesh_material_shininess (GsgLoadedModel *model, int mesh_index)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    return mesh ? mesh->shininess : 32.0f;
}

float
gsg_loaded_model_get_mesh_material_metallic (GsgLoadedModel *model, int mesh_index)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    return mesh ? mesh->metallic : 0.0f;
}

float
gsg_loaded_model_get_mesh_material_roughness (GsgLoadedModel *model, int mesh_index)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    return mesh ? mesh->roughness : 0.55f;
}

const char *
gsg_loaded_model_get_mesh_material_texture_path (GsgLoadedModel *model, int mesh_index)
{
    GsgLoadedMesh *mesh = gsg_get_mesh (model, mesh_index);
    return mesh ? mesh->texture_path : NULL;
}

int
gsg_loaded_model_get_node_count (GsgLoadedModel *model)
{
    return model ? model->node_count : 0;
}

const char *
gsg_loaded_model_get_node_name (GsgLoadedModel *model, int node_index)
{
    if (!model || node_index < 0 || node_index >= model->node_count) {
        return NULL;
    }

    return model->nodes[node_index].name;
}

int
gsg_loaded_model_get_node_parent_index (GsgLoadedModel *model, int node_index)
{
    if (!model || node_index < 0 || node_index >= model->node_count) {
        return -1;
    }

    return model->nodes[node_index].parent_index;
}

int
gsg_loaded_model_get_node_mesh_count (GsgLoadedModel *model, int node_index)
{
    if (!model || node_index < 0 || node_index >= model->node_count) {
        return 0;
    }

    return model->nodes[node_index].mesh_count;
}

int
gsg_loaded_model_get_node_mesh_index (GsgLoadedModel *model, int node_index, int mesh_slot)
{
    if (!model || node_index < 0 || node_index >= model->node_count) {
        return -1;
    }

    GsgLoadedNode *node = &model->nodes[node_index];
    if (mesh_slot < 0 || mesh_slot >= node->mesh_count) {
        return -1;
    }

    return node->mesh_indices[mesh_slot];
}

float
gsg_loaded_model_get_node_position (GsgLoadedModel *model, int node_index, int axis)
{
    if (!model || node_index < 0 || node_index >= model->node_count || axis < 0 || axis > 2) {
        return 0.0f;
    }

    return model->nodes[node_index].position[axis];
}

float
gsg_loaded_model_get_node_rotation (GsgLoadedModel *model, int node_index, int axis)
{
    if (!model || node_index < 0 || node_index >= model->node_count || axis < 0 || axis > 2) {
        return 0.0f;
    }

    return model->nodes[node_index].rotation[axis];
}

float
gsg_loaded_model_get_node_scale (GsgLoadedModel *model, int node_index, int axis)
{
    if (!model || node_index < 0 || node_index >= model->node_count || axis < 0 || axis > 2) {
        return 1.0f;
    }

    return model->nodes[node_index].scale[axis];
}

int
gsg_loaded_model_get_animation_count (GsgLoadedModel *model)
{
    return model ? model->animation_count : 0;
}

const char *
gsg_loaded_model_get_animation_name (GsgLoadedModel *model, int animation_index)
{
    if (!model || animation_index < 0 || animation_index >= model->animation_count) {
        return NULL;
    }

    return model->animations[animation_index].name;
}

double
gsg_loaded_model_get_animation_duration (GsgLoadedModel *model, int animation_index)
{
    if (!model || animation_index < 0 || animation_index >= model->animation_count) {
        return 0.0;
    }

    return model->animations[animation_index].duration;
}

double
gsg_loaded_model_get_animation_ticks_per_second (GsgLoadedModel *model, int animation_index)
{
    if (!model || animation_index < 0 || animation_index >= model->animation_count) {
        return 0.0;
    }

    return model->animations[animation_index].ticks_per_second;
}

int
gsg_loaded_model_get_animation_channel_count (GsgLoadedModel *model, int animation_index)
{
    if (!model || animation_index < 0 || animation_index >= model->animation_count) {
        return 0;
    }

    return model->animations[animation_index].channel_count;
}

const char *
gsg_loaded_model_get_animation_channel_node_name (GsgLoadedModel *model, int animation_index, int channel_index)
{
    if (!model || animation_index < 0 || animation_index >= model->animation_count) {
        return NULL;
    }

    GsgLoadedAnimation *animation = &model->animations[animation_index];
    if (channel_index < 0 || channel_index >= animation->channel_count) {
        return NULL;
    }

    return animation->channels[channel_index].node_name;
}

static GsgLoadedChannel *
gsg_get_channel (GsgLoadedModel *model, int animation_index, int channel_index)
{
    if (!model || animation_index < 0 || animation_index >= model->animation_count) {
        return NULL;
    }

    GsgLoadedAnimation *animation = &model->animations[animation_index];
    if (channel_index < 0 || channel_index >= animation->channel_count) {
        return NULL;
    }

    return &animation->channels[channel_index];
}

static int
gsg_get_key_count (GsgVectorKey *keys, int count)
{
    return keys ? count : 0;
}

static double
gsg_get_key_time (GsgVectorKey *keys, int count, int key_index)
{
    if (!keys || key_index < 0 || key_index >= count) {
        return 0.0;
    }

    return keys[key_index].time;
}

static float
gsg_get_key_value (GsgVectorKey *keys, int count, int key_index, int axis)
{
    if (!keys || key_index < 0 || key_index >= count || axis < 0 || axis > 2) {
        return 0.0f;
    }

    return keys[key_index].value[axis];
}

int
gsg_loaded_model_get_position_key_count (GsgLoadedModel *model, int animation_index, int channel_index)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_count (channel->position_keys, channel->position_key_count) : 0;
}

double
gsg_loaded_model_get_position_key_time (GsgLoadedModel *model, int animation_index, int channel_index, int key_index)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_time (channel->position_keys, channel->position_key_count, key_index) : 0.0;
}

float
gsg_loaded_model_get_position_key_value (GsgLoadedModel *model, int animation_index, int channel_index, int key_index, int axis)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_value (channel->position_keys, channel->position_key_count, key_index, axis) : 0.0f;
}

int
gsg_loaded_model_get_rotation_key_count (GsgLoadedModel *model, int animation_index, int channel_index)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_count (channel->rotation_keys, channel->rotation_key_count) : 0;
}

double
gsg_loaded_model_get_rotation_key_time (GsgLoadedModel *model, int animation_index, int channel_index, int key_index)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_time (channel->rotation_keys, channel->rotation_key_count, key_index) : 0.0;
}

float
gsg_loaded_model_get_rotation_key_value (GsgLoadedModel *model, int animation_index, int channel_index, int key_index, int axis)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_value (channel->rotation_keys, channel->rotation_key_count, key_index, axis) : 0.0f;
}

int
gsg_loaded_model_get_scaling_key_count (GsgLoadedModel *model, int animation_index, int channel_index)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_count (channel->scaling_keys, channel->scaling_key_count) : 0;
}

double
gsg_loaded_model_get_scaling_key_time (GsgLoadedModel *model, int animation_index, int channel_index, int key_index)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_time (channel->scaling_keys, channel->scaling_key_count, key_index) : 0.0;
}

float
gsg_loaded_model_get_scaling_key_value (GsgLoadedModel *model, int animation_index, int channel_index, int key_index, int axis)
{
    GsgLoadedChannel *channel = gsg_get_channel (model, animation_index, channel_index);
    return channel ? gsg_get_key_value (channel->scaling_keys, channel->scaling_key_count, key_index, axis) : 0.0f;
}
