using GLib;

namespace GSceneGraph {
    [CCode (cheader_filename = "glshim.h")]
    namespace GL {
        private const uint COLOR_BUFFER_BIT = 0x00004000;
        private const uint DEPTH_BUFFER_BIT = 0x00000100;
        private const uint ARRAY_BUFFER = 0x8892;
        private const uint ELEMENT_ARRAY_BUFFER = 0x8893;
        private const uint STATIC_DRAW = 0x88E4;
        private const uint FLOAT = 0x1406;
        private const uint UNSIGNED_INT = 0x1405;
        private const uint TRIANGLES = 0x0004;
        private const uint LINES = 0x0001;
        private const uint VERTEX_SHADER = 0x8B31;
        private const uint FRAGMENT_SHADER = 0x8B30;
        private const uint COMPILE_STATUS = 0x8B81;
        private const uint LINK_STATUS = 0x8B82;
        private const uint BLEND = 0x0BE2;
        private const uint DEPTH_TEST = 0x0B71;
        private const uint SRC_ALPHA = 0x0302;
        private const uint ONE_MINUS_SRC_ALPHA = 0x0303;
        private const uint TEXTURE_2D = 0x0DE1;
        private const uint TEXTURE0 = 0x84C0;
        private const uint RGB = 0x1907;
        private const uint RGBA = 0x1908;
        private const uint UNSIGNED_BYTE = 0x1401;
        private const uint TEXTURE_MIN_FILTER = 0x2801;
        private const uint TEXTURE_MAG_FILTER = 0x2800;
        private const uint TEXTURE_WRAP_S = 0x2802;
        private const uint TEXTURE_WRAP_T = 0x2803;
        private const uint LINEAR = 0x2601;
        private const uint LINEAR_MIPMAP_LINEAR = 0x2703;
        private const uint REPEAT = 0x2901;
        private const uint CLAMP_TO_EDGE = 0x812F;
        private const uint UNPACK_ALIGNMENT = 0x0CF5;

        [CCode (cname = "gsg_gl_is_desktop")] private extern static bool is_desktop ();
        [CCode (cname = "gsg_gl_viewport")] private extern static void viewport (int x, int y, int width, int height);
        [CCode (cname = "gsg_gl_clear_color")] private extern static void clear_color (float r, float g, float b, float a);
        [CCode (cname = "gsg_gl_clear")] private extern static void clear (uint mask);
        [CCode (cname = "gsg_gl_enable")] private extern static void enable (uint cap);
        [CCode (cname = "gsg_gl_blend_func")] private extern static void blend_func (uint sfactor, uint dfactor);
        [CCode (cname = "gsg_gl_line_width")] private extern static void line_width (float width);
        [CCode (cname = "gsg_gl_depth_mask")] private extern static void depth_mask (uchar enabled);

        [CCode (cname = "gsg_gl_gen_vertex_arrays")] private extern static void gen_vertex_arrays (int n, [CCode (array_length = false)] uint[] arrays);
        [CCode (cname = "gsg_gl_bind_vertex_array")] private extern static void bind_vertex_array (uint array);
        [CCode (cname = "gsg_gl_delete_vertex_arrays")] private extern static void delete_vertex_arrays (int n, [CCode (array_length = false)] uint[] arrays);
        [CCode (cname = "gsg_gl_gen_buffers")] private extern static void gen_buffers (int n, [CCode (array_length = false)] uint[] buffers);
        [CCode (cname = "gsg_gl_bind_buffer")] private extern static void bind_buffer (uint target, uint buffer);
        [CCode (cname = "gsg_gl_buffer_data_float")] private extern static void buffer_data_float (uint target, size_t size, [CCode (array_length = false)] float[] data, uint usage);
        [CCode (cname = "gsg_gl_buffer_data_uint")] private extern static void buffer_data_uint (uint target, size_t size, [CCode (array_length = false)] uint[] data, uint usage);
        [CCode (cname = "gsg_gl_delete_buffers")] private extern static void delete_buffers (int n, [CCode (array_length = false)] uint[] buffers);
        [CCode (cname = "gsg_gl_enable_vertex_attrib_array")] private extern static void enable_vertex_attrib_array (uint index);
        [CCode (cname = "gsg_gl_vertex_attrib_pointer")] private extern static void vertex_attrib_pointer (uint index, int size, uint type, uchar normalized, int stride, void* pointer);

        [CCode (cname = "gsg_gl_create_shader")] private extern static uint create_shader (uint type);
        [CCode (cname = "gsg_gl_shader_source")] private extern static void shader_source (uint shader, int count, [CCode (array_length = false)] string[] source, int* length);
        [CCode (cname = "gsg_gl_compile_shader")] private extern static void compile_shader (uint shader);
        [CCode (cname = "gsg_gl_get_shader_iv")] private extern static void get_shader_iv (uint shader, uint pname, out int param);
        [CCode (cname = "gsg_gl_delete_shader")] private extern static void delete_shader (uint shader);
        [CCode (cname = "gsg_gl_create_program")] private extern static uint create_program ();
        [CCode (cname = "gsg_gl_attach_shader")] private extern static void attach_shader (uint program, uint shader);
        [CCode (cname = "gsg_gl_bind_attrib_location")] private extern static void bind_attrib_location (uint program, uint index, string name);
        [CCode (cname = "gsg_gl_link_program")] private extern static void link_program (uint program);
        [CCode (cname = "gsg_gl_get_program_iv")] private extern static void get_program_iv (uint program, uint pname, out int param);
        [CCode (cname = "gsg_gl_use_program")] private extern static void use_program (uint program);
        [CCode (cname = "gsg_gl_delete_program")] private extern static void delete_program (uint program);
        [CCode (cname = "gsg_gl_get_uniform_location")] private extern static int get_uniform_location (uint program, string name);
        [CCode (cname = "gsg_gl_uniform_matrix3fv")] private extern static void uniform_matrix3fv (int location, int count, uchar transpose, float[] value);
        [CCode (cname = "gsg_gl_uniform_matrix4fv")] private extern static void uniform_matrix4fv (int location, int count, uchar transpose, float[] value);
        [CCode (cname = "gsg_gl_uniform4f")] private extern static void uniform4f (int location, float v0, float v1, float v2, float v3);
        [CCode (cname = "gsg_gl_uniform3f")] private extern static void uniform3f (int location, float v0, float v1, float v2);
        [CCode (cname = "gsg_gl_uniform2f")] private extern static void uniform2f (int location, float v0, float v1);
        [CCode (cname = "gsg_gl_uniform1f")] private extern static void uniform1f (int location, float v0);
        [CCode (cname = "gsg_gl_uniform1i")] private extern static void uniform1i (int location, int v0);
        [CCode (cname = "gsg_gl_draw_arrays")] private extern static void draw_arrays (uint mode, int first, int count);
        [CCode (cname = "gsg_gl_draw_elements")] private extern static void draw_elements (uint mode, int count, uint type, void* indices);
        [CCode (cname = "gsg_gl_gen_textures")] private extern static void gen_textures (int n, [CCode (array_length = false)] uint[] textures);
        [CCode (cname = "gsg_gl_bind_texture")] private extern static void bind_texture (uint target, uint texture);
        [CCode (cname = "gsg_gl_delete_textures")] private extern static void delete_textures (int n, [CCode (array_length = false)] uint[] textures);
        [CCode (cname = "gsg_gl_tex_parameter_i")] private extern static void tex_parameter_i (uint target, uint pname, int param);
        [CCode (cname = "gsg_gl_tex_image_2d_u8")] private extern static void tex_image_2d_u8 (uint target, int level, int internal_format, int width, int height, int border, uint format, uint type, [CCode (array_length = false)] uint8[] pixels);
        [CCode (cname = "gsg_gl_generate_mipmap")] private extern static void generate_mipmap (uint target);
        [CCode (cname = "gsg_gl_active_texture")] private extern static void active_texture (uint texture);
        [CCode (cname = "gsg_gl_pixel_store_i")] private extern static void pixel_store_i (uint pname, int param);
    }

    [CCode (cheader_filename = "assimp_loader.h", cname = "GsgLoadedModel", free_function = "gsg_loaded_model_free")]
    private class NativeAssimpModel {
        [CCode (cname = "gsg_assimp_is_available")]
        public static extern bool is_available ();
        [CCode (cname = "gsg_assimp_load_model")]
        public static extern NativeAssimpModel? load (string path);
        [CCode (cname = "gsg_loaded_model_get_error")]
        public extern unowned string? get_error ();
        [CCode (cname = "gsg_loaded_model_get_mesh_count")]
        public extern int get_mesh_count ();
        [CCode (cname = "gsg_loaded_model_get_mesh_name")]
        public extern unowned string? get_mesh_name (int mesh_index);
        [CCode (cname = "gsg_loaded_model_get_mesh_float_count")]
        public extern int get_mesh_float_count (int mesh_index);
        [CCode (cname = "gsg_loaded_model_get_mesh_float")]
        public extern float get_mesh_float (int mesh_index, int float_index);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_albedo")]
        public extern float get_mesh_material_albedo (int mesh_index, int channel);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_specular")]
        public extern float get_mesh_material_specular (int mesh_index, int channel);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_emission")]
        public extern float get_mesh_material_emission (int mesh_index, int channel);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_shininess")]
        public extern float get_mesh_material_shininess (int mesh_index);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_metallic")]
        public extern float get_mesh_material_metallic (int mesh_index);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_roughness")]
        public extern float get_mesh_material_roughness (int mesh_index);
        [CCode (cname = "gsg_loaded_model_get_mesh_material_texture_path")]
        public extern unowned string? get_mesh_material_texture_path (int mesh_index);
        [CCode (cname = "gsg_loaded_model_get_node_count")]
        public extern int get_node_count ();
        [CCode (cname = "gsg_loaded_model_get_node_name")]
        public extern unowned string? get_node_name (int node_index);
        [CCode (cname = "gsg_loaded_model_get_node_parent_index")]
        public extern int get_node_parent_index (int node_index);
        [CCode (cname = "gsg_loaded_model_get_node_mesh_count")]
        public extern int get_node_mesh_count (int node_index);
        [CCode (cname = "gsg_loaded_model_get_node_mesh_index")]
        public extern int get_node_mesh_index (int node_index, int mesh_slot);
        [CCode (cname = "gsg_loaded_model_get_node_position")]
        public extern float get_node_position (int node_index, int axis);
        [CCode (cname = "gsg_loaded_model_get_node_rotation")]
        public extern float get_node_rotation (int node_index, int axis);
        [CCode (cname = "gsg_loaded_model_get_node_scale")]
        public extern float get_node_scale (int node_index, int axis);
        [CCode (cname = "gsg_loaded_model_get_animation_count")]
        public extern int get_animation_count ();
        [CCode (cname = "gsg_loaded_model_get_animation_name")]
        public extern unowned string? get_animation_name (int animation_index);
        [CCode (cname = "gsg_loaded_model_get_animation_duration")]
        public extern double get_animation_duration (int animation_index);
        [CCode (cname = "gsg_loaded_model_get_animation_ticks_per_second")]
        public extern double get_animation_ticks_per_second (int animation_index);
        [CCode (cname = "gsg_loaded_model_get_animation_channel_count")]
        public extern int get_animation_channel_count (int animation_index);
        [CCode (cname = "gsg_loaded_model_get_animation_channel_node_name")]
        public extern unowned string? get_animation_channel_node_name (int animation_index, int channel_index);
        [CCode (cname = "gsg_loaded_model_get_position_key_count")]
        public extern int get_position_key_count (int animation_index, int channel_index);
        [CCode (cname = "gsg_loaded_model_get_position_key_time")]
        public extern double get_position_key_time (int animation_index, int channel_index, int key_index);
        [CCode (cname = "gsg_loaded_model_get_position_key_value")]
        public extern float get_position_key_value (int animation_index, int channel_index, int key_index, int axis);
        [CCode (cname = "gsg_loaded_model_get_rotation_key_count")]
        public extern int get_rotation_key_count (int animation_index, int channel_index);
        [CCode (cname = "gsg_loaded_model_get_rotation_key_time")]
        public extern double get_rotation_key_time (int animation_index, int channel_index, int key_index);
        [CCode (cname = "gsg_loaded_model_get_rotation_key_value")]
        public extern float get_rotation_key_value (int animation_index, int channel_index, int key_index, int axis);
        [CCode (cname = "gsg_loaded_model_get_scaling_key_count")]
        public extern int get_scaling_key_count (int animation_index, int channel_index);
        [CCode (cname = "gsg_loaded_model_get_scaling_key_time")]
        public extern double get_scaling_key_time (int animation_index, int channel_index, int key_index);
        [CCode (cname = "gsg_loaded_model_get_scaling_key_value")]
        public extern float get_scaling_key_value (int animation_index, int channel_index, int key_index, int axis);
    }

    private double clamp (double value, double min, double max) {
        if (value < min) {
            return min;
        }
        if (value > max) {
            return max;
        }
        return value;
    }

    private uint8 clamp_byte (int value) {
        return (uint8) int.max (0, int.min (255, value));
    }

    public struct Vec2 {
        public float x;
        public float y;

        public Vec2 (float x = 0.0f, float y = 0.0f) {
            this.x = x;
            this.y = y;
        }
    }

    public struct Vec3 {
        public float x;
        public float y;
        public float z;

        public Vec3 (float x = 0.0f, float y = 0.0f, float z = 0.0f) {
            this.x = x;
            this.y = y;
            this.z = z;
        }

        public static Vec3 zero () {
            return Vec3 ();
        }

        public static Vec3 one () {
            return Vec3 (1.0f, 1.0f, 1.0f);
        }

        public Vec3 add (Vec3 other) {
            return Vec3 (x + other.x, y + other.y, z + other.z);
        }

        public Vec3 subtract (Vec3 other) {
            return Vec3 (x - other.x, y - other.y, z - other.z);
        }

        public Vec3 scale_by (float amount) {
            return Vec3 (x * amount, y * amount, z * amount);
        }

        public float length () {
            return (float) Math.sqrt (x * x + y * y + z * z);
        }

        public Vec3 normalized () {
            float len = length ();
            if (len <= 0.00001f) {
                return Vec3.zero ();
            }
            return scale_by (1.0f / len);
        }

        public static float dot (Vec3 a, Vec3 b) {
            return a.x * b.x + a.y * b.y + a.z * b.z;
        }

        public static Vec3 cross (Vec3 a, Vec3 b) {
            return Vec3 (
                a.y * b.z - a.z * b.y,
                a.z * b.x - a.x * b.z,
                a.x * b.y - a.y * b.x
            );
        }
    }

    public struct Color {
        public float r;
        public float g;
        public float b;
        public float a;

        public Color (float r = 1.0f, float g = 1.0f, float b = 1.0f, float a = 1.0f) {
            this.r = r;
            this.g = g;
            this.b = b;
            this.a = a;
        }

        public static Color rgba (float r, float g, float b, float a = 1.0f) {
            return Color (r, g, b, a);
        }

        public static Color rgb255 (uint8 r, uint8 g, uint8 b, float a = 1.0f) {
            return Color ((float) r / 255.0f, (float) g / 255.0f, (float) b / 255.0f, a);
        }

        public Color with_alpha (double inherited_opacity) {
            return Color (r, g, b, (float) clamp ((double) a * inherited_opacity, 0.0, 1.0));
        }
    }

    public struct Mat4 {
        public float m0;
        public float m1;
        public float m2;
        public float m3;
        public float m4;
        public float m5;
        public float m6;
        public float m7;
        public float m8;
        public float m9;
        public float m10;
        public float m11;
        public float m12;
        public float m13;
        public float m14;
        public float m15;

        public Mat4 (
            float m0 = 1.0f, float m1 = 0.0f, float m2 = 0.0f, float m3 = 0.0f,
            float m4 = 0.0f, float m5 = 1.0f, float m6 = 0.0f, float m7 = 0.0f,
            float m8 = 0.0f, float m9 = 0.0f, float m10 = 1.0f, float m11 = 0.0f,
            float m12 = 0.0f, float m13 = 0.0f, float m14 = 0.0f, float m15 = 1.0f
        ) {
            this.m0 = m0;
            this.m1 = m1;
            this.m2 = m2;
            this.m3 = m3;
            this.m4 = m4;
            this.m5 = m5;
            this.m6 = m6;
            this.m7 = m7;
            this.m8 = m8;
            this.m9 = m9;
            this.m10 = m10;
            this.m11 = m11;
            this.m12 = m12;
            this.m13 = m13;
            this.m14 = m14;
            this.m15 = m15;
        }

        public static Mat4 identity () {
            return Mat4 ();
        }

        public static Mat4 translation (Vec3 value) {
            return Mat4 (
                1.0f, 0.0f, 0.0f, 0.0f,
                0.0f, 1.0f, 0.0f, 0.0f,
                0.0f, 0.0f, 1.0f, 0.0f,
                value.x, value.y, value.z, 1.0f
            );
        }

        public static Mat4 scale (Vec3 value) {
            return Mat4 (
                value.x, 0.0f, 0.0f, 0.0f,
                0.0f, value.y, 0.0f, 0.0f,
                0.0f, 0.0f, value.z, 0.0f,
                0.0f, 0.0f, 0.0f, 1.0f
            );
        }

        public static Mat4 rotation_x (float radians) {
            float s = (float) Math.sin (radians);
            float c = (float) Math.cos (radians);
            return Mat4 (
                1.0f, 0.0f, 0.0f, 0.0f,
                0.0f, c, s, 0.0f,
                0.0f, -s, c, 0.0f,
                0.0f, 0.0f, 0.0f, 1.0f
            );
        }

        public static Mat4 rotation_y (float radians) {
            float s = (float) Math.sin (radians);
            float c = (float) Math.cos (radians);
            return Mat4 (
                c, 0.0f, -s, 0.0f,
                0.0f, 1.0f, 0.0f, 0.0f,
                s, 0.0f, c, 0.0f,
                0.0f, 0.0f, 0.0f, 1.0f
            );
        }

        public static Mat4 rotation_z (float radians) {
            float s = (float) Math.sin (radians);
            float c = (float) Math.cos (radians);
            return Mat4 (
                c, s, 0.0f, 0.0f,
                -s, c, 0.0f, 0.0f,
                0.0f, 0.0f, 1.0f, 0.0f,
                0.0f, 0.0f, 0.0f, 1.0f
            );
        }

        public static Mat4 perspective (float fov_y_radians, float aspect, float near_plane, float far_plane) {
            float safe_aspect = aspect <= 0.00001f ? 1.0f : aspect;
            float f = 1.0f / (float) Math.tan (fov_y_radians * 0.5f);
            float nf = 1.0f / (near_plane - far_plane);

            return Mat4 (
                f / safe_aspect, 0.0f, 0.0f, 0.0f,
                0.0f, f, 0.0f, 0.0f,
                0.0f, 0.0f, (far_plane + near_plane) * nf, -1.0f,
                0.0f, 0.0f, (2.0f * far_plane * near_plane) * nf, 0.0f
            );
        }

        public static Mat4 orthographic (float width, float height, float near_plane, float far_plane) {
            float safe_width = float.max (0.0001f, width);
            float safe_height = float.max (0.0001f, height);
            float nf = 1.0f / (near_plane - far_plane);

            return Mat4 (
                2.0f / safe_width, 0.0f, 0.0f, 0.0f,
                0.0f, 2.0f / safe_height, 0.0f, 0.0f,
                0.0f, 0.0f, 2.0f * nf, 0.0f,
                0.0f, 0.0f, (far_plane + near_plane) * nf, 1.0f
            );
        }

        public static Mat4 multiply (Mat4 left, Mat4 right) {
            float[] a = left.to_array ();
            float[] b = right.to_array ();
            float[] r = new float[16];

            for (int col = 0; col < 4; col++) {
                for (int row = 0; row < 4; row++) {
                    r[col * 4 + row] =
                        a[0 * 4 + row] * b[col * 4 + 0] +
                        a[1 * 4 + row] * b[col * 4 + 1] +
                        a[2 * 4 + row] * b[col * 4 + 2] +
                        a[3 * 4 + row] * b[col * 4 + 3];
                }
            }

            return Mat4.from_array (r);
        }

        public Vec3 transform_point (Vec3 value) {
            return Vec3 (
                m0 * value.x + m4 * value.y + m8 * value.z + m12,
                m1 * value.x + m5 * value.y + m9 * value.z + m13,
                m2 * value.x + m6 * value.y + m10 * value.z + m14
            );
        }

        public Vec3 transform_direction (Vec3 value) {
            return Vec3 (
                m0 * value.x + m4 * value.y + m8 * value.z,
                m1 * value.x + m5 * value.y + m9 * value.z,
                m2 * value.x + m6 * value.y + m10 * value.z
            );
        }

        public Vec3 transform_projected_point (Vec3 value) {
            float x = m0 * value.x + m4 * value.y + m8 * value.z + m12;
            float y = m1 * value.x + m5 * value.y + m9 * value.z + m13;
            float z = m2 * value.x + m6 * value.y + m10 * value.z + m14;
            float w = m3 * value.x + m7 * value.y + m11 * value.z + m15;

            if (Math.fabs (w) <= 0.000001f) {
                return Vec3 (x, y, z);
            }

            return Vec3 (x / w, y / w, z / w);
        }

        public Mat4 inverted () {
            float[] m = to_array ();
            float[] inv = new float[16];

            inv[0] = m[5] * m[10] * m[15] - m[5] * m[11] * m[14] - m[9] * m[6] * m[15] + m[9] * m[7] * m[14] + m[13] * m[6] * m[11] - m[13] * m[7] * m[10];
            inv[4] = -m[4] * m[10] * m[15] + m[4] * m[11] * m[14] + m[8] * m[6] * m[15] - m[8] * m[7] * m[14] - m[12] * m[6] * m[11] + m[12] * m[7] * m[10];
            inv[8] = m[4] * m[9] * m[15] - m[4] * m[11] * m[13] - m[8] * m[5] * m[15] + m[8] * m[7] * m[13] + m[12] * m[5] * m[11] - m[12] * m[7] * m[9];
            inv[12] = -m[4] * m[9] * m[14] + m[4] * m[10] * m[13] + m[8] * m[5] * m[14] - m[8] * m[6] * m[13] - m[12] * m[5] * m[10] + m[12] * m[6] * m[9];
            inv[1] = -m[1] * m[10] * m[15] + m[1] * m[11] * m[14] + m[9] * m[2] * m[15] - m[9] * m[3] * m[14] - m[13] * m[2] * m[11] + m[13] * m[3] * m[10];
            inv[5] = m[0] * m[10] * m[15] - m[0] * m[11] * m[14] - m[8] * m[2] * m[15] + m[8] * m[3] * m[14] + m[12] * m[2] * m[11] - m[12] * m[3] * m[10];
            inv[9] = -m[0] * m[9] * m[15] + m[0] * m[11] * m[13] + m[8] * m[1] * m[15] - m[8] * m[3] * m[13] - m[12] * m[1] * m[11] + m[12] * m[3] * m[9];
            inv[13] = m[0] * m[9] * m[14] - m[0] * m[10] * m[13] - m[8] * m[1] * m[14] + m[8] * m[2] * m[13] + m[12] * m[1] * m[10] - m[12] * m[2] * m[9];
            inv[2] = m[1] * m[6] * m[15] - m[1] * m[7] * m[14] - m[5] * m[2] * m[15] + m[5] * m[3] * m[14] + m[13] * m[2] * m[7] - m[13] * m[3] * m[6];
            inv[6] = -m[0] * m[6] * m[15] + m[0] * m[7] * m[14] + m[4] * m[2] * m[15] - m[4] * m[3] * m[14] - m[12] * m[2] * m[7] + m[12] * m[3] * m[6];
            inv[10] = m[0] * m[5] * m[15] - m[0] * m[7] * m[13] - m[4] * m[1] * m[15] + m[4] * m[3] * m[13] + m[12] * m[1] * m[7] - m[12] * m[3] * m[5];
            inv[14] = -m[0] * m[5] * m[14] + m[0] * m[6] * m[13] + m[4] * m[1] * m[14] - m[4] * m[2] * m[13] - m[12] * m[1] * m[6] + m[12] * m[2] * m[5];
            inv[3] = -m[1] * m[6] * m[11] + m[1] * m[7] * m[10] + m[5] * m[2] * m[11] - m[5] * m[3] * m[10] - m[9] * m[2] * m[7] + m[9] * m[3] * m[6];
            inv[7] = m[0] * m[6] * m[11] - m[0] * m[7] * m[10] - m[4] * m[2] * m[11] + m[4] * m[3] * m[10] + m[8] * m[2] * m[7] - m[8] * m[3] * m[6];
            inv[11] = -m[0] * m[5] * m[11] + m[0] * m[7] * m[9] + m[4] * m[1] * m[11] - m[4] * m[3] * m[9] - m[8] * m[1] * m[7] + m[8] * m[3] * m[5];
            inv[15] = m[0] * m[5] * m[10] - m[0] * m[6] * m[9] - m[4] * m[1] * m[10] + m[4] * m[2] * m[9] + m[8] * m[1] * m[6] - m[8] * m[2] * m[5];

            float det = m[0] * inv[0] + m[1] * inv[4] + m[2] * inv[8] + m[3] * inv[12];
            if (Math.fabs (det) < 0.000001) {
                return Mat4.identity ();
            }

            det = 1.0f / det;
            for (int i = 0; i < 16; i++) {
                inv[i] *= det;
            }

            return Mat4.from_array (inv);
        }

        public float[] to_array () {
            return { m0, m1, m2, m3, m4, m5, m6, m7, m8, m9, m10, m11, m12, m13, m14, m15 };
        }

        public float[] normal_matrix3 () {
            Mat4 inv = inverted ();
            return {
                inv.m0, inv.m4, inv.m8,
                inv.m1, inv.m5, inv.m9,
                inv.m2, inv.m6, inv.m10
            };
        }

        public static Mat4 from_array (float[] values) {
            return Mat4 (
                values[0], values[1], values[2], values[3],
                values[4], values[5], values[6], values[7],
                values[8], values[9], values[10], values[11],
                values[12], values[13], values[14], values[15]
            );
        }
    }

    public class Bounds3D : Object {
        private Vec3 _min;
        private Vec3 _max;
        private bool _valid;

        public bool valid {
            get { return _valid; }
        }

        public Vec3 min {
            get { return _min; }
        }

        public Vec3 max {
            get { return _max; }
        }

        // Scalar accessors make bounds components straightforward for GI
        // languages that cannot introspect fields of returned Vec3 records.
        public float min_x { get { return _valid ? _min.x : 0.0f; } }
        public float min_y { get { return _valid ? _min.y : 0.0f; } }
        public float min_z { get { return _valid ? _min.z : 0.0f; } }
        public float max_x { get { return _valid ? _max.x : 0.0f; } }
        public float max_y { get { return _valid ? _max.y : 0.0f; } }
        public float max_z { get { return _valid ? _max.z : 0.0f; } }
        public float size_x { get { return _valid ? _max.x - _min.x : 0.0f; } }
        public float size_y { get { return _valid ? _max.y - _min.y : 0.0f; } }
        public float size_z { get { return _valid ? _max.z - _min.z : 0.0f; } }

        public Vec3 center {
            get {
                if (!_valid) {
                    return Vec3.zero ();
                }
                return Vec3 (
                    (_min.x + _max.x) * 0.5f,
                    (_min.y + _max.y) * 0.5f,
                    (_min.z + _max.z) * 0.5f
                );
            }
        }

        public Vec3 size {
            get {
                if (!_valid) {
                    return Vec3.zero ();
                }
                return Vec3 (_max.x - _min.x, _max.y - _min.y, _max.z - _min.z);
            }
        }

        public float radius {
            get {
                if (!_valid) {
                    return 0.0f;
                }
                return size.length () * 0.5f;
            }
        }

        public Bounds3D () {
            set_empty ();
        }

        public Bounds3D.from_min_max (Vec3 min, Vec3 max) {
            _min = min;
            _max = max;
            _valid = true;
        }

        public void set_empty () {
            _min = Vec3.zero ();
            _max = Vec3.zero ();
            _valid = false;
        }

        public void include_point (Vec3 point) {
            if (!_valid) {
                _min = point;
                _max = point;
                _valid = true;
                return;
            }

            _min = Vec3 (float.min (_min.x, point.x), float.min (_min.y, point.y), float.min (_min.z, point.z));
            _max = Vec3 (float.max (_max.x, point.x), float.max (_max.y, point.y), float.max (_max.z, point.z));
        }

        public void include_xyz (float x, float y, float z) {
            include_point (Vec3 (x, y, z));
        }

        public void include_bounds (Bounds3D? bounds) {
            if (bounds == null || !bounds.valid) {
                return;
            }

            include_point (bounds.min);
            include_point (bounds.max);
        }

        public Bounds3D transformed (Mat4 matrix) {
            var result = new Bounds3D ();
            if (!_valid) {
                return result;
            }

            for (int i = 0; i < 8; i++) {
                result.include_point (matrix.transform_point (corner (i)));
            }
            return result;
        }

        public bool contains_point (Vec3 point) {
            return _valid &&
                point.x >= _min.x && point.x <= _max.x &&
                point.y >= _min.y && point.y <= _max.y &&
                point.z >= _min.z && point.z <= _max.z;
        }

        public bool intersects (Bounds3D other) {
            if (!_valid || !other.valid) {
                return false;
            }

            return _min.x <= other.max.x && _max.x >= other.min.x &&
                _min.y <= other.max.y && _max.y >= other.min.y &&
                _min.z <= other.max.z && _max.z >= other.min.z;
        }

        public Vec3 corner (int index) {
            return Vec3 (
                (index & 1) == 0 ? _min.x : _max.x,
                (index & 2) == 0 ? _min.y : _max.y,
                (index & 4) == 0 ? _min.z : _max.z
            );
        }
    }

    public delegate bool NodeVisitor (Node node);

    public class Node : Object {
        private weak Node? _parent;
        private Node[] _children = {};
        private Vec3 _position;
        private Vec3 _rotation;
        private Vec3 _scale;
        private double _opacity;
        private bool _visible;

        public signal void tree_changed ();

        public string name { get; set; default = ""; }

        public Node? parent {
            get { return _parent; }
        }

        public int child_count {
            get { return _children.length; }
        }

        public Vec3 position {
            get { return _position; }
            set {
                _position = value;
                tree_changed ();
            }
        }

        public Vec3 rotation {
            get { return _rotation; }
            set {
                _rotation = value;
                tree_changed ();
            }
        }

        public Vec3 scale {
            get { return _scale; }
            set {
                _scale = value;
                tree_changed ();
            }
        }

        public double opacity {
            get { return _opacity; }
            set {
                _opacity = clamp (value, 0.0, 1.0);
                tree_changed ();
            }
        }

        public bool visible {
            get { return _visible; }
            set {
                _visible = value;
                tree_changed ();
            }
        }

        public Node (string? name = null) {
            this.name = name ?? "";
            _position = Vec3.zero ();
            _rotation = Vec3.zero ();
            _scale = Vec3.one ();
            _opacity = 1.0;
            _visible = true;
        }

        public void add_child (Node child) {
            if (child == this || child._parent == this) {
                return;
            }

            if (child._parent != null) {
                child._parent.remove_child (child);
            }

            _children += child;
            child._parent = this;
            tree_changed ();
        }

        public bool remove_child (Node child) {
            bool removed = false;
            Node[] next = {};

            foreach (var existing in _children) {
                if (existing == child) {
                    removed = true;
                    continue;
                }
                next += existing;
            }

            if (removed) {
                _children = next;
                child._parent = null;
                tree_changed ();
            }

            return removed;
        }

        public void remove_from_parent () {
            if (_parent != null) {
                _parent.remove_child (this);
            }
        }

        public void set_position_xyz (float x, float y, float z) {
            position = Vec3 (x, y, z);
        }

        public void set_rotation_xyz (float x, float y, float z) {
            rotation = Vec3 (x, y, z);
        }

        public void set_scale_xyz (float x, float y, float z) {
            scale = Vec3 (x, y, z);
        }

        public unowned Node? get_child (int index) {
            if (index < 0 || index >= _children.length) {
                return null;
            }
            return _children[index];
        }

        public unowned Node? find_by_name (string wanted_name) {
            if (name == wanted_name) {
                return this;
            }

            foreach (var child in _children) {
                unowned Node? match = child.find_by_name (wanted_name);
                if (match != null) {
                    return match;
                }
            }

            return null;
        }

        public bool traverse (NodeVisitor visitor) {
            if (!visitor (this)) {
                return false;
            }

            foreach (var child in _children) {
                if (!child.traverse (visitor)) {
                    return false;
                }
            }

            return true;
        }

        public virtual void update (double delta_seconds) {
            foreach (var child in _children) {
                child.update (delta_seconds);
            }
        }

        public Mat4 local_matrix () {
            var t = Mat4.translation (_position);
            var rz = Mat4.rotation_z (_rotation.z);
            var ry = Mat4.rotation_y (_rotation.y);
            var rx = Mat4.rotation_x (_rotation.x);
            var s = Mat4.scale (_scale);

            return Mat4.multiply (t, Mat4.multiply (rz, Mat4.multiply (ry, Mat4.multiply (rx, s))));
        }

        public Mat4 global_matrix () {
            if (_parent == null) {
                return local_matrix ();
            }

            return Mat4.multiply (_parent.global_matrix (), local_matrix ());
        }

        public Vec3 world_position () {
            return global_matrix ().transform_point (Vec3.zero ());
        }

        public virtual Bounds3D get_local_bounds () {
            return new Bounds3D ();
        }

        public Bounds3D get_world_bounds () {
            var bounds = new Bounds3D ();
            append_world_bounds (bounds, false);
            return bounds;
        }

        public Bounds3D get_visible_world_bounds () {
            var bounds = new Bounds3D ();
            append_world_bounds (bounds, true);
            return bounds;
        }

        public int count_descendants () {
            int count = 0;
            foreach (var child in _children) {
                count++;
                count += child.count_descendants ();
            }
            return count;
        }

        public int count_mesh_nodes () {
            int count = (this is MeshNode) ? 1 : 0;
            foreach (var child in _children) {
                count += child.count_mesh_nodes ();
            }
            return count;
        }

        internal void append_world_bounds (Bounds3D target_bounds, bool visible_only) {
            if (visible_only && (!_visible || _opacity <= 0.0)) {
                return;
            }

            var local_bounds = get_local_bounds ();
            if (local_bounds.valid) {
                target_bounds.include_bounds (local_bounds.transformed (global_matrix ()));
            }

            foreach (var child in _children) {
                child.append_world_bounds (target_bounds, visible_only);
            }
        }

        internal void render_tree (RenderContext context, Mat4 parent_matrix, double inherited_opacity) {
            if (!_visible || inherited_opacity <= 0.0) {
                return;
            }

            double resolved_opacity = inherited_opacity * _opacity;
            var model_matrix = Mat4.multiply (parent_matrix, local_matrix ());
            render_self (context, model_matrix, resolved_opacity);

            foreach (var child in _children) {
                child.render_tree (context, model_matrix, resolved_opacity);
            }
        }

        protected virtual void render_self (RenderContext context, Mat4 model_matrix, double inherited_opacity) {
        }

        internal virtual void dispose_gl_resources () {
            foreach (var child in _children) {
                child.dispose_gl_resources ();
            }
        }
    }

    public class GroupNode : Node {
        public GroupNode (string? name = null) {
            base (name);
        }
    }

    private class AnimationVec3Key : Object {
        public double time { get; private set; }
        public Vec3 value { get; private set; }

        public AnimationVec3Key (double time, Vec3 value) {
            this.time = time;
            this.value = value;
        }
    }

    private class ImportedAnimationTrack : Object {
        private AnimationVec3Key[] _position_keys = {};
        private AnimationVec3Key[] _rotation_keys = {};
        private AnimationVec3Key[] _scale_keys = {};
        private weak Node? _target;

        public string node_name { get; private set; default = ""; }

        public ImportedAnimationTrack (string? node_name = null) {
            this.node_name = node_name ?? "";
        }

        public void add_position_key (double time, Vec3 value) {
            _position_keys += new AnimationVec3Key (time, value);
        }

        public void add_rotation_key (double time, Vec3 value) {
            _rotation_keys += new AnimationVec3Key (time, value);
        }

        public void add_scale_key (double time, Vec3 value) {
            _scale_keys += new AnimationVec3Key (time, value);
        }

        public void bind_target (Node root) {
            _target = root.find_by_name (node_name);
        }

        public void apply (double time_ticks) {
            if (_target == null) {
                return;
            }

            if (_position_keys.length > 0) {
                _target.position = sample_vec3 (_position_keys, time_ticks, _target.position);
            }
            if (_rotation_keys.length > 0) {
                _target.rotation = sample_angles (_rotation_keys, time_ticks, _target.rotation);
            }
            if (_scale_keys.length > 0) {
                _target.scale = sample_vec3 (_scale_keys, time_ticks, _target.scale);
            }
        }

        private static Vec3 sample_vec3 (AnimationVec3Key[] keys, double time_ticks, Vec3 fallback) {
            if (keys.length == 0) {
                return fallback;
            }
            if (keys.length == 1 || time_ticks <= keys[0].time) {
                return keys[0].value;
            }

            int last_index = keys.length - 1;
            if (time_ticks >= keys[last_index].time) {
                return keys[last_index].value;
            }

            for (int i = 0; i < last_index; i++) {
                var a = keys[i];
                var b = keys[i + 1];
                if (time_ticks < a.time || time_ticks > b.time) {
                    continue;
                }

                double span = b.time - a.time;
                double t = span <= 0.000001 ? 0.0 : clamp ((time_ticks - a.time) / span, 0.0, 1.0);
                return Vec3 (
                    (float) ((double) a.value.x + ((double) b.value.x - (double) a.value.x) * t),
                    (float) ((double) a.value.y + ((double) b.value.y - (double) a.value.y) * t),
                    (float) ((double) a.value.z + ((double) b.value.z - (double) a.value.z) * t)
                );
            }

            return fallback;
        }

        private static Vec3 sample_angles (AnimationVec3Key[] keys, double time_ticks, Vec3 fallback) {
            if (keys.length == 0) {
                return fallback;
            }
            if (keys.length == 1 || time_ticks <= keys[0].time) {
                return keys[0].value;
            }

            int last_index = keys.length - 1;
            if (time_ticks >= keys[last_index].time) {
                return keys[last_index].value;
            }

            for (int i = 0; i < last_index; i++) {
                var a = keys[i];
                var b = keys[i + 1];
                if (time_ticks < a.time || time_ticks > b.time) {
                    continue;
                }

                double span = b.time - a.time;
                double t = span <= 0.000001 ? 0.0 : clamp ((time_ticks - a.time) / span, 0.0, 1.0);
                return Vec3 (
                    (float) ((double) a.value.x + shortest_angle_delta (a.value.x, b.value.x) * t),
                    (float) ((double) a.value.y + shortest_angle_delta (a.value.y, b.value.y) * t),
                    (float) ((double) a.value.z + shortest_angle_delta (a.value.z, b.value.z) * t)
                );
            }

            return fallback;
        }

        private static double shortest_angle_delta (float from, float to) {
            double delta = (double) to - (double) from;
            while (delta > Math.PI) {
                delta -= Math.PI * 2.0;
            }
            while (delta < -Math.PI) {
                delta += Math.PI * 2.0;
            }
            return delta;
        }
    }

    public class ModelAnimation : Object {
        private ImportedAnimationTrack[] _tracks = {};

        public string name { get; private set; default = ""; }
        public double duration { get; private set; default = 0.0; }
        public double ticks_per_second { get; private set; default = 1.0; }

        public int track_count {
            get { return _tracks.length; }
        }

        public double duration_seconds {
            get {
                double tps = ticks_per_second > 0.0 ? ticks_per_second : 1.0;
                return duration / tps;
            }
        }

        public ModelAnimation (string? name = null, double duration = 0.0, double ticks_per_second = 1.0) {
            this.name = name ?? "";
            this.duration = double.max (0.0, duration);
            this.ticks_per_second = ticks_per_second > 0.0 ? ticks_per_second : 1.0;
        }

        public string? get_track_node_name (int index) {
            if (index < 0 || index >= _tracks.length) {
                return null;
            }

            return _tracks[index].node_name;
        }

        internal void add_track (ImportedAnimationTrack track) {
            _tracks += track;
        }

        internal void bind_targets (Node root) {
            foreach (var track in _tracks) {
                track.bind_target (root);
            }
        }

        internal void apply_seconds (double seconds, bool loop) {
            double time_ticks = seconds * ticks_per_second;
            if (duration > 0.000001) {
                if (loop) {
                    time_ticks = time_ticks - Math.floor (time_ticks / duration) * duration;
                    if (time_ticks < 0.0) {
                        time_ticks += duration;
                    }
                } else {
                    time_ticks = clamp (time_ticks, 0.0, duration);
                }
            }

            foreach (var track in _tracks) {
                track.apply (time_ticks);
            }
        }
    }

    public class AnimatedModelNode : GroupNode {
        private ModelAnimation[] _animations = {};
        private double _animation_time = 0.0;

        public int animation_count {
            get { return _animations.length; }
        }

        public bool has_animations {
            get { return _animations.length > 0; }
        }

        public int active_animation_index { get; private set; default = -1; }
        public bool playing { get; private set; default = false; }
        public bool loop { get; set; default = true; }
        public double animation_speed { get; set; default = 1.0; }

        public signal void animation_started (int animation_index, string name);
        public signal void animation_looped (int animation_index, string name);
        public signal void animation_finished (int animation_index, string name);

        public double animation_time {
            get { return _animation_time; }
            set {
                _animation_time = double.max (0.0, value);
                apply_active_animation ();
            }
        }

        public AnimatedModelNode (string? name = null) {
            base (name);
        }

        public unowned ModelAnimation? get_animation (int index) {
            if (index < 0 || index >= _animations.length) {
                return null;
            }

            return _animations[index];
        }

        public string? get_animation_name (int index) {
            if (index < 0 || index >= _animations.length) {
                return null;
            }

            return _animations[index].name;
        }

        public double get_animation_duration_seconds (int index) {
            if (index < 0 || index >= _animations.length) {
                return 0.0;
            }

            return _animations[index].duration_seconds;
        }

        public bool play_animation (int index = 0, bool loop = true) {
            if (index < 0 || index >= _animations.length) {
                return false;
            }

            active_animation_index = index;
            this.loop = loop;
            _animation_time = 0.0;
            playing = true;
            apply_active_animation ();
            animation_started (index, _animations[index].name);
            return true;
        }

        public bool play_animation_by_name (string name, bool loop = true) {
            for (int i = 0; i < _animations.length; i++) {
                if (_animations[i].name == name) {
                    return play_animation (i, loop);
                }
            }

            return false;
        }

        public void pause_animation () {
            playing = false;
        }

        public void resume_animation () {
            playing = active_animation_index >= 0 && active_animation_index < _animations.length;
        }

        public void stop_animation () {
            playing = false;
            active_animation_index = -1;
            _animation_time = 0.0;
        }

        public void seek_animation (double seconds) {
            animation_time = seconds;
        }

        public override void update (double delta_seconds) {
            if (playing && active_animation_index >= 0 && active_animation_index < _animations.length) {
                double previous_time = _animation_time;
                _animation_time += delta_seconds * animation_speed;
                apply_active_animation ();

                var active = _animations[active_animation_index];
                if (active.duration_seconds > 0.0) {
                    if (loop && Math.floor (previous_time / active.duration_seconds) < Math.floor (_animation_time / active.duration_seconds)) {
                        animation_looped (active_animation_index, active.name);
                    } else if (!loop && _animation_time >= active.duration_seconds) {
                        playing = false;
                        _animation_time = active.duration_seconds;
                        apply_active_animation ();
                        animation_finished (active_animation_index, active.name);
                    }
                }
            }

            base.update (delta_seconds);
        }

        internal void add_animation (ModelAnimation animation) {
            _animations += animation;
            animation.bind_targets (this);
        }

        private void apply_active_animation () {
            if (active_animation_index < 0 || active_animation_index >= _animations.length) {
                return;
            }

            _animations[active_animation_index].apply_seconds (_animation_time, loop);
        }
    }

    public class Ray3D : Object {
        public Vec3 origin { get; set; }
        public Vec3 direction { get; set; }

        public Ray3D () {
            origin = Vec3.zero ();
            direction = Vec3 (0.0f, 0.0f, -1.0f);
        }

        public Ray3D.with_values (Vec3 origin, Vec3 direction) {
            this.origin = origin;
            set_direction_vector (direction);
        }

        public void set_origin_xyz (float x, float y, float z) {
            origin = Vec3 (x, y, z);
        }

        public void set_direction_vector (Vec3 direction) {
            var normalized = direction.normalized ();
            if (normalized.length () <= 0.00001f) {
                normalized = Vec3 (0.0f, 0.0f, -1.0f);
            }
            this.direction = normalized;
        }

        public void set_direction_xyz (float x, float y, float z) {
            set_direction_vector (Vec3 (x, y, z));
        }

        public Vec3 point_at (float distance) {
            return origin.add (direction.scale_by (distance));
        }
    }

    public class PickHit : Object {
        public MeshNode node { get; set; }
        public Vec3 point { get; set; }
        public Vec3 normal { get; set; }
        public float distance { get; set; default = 0.0f; }
        public int triangle_index { get; set; default = -1; }

        public PickHit (MeshNode node, Vec3 point, Vec3 normal, float distance, int triangle_index = -1) {
            this.node = node;
            this.point = point;
            this.normal = normal;
            this.distance = distance;
            this.triangle_index = triangle_index;
        }
    }

    public enum CameraProjection {
        PERSPECTIVE,
        ORTHOGRAPHIC
    }

    public enum CameraControlMode {
        NONE,
        ORBIT,
        FLY
    }

    public class CameraNode : Node {
        public CameraProjection projection { get; set; default = CameraProjection.PERSPECTIVE; }
        public float fov_y { get; set; default = (float) (Math.PI / 3.0); }
        public float near_plane { get; set; default = 0.05f; }
        public float far_plane { get; set; default = 500.0f; }
        public float orthographic_height { get; set; default = 10.0f; }

        public CameraNode (string? name = null) {
            base (name);
            position = Vec3 (0.0f, 1.5f, 6.0f);
        }

        public void set_perspective (float fov_y_radians = (float) (Math.PI / 3.0), float near_plane = 0.05f, float far_plane = 500.0f) {
            projection = CameraProjection.PERSPECTIVE;
            this.fov_y = fov_y_radians;
            this.near_plane = near_plane;
            this.far_plane = far_plane;
        }

        public void set_orthographic (float height = 10.0f, float near_plane = 0.05f, float far_plane = 500.0f) {
            projection = CameraProjection.ORTHOGRAPHIC;
            this.orthographic_height = height;
            this.near_plane = near_plane;
            this.far_plane = far_plane;
        }

        public void look_at (Vec3 target) {
            look_at_with_up (target, Vec3 (0.0f, 1.0f, 0.0f));
        }

        public void look_at_with_up (Vec3 target, Vec3 up_hint) {
            var direction = target.subtract (position).normalized ();
            if (direction.length () <= 0.00001f) {
                return;
            }

            var resolved_up = up_hint.normalized ();
            if (resolved_up.length () <= 0.00001f) {
                resolved_up = Vec3 (0.0f, 1.0f, 0.0f);
            }
            if (Math.fabs (Vec3.dot (direction, resolved_up)) > 0.999f) {
                resolved_up = Math.fabs (direction.z) < 0.999f
                    ? Vec3 (0.0f, 0.0f, 1.0f)
                    : Vec3 (1.0f, 0.0f, 0.0f);
            }

            var right = Vec3.cross (direction, resolved_up).normalized ();
            var up = Vec3.cross (right, direction).normalized ();
            // Rotation matrix columns are camera right, up, and backward.
            // Extract the Node Z-Y-X Euler representation from that basis.
            float r00 = right.x;
            float r10 = right.y;
            float r20 = right.z;
            float r21 = up.z;
            float r22 = -direction.z;
            float r01 = up.x;
            float r11 = up.y;

            float ry = (float) Math.asin (clamp (-r20, -1.0, 1.0));
            float cos_y = (float) Math.cos (ry);
            float rx;
            float rz;
            if (Math.fabs (cos_y) > 0.00001f) {
                rx = (float) Math.atan2 (r21, r22);
                rz = (float) Math.atan2 (r10, r00);
            } else {
                rx = 0.0f;
                rz = (float) Math.atan2 (-r01, r11);
            }
            rotation = Vec3 (
                rx,
                ry,
                rz
            );
        }

        public void look_at_xyz (float x, float y, float z) {
            look_at (Vec3 (x, y, z));
        }

        public void look_at_with_up_xyz (float x, float y, float z, float up_x, float up_y, float up_z) {
            look_at_with_up (Vec3 (x, y, z), Vec3 (up_x, up_y, up_z));
        }

        public Vec3 forward_vector () {
            return global_matrix ().transform_direction (Vec3 (0.0f, 0.0f, -1.0f)).normalized ();
        }

        public Vec3 right_vector () {
            return global_matrix ().transform_direction (Vec3 (1.0f, 0.0f, 0.0f)).normalized ();
        }

        public Vec3 up_vector () {
            return global_matrix ().transform_direction (Vec3 (0.0f, 1.0f, 0.0f)).normalized ();
        }

        public bool frame_bounds (Bounds3D bounds, float padding = 1.25f) {
            if (!bounds.valid) {
                return false;
            }

            Vec3 target = bounds.center;
            float radius = float.max (0.05f, bounds.radius * float.max (1.0f, padding));
            float distance;

            if (projection == CameraProjection.ORTHOGRAPHIC) {
                orthographic_height = float.max (radius * 2.0f, 0.1f);
                distance = radius * 2.0f;
            } else {
                float half_fov = float.max (0.05f, fov_y * 0.5f);
                distance = radius / (float) Math.sin (half_fov);
            }

            Vec3 forward = forward_vector ();
            if (forward.length () <= 0.00001f) {
                forward = Vec3 (0.0f, 0.0f, -1.0f);
            }

            position = target.subtract (forward.scale_by (distance));
            look_at (target);
            return true;
        }

        public bool frame_node (Node node, float padding = 1.25f) {
            return frame_bounds (node.get_visible_world_bounds (), padding);
        }

        public bool frame_bounds_from_direction (Bounds3D bounds, Vec3 view_direction, Vec3 up, float padding = 1.25f) {
            if (!bounds.valid) {
                return false;
            }

            Vec3 offset_direction = view_direction.normalized ();
            if (offset_direction.length () <= 0.00001f) {
                return false;
            }

            Vec3 target = bounds.center;
            float radius = float.max (0.05f, bounds.radius * float.max (1.0f, padding));
            float distance;
            if (projection == CameraProjection.ORTHOGRAPHIC) {
                orthographic_height = float.max (radius * 2.0f, 0.1f);
                distance = radius * 2.0f;
            } else {
                float half_fov = float.max (0.05f, fov_y * 0.5f);
                distance = radius / (float) Math.sin (half_fov);
            }

            position = target.add (offset_direction.scale_by (distance));
            look_at_with_up (target, up);
            return true;
        }

        public Mat4 view_matrix () {
            return global_matrix ().inverted ();
        }

        public Mat4 projection_matrix (float aspect) {
            if (projection == CameraProjection.ORTHOGRAPHIC) {
                return Mat4.orthographic (orthographic_height * aspect, orthographic_height, near_plane, far_plane);
            }

            return Mat4.perspective (fov_y, aspect, near_plane, far_plane);
        }
    }

    public class CameraBookmark : Object {
        public Vec3 position { get; set; }
        public Vec3 rotation { get; set; }
        public CameraProjection projection { get; set; default = CameraProjection.PERSPECTIVE; }
        public float fov_y { get; set; default = (float) (Math.PI / 3.0); }
        public float near_plane { get; set; default = 0.05f; }
        public float far_plane { get; set; default = 500.0f; }
        public float orthographic_height { get; set; default = 10.0f; }

        public CameraBookmark (CameraNode camera) {
            position = camera.position;
            rotation = camera.rotation;
            projection = camera.projection;
            fov_y = camera.fov_y;
            near_plane = camera.near_plane;
            far_plane = camera.far_plane;
            orthographic_height = camera.orthographic_height;
        }

        public void apply_to (CameraNode camera) {
            camera.position = position;
            camera.rotation = rotation;
            camera.projection = projection;
            camera.fov_y = fov_y;
            camera.near_plane = near_plane;
            camera.far_plane = far_plane;
            camera.orthographic_height = orthographic_height;
        }
    }

    public enum LightKind {
        DIRECTIONAL,
        POINT,
        SPOT
    }

    public class LightNode : Node {
        public LightKind kind { get; set; default = LightKind.POINT; }
        public Color color { get; set; default = Color.rgba (1.0f, 1.0f, 1.0f, 1.0f); }
        public float intensity { get; set; default = 1.0f; }
        public float range { get; set; default = 12.0f; }
        public float inner_cone { get; set; default = 0.35f; }
        public float outer_cone { get; set; default = 0.65f; }

        public LightNode (LightKind kind = LightKind.POINT, string? name = null) {
            base (name);
            this.kind = kind;
        }

        public void set_color_rgba (float r, float g, float b, float a = 1.0f) {
            color = Color.rgba (r, g, b, a);
        }

        public void set_color_rgb255 (int r, int g, int b, float a = 1.0f) {
            color = Color.rgb255 (clamp_byte (r), clamp_byte (g), clamp_byte (b), a);
        }

        public Vec3 direction () {
            Vec3 origin = world_position ();
            Vec3 forward = global_matrix ().transform_point (Vec3 (0.0f, 0.0f, -1.0f));
            return forward.subtract (origin).normalized ();
        }
    }

    public class AssetResolver : Object {
        private string[] _roots = {};

        public int root_count {
            get { return _roots.length; }
        }

        public AssetResolver () {
        }

        public AssetResolver.with_default_roots () {
            add_default_roots ();
        }

        public AssetResolver.for_model_path (string model_path) {
            add_default_roots ();
            string? dir = Path.get_dirname (model_path);
            if (dir != null && dir.length > 0 && dir != ".") {
                add_root (dir);
            }
        }

        public void add_default_roots () {
            add_root (".");
            add_root ("examples/assets");
            add_root ("assets");
            add_root ("../assets");
        }

        public void add_root (string root) {
            if (root.length == 0) {
                return;
            }
            _roots += root;
        }

        public string? get_root (int index) {
            if (index < 0 || index >= _roots.length) {
                return null;
            }
            return _roots[index];
        }

        public string? resolve (string path) {
            if (path.length == 0) {
                return null;
            }

            if (Path.is_absolute (path) && FileUtils.test (path, FileTest.EXISTS)) {
                return path;
            }

            if (FileUtils.test (path, FileTest.EXISTS)) {
                return path;
            }

            foreach (var root in _roots) {
                string candidate = Path.build_filename (root, path);
                if (FileUtils.test (candidate, FileTest.EXISTS)) {
                    return candidate;
                }
            }

            return null;
        }

        public string? resolve_in_subdir (string subdir, string name) {
            string? direct = resolve (name);
            if (direct != null) {
                return direct;
            }

            return resolve (Path.build_filename (subdir, name));
        }

        public string? resolve_texture (string name) {
            return resolve_in_subdir ("textures", name);
        }

        public string? resolve_model (string name) {
            return resolve_in_subdir ("models", name);
        }

        public string require (string path) throws Error {
            string? resolved = resolve (path);
            if (resolved == null) {
                throw new IOError.NOT_FOUND ("Could not resolve asset '%s'".printf (path));
            }
            return resolved;
        }

        public string require_texture (string name) throws Error {
            string? resolved = resolve_texture (name);
            if (resolved == null) {
                throw new IOError.NOT_FOUND ("Could not resolve texture '%s'".printf (name));
            }
            return resolved;
        }

        public string require_model (string name) throws Error {
            string? resolved = resolve_model (name);
            if (resolved == null) {
                throw new IOError.NOT_FOUND ("Could not resolve model '%s'".printf (name));
            }
            return resolved;
        }
    }

    public class Texture2D : Object {
        private uint _texture_id = 0;
        private uint8[] _pixels = {};

        public string path { get; private set; default = ""; }
        public int width { get; private set; default = 0; }
        public int height { get; private set; default = 0; }
        public bool repeat { get; set; default = true; }
        public bool generate_mipmaps { get; set; default = true; }

        public Texture2D.from_file (string path) throws Error {
            load_from_file (path);
        }

        public static Texture2D load_file (string path) throws Error {
            return new Texture2D.from_file (path);
        }

        internal uint texture_id {
            get { return _texture_id; }
        }

        internal bool has_pixels {
            get { return width > 0 && height > 0 && _pixels.length > 0; }
        }

        public void dispose_gl () {
            if (_texture_id == 0) {
                return;
            }

            uint[] textures = { _texture_id };
            GL.delete_textures (1, textures);
            _texture_id = 0;
        }

        internal uint ensure_uploaded () {
            if (_texture_id != 0 || !has_pixels) {
                return _texture_id;
            }

            uint[] textures = new uint[1];
            GL.gen_textures (1, textures);
            _texture_id = textures[0];

            GL.active_texture (GL.TEXTURE0);
            GL.bind_texture (GL.TEXTURE_2D, _texture_id);
            GL.pixel_store_i (GL.UNPACK_ALIGNMENT, 1);
            GL.tex_parameter_i (GL.TEXTURE_2D, GL.TEXTURE_WRAP_S, repeat ? (int) GL.REPEAT : (int) GL.CLAMP_TO_EDGE);
            GL.tex_parameter_i (GL.TEXTURE_2D, GL.TEXTURE_WRAP_T, repeat ? (int) GL.REPEAT : (int) GL.CLAMP_TO_EDGE);
            GL.tex_parameter_i (GL.TEXTURE_2D, GL.TEXTURE_MAG_FILTER, (int) GL.LINEAR);
            GL.tex_parameter_i (GL.TEXTURE_2D, GL.TEXTURE_MIN_FILTER, generate_mipmaps ? (int) GL.LINEAR_MIPMAP_LINEAR : (int) GL.LINEAR);
            GL.tex_image_2d_u8 (GL.TEXTURE_2D, 0, (int) GL.RGBA, width, height, 0, GL.RGBA, GL.UNSIGNED_BYTE, _pixels);

            if (generate_mipmaps) {
                GL.generate_mipmap (GL.TEXTURE_2D);
            }

            GL.bind_texture (GL.TEXTURE_2D, 0);
            return _texture_id;
        }

        private void load_from_file (string requested_path) throws Error {
            var pixbuf = new Gdk.Pixbuf.from_file (requested_path);
            if (!pixbuf.get_has_alpha ()) {
                pixbuf = pixbuf.add_alpha (false, 0, 0, 0);
            }

            path = requested_path;
            width = pixbuf.get_width ();
            height = pixbuf.get_height ();
            int channels = pixbuf.get_n_channels ();
            int rowstride = pixbuf.get_rowstride ();
            unowned uint8[] source = pixbuf.get_pixels ();
            _pixels = new uint8[width * height * 4];

            for (int y = 0; y < height; y++) {
                int src_row = y * rowstride;
                int dst_row = (height - 1 - y) * width * 4;

                for (int x = 0; x < width; x++) {
                    int src = src_row + x * channels;
                    int dst = dst_row + x * 4;
                    _pixels[dst] = source[src];
                    _pixels[dst + 1] = source[src + 1];
                    _pixels[dst + 2] = source[src + 2];
                    _pixels[dst + 3] = channels >= 4 ? source[src + 3] : 255;
                }
            }

            dispose_gl ();
        }
    }

    public class Material3D : Object {
        private Vec2 _texture_scale;
        private Vec2 _texture_offset;

        public Color albedo { get; set; default = Color.rgba (0.8f, 0.82f, 0.86f, 1.0f); }
        public Color specular { get; set; default = Color.rgba (0.45f, 0.45f, 0.45f, 1.0f); }
        public Color emission { get; set; default = Color.rgba (0.0f, 0.0f, 0.0f, 1.0f); }
        public float shininess { get; set; default = 32.0f; }
        public float metallic { get; set; default = 0.0f; }
        public float roughness { get; set; default = 0.55f; }
        public bool casts_shadows { get; set; default = true; }
        public bool receives_shadows { get; set; default = true; }
        public string imported_texture_path { get; set; default = ""; }
        public Texture2D? texture { get; set; default = null; }
        public Vec2 texture_scale {
            get { return _texture_scale; }
            set { _texture_scale = value; }
        }
        public Vec2 texture_offset {
            get { return _texture_offset; }
            set { _texture_offset = value; }
        }

        public Material3D () {
            _texture_scale = Vec2 (1.0f, 1.0f);
            _texture_offset = Vec2 (0.0f, 0.0f);
        }

        public Material3D.with_albedo (Color albedo) {
            this ();
            this.albedo = albedo;
        }

        public void set_albedo_rgba (float r, float g, float b, float a = 1.0f) {
            albedo = Color.rgba (r, g, b, a);
        }

        public void set_albedo_rgb255 (int r, int g, int b, float a = 1.0f) {
            albedo = Color.rgb255 (clamp_byte (r), clamp_byte (g), clamp_byte (b), a);
        }

        public void set_specular_rgba (float r, float g, float b, float a = 1.0f) {
            specular = Color.rgba (r, g, b, a);
        }

        public void set_specular_rgb255 (int r, int g, int b, float a = 1.0f) {
            specular = Color.rgb255 (clamp_byte (r), clamp_byte (g), clamp_byte (b), a);
        }

        public void set_emission_rgba (float r, float g, float b, float a = 1.0f) {
            emission = Color.rgba (r, g, b, a);
        }

        public void set_texture_object (Texture2D? texture) {
            this.texture = texture;
        }

        public void set_texture_from_file (string path) throws Error {
            imported_texture_path = path;
            texture = new Texture2D.from_file (path);
        }

        public void set_texture_from_asset (string name) throws Error {
            var resolver = new AssetResolver.with_default_roots ();
            set_texture_from_file (resolver.require_texture (name));
        }

        public void clear_texture () {
            texture = null;
            imported_texture_path = "";
        }

        public void set_texture_uv_scale (float u, float v) {
            _texture_scale = Vec2 (u, v);
        }

        public void set_texture_uv_offset (float u, float v) {
            _texture_offset = Vec2 (u, v);
        }

        public bool is_transparent (double inherited_opacity = 1.0) {
            return ((double) albedo.a * inherited_opacity) < 0.999;
        }

        internal void dispose_gl_resources () {
            if (texture != null) {
                texture.dispose_gl ();
            }
        }
    }

    public class Mesh : Object {
        public float[] vertex_data;
        public uint[] index_data;
        public int vertex_count { get; private set; default = 0; }
        public int index_count { get; private set; default = 0; }
        public bool has_indices {
            get { return index_count > 0; }
        }
        public float bounding_radius { get; private set; default = 0.0f; }
        public Bounds3D local_bounds { get; private set; }

        public Mesh (float[] vertex_data) {
            local_bounds = new Bounds3D ();
            index_data = {};
            set_vertex_data (vertex_data);
        }

        public Mesh.indexed (float[] vertex_data, uint[] index_data) {
            local_bounds = new Bounds3D ();
            set_vertex_data (vertex_data);
            set_index_data (index_data);
        }

        public void set_vertex_data (float[] value) {
            // GI callers (including SQGI) own the temporary marshalled array.
            // Keep an independent copy for the lifetime of the mesh.
            vertex_data = value.copy ();
            vertex_count = vertex_data.length / 8;
            bounding_radius = 0.0f;
            local_bounds.set_empty ();

            for (int i = 0; i + 7 < vertex_data.length; i += 8) {
                Vec3 position = Vec3 (vertex_data[i], vertex_data[i + 1], vertex_data[i + 2]);
                float r = position.length ();
                if (r > bounding_radius) {
                    bounding_radius = r;
                }
                local_bounds.include_point (position);
            }
        }

        public void set_index_data (uint[] value) {
            index_data = value.copy ();
            index_count = index_data.length;
        }
    }

    public class MeshNode : Node {
        private uint _vao = 0;
        private uint _vbo = 0;
        private uint _ebo = 0;
        private bool _uploaded = false;

        public Mesh mesh { get; set; }
        public Material3D material { get; set; }

        internal uint vao_id {
            get { return _vao; }
        }

        internal int vertex_count {
            get { return mesh.vertex_count; }
        }

        internal int index_count {
            get { return mesh.index_count; }
        }

        internal bool uses_indices {
            get { return mesh.has_indices; }
        }

        public MeshNode (Mesh mesh, string? name = null) {
            base (name);
            this.mesh = mesh;
            material = new Material3D ();
        }

        protected override void render_self (RenderContext context, Mat4 model_matrix, double inherited_opacity) {
            ensure_uploaded ();
            if (material.is_transparent (inherited_opacity)) {
                context.add_transparent_mesh (this, model_matrix, material, inherited_opacity);
            } else {
                context.renderer.draw_mesh (this, model_matrix, material, inherited_opacity);
            }
        }

        public override Bounds3D get_local_bounds () {
            return mesh.local_bounds;
        }

        public PickHit? pick (Ray3D ray) {
            if (!visible || opacity <= 0.0 || mesh.vertex_count <= 0) {
                return null;
            }

            Mat4 model = global_matrix ();
            Mat4 inverse = model.inverted ();
            Vec3 local_origin = inverse.transform_point (ray.origin);
            Vec3 local_direction = inverse.transform_direction (ray.direction).normalized ();

            if (local_direction.length () <= 0.00001f || !intersects_local_bounds (local_origin, local_direction)) {
                return null;
            }

            float best_t = float.MAX;
            int best_triangle = -1;
            Vec3 best_normal = Vec3 (0.0f, 1.0f, 0.0f);
            float[] data = mesh.vertex_data;

            if (mesh.has_indices) {
                for (int i = 0; i + 2 < mesh.index_count; i += 3) {
                    int ai = (int) mesh.index_data[i] * 8;
                    int bi = (int) mesh.index_data[i + 1] * 8;
                    int ci = (int) mesh.index_data[i + 2] * 8;
                    if (ai + 2 >= data.length || bi + 2 >= data.length || ci + 2 >= data.length) {
                        continue;
                    }

                    Vec3 a = vertex_position_at (data, ai);
                    Vec3 b = vertex_position_at (data, bi);
                    Vec3 c = vertex_position_at (data, ci);
                    float t;

                    if (ray_triangle_intersection (local_origin, local_direction, a, b, c, out t) && t < best_t) {
                        best_t = t;
                        best_triangle = i / 3;
                        best_normal = Vec3.cross (b.subtract (a), c.subtract (a)).normalized ();
                    }
                }
            } else {
                for (int i = 0; i + 23 < data.length; i += 24) {
                    Vec3 a = vertex_position_at (data, i);
                    Vec3 b = vertex_position_at (data, i + 8);
                    Vec3 c = vertex_position_at (data, i + 16);
                    float t;

                    if (ray_triangle_intersection (local_origin, local_direction, a, b, c, out t) && t < best_t) {
                        best_t = t;
                        best_triangle = i / 24;
                        best_normal = Vec3.cross (b.subtract (a), c.subtract (a)).normalized ();
                    }
                }
            }

            if (best_triangle < 0) {
                return null;
            }

            Vec3 local_point = local_origin.add (local_direction.scale_by (best_t));
            Vec3 world_point = model.transform_point (local_point);
            Vec3 world_normal = model.transform_direction (best_normal).normalized ();
            float world_distance = world_point.subtract (ray.origin).length ();
            return new PickHit (this, world_point, world_normal, world_distance, best_triangle);
        }

        private bool intersects_local_bounds (Vec3 origin, Vec3 direction) {
            float radius = mesh.bounding_radius;
            if (radius <= 0.00001f) {
                return true;
            }

            float b = Vec3.dot (origin, direction);
            float c = Vec3.dot (origin, origin) - radius * radius;
            if (c > 0.0f && b > 0.0f) {
                return false;
            }

            return b * b - c >= 0.0f;
        }

        private static Vec3 vertex_position_at (float[] data, int index) {
            return Vec3 (data[index], data[index + 1], data[index + 2]);
        }

        private static bool ray_triangle_intersection (Vec3 origin, Vec3 direction, Vec3 a, Vec3 b, Vec3 c, out float t) {
            const float EPSILON = 0.000001f;
            t = 0.0f;

            Vec3 edge1 = b.subtract (a);
            Vec3 edge2 = c.subtract (a);
            Vec3 p = Vec3.cross (direction, edge2);
            float det = Vec3.dot (edge1, p);

            if (Math.fabs (det) < EPSILON) {
                return false;
            }

            float inv_det = 1.0f / det;
            Vec3 s = origin.subtract (a);
            float u = inv_det * Vec3.dot (s, p);
            if (u < 0.0f || u > 1.0f) {
                return false;
            }

            Vec3 q = Vec3.cross (s, edge1);
            float v = inv_det * Vec3.dot (direction, q);
            if (v < 0.0f || u + v > 1.0f) {
                return false;
            }

            t = inv_det * Vec3.dot (edge2, q);
            return t > EPSILON;
        }

        internal override void dispose_gl_resources () {
            material.dispose_gl_resources ();

            if (_vbo != 0) {
                uint[] buffers = { _vbo };
                GL.delete_buffers (1, buffers);
                _vbo = 0;
            }
            if (_ebo != 0) {
                uint[] buffers = { _ebo };
                GL.delete_buffers (1, buffers);
                _ebo = 0;
            }
            if (_vao != 0) {
                uint[] arrays = { _vao };
                GL.delete_vertex_arrays (1, arrays);
                _vao = 0;
            }
            _uploaded = false;
            base.dispose_gl_resources ();
        }

        private void ensure_uploaded () {
            if (_uploaded || mesh.vertex_count <= 0) {
                return;
            }

            uint[] vaos = new uint[1];
            uint[] vbos = new uint[1];
            GL.gen_vertex_arrays (1, vaos);
            GL.gen_buffers (1, vbos);
            _vao = vaos[0];
            _vbo = vbos[0];

            GL.bind_vertex_array (_vao);
            GL.bind_buffer (GL.ARRAY_BUFFER, _vbo);
            GL.buffer_data_float (GL.ARRAY_BUFFER, (size_t) (mesh.vertex_data.length * (int) sizeof (float)), mesh.vertex_data, GL.STATIC_DRAW);

            int stride = 8 * (int) sizeof (float);
            GL.enable_vertex_attrib_array (0);
            GL.vertex_attrib_pointer (0, 3, GL.FLOAT, 0, stride, null);
            GL.enable_vertex_attrib_array (1);
            GL.vertex_attrib_pointer (1, 3, GL.FLOAT, 0, stride, (void*) (3 * (int) sizeof (float)));
            GL.enable_vertex_attrib_array (2);
            GL.vertex_attrib_pointer (2, 2, GL.FLOAT, 0, stride, (void*) (6 * (int) sizeof (float)));

            if (mesh.has_indices) {
                uint[] ebos = new uint[1];
                GL.gen_buffers (1, ebos);
                _ebo = ebos[0];
                GL.bind_buffer (GL.ELEMENT_ARRAY_BUFFER, _ebo);
                GL.buffer_data_uint (GL.ELEMENT_ARRAY_BUFFER, (size_t) (mesh.index_data.length * (int) sizeof (uint)), mesh.index_data, GL.STATIC_DRAW);
            }

            _uploaded = true;
        }
    }

    private class FloatBuilder : Object {
        private float[] _values = {};

        public void add (float value) {
            _values += value;
        }

        public float[] to_array () {
            return _values;
        }
    }

    public class MeshPrimitives : Object {
        public static Mesh cube (float size = 1.0f) {
            float h = size * 0.5f;
            var v = new FloatBuilder ();

            add_face (v, Vec3 (-h, -h, h), Vec3 (h, -h, h), Vec3 (h, h, h), Vec3 (-h, h, h), Vec3 (0.0f, 0.0f, 1.0f));
            add_face (v, Vec3 (h, -h, -h), Vec3 (-h, -h, -h), Vec3 (-h, h, -h), Vec3 (h, h, -h), Vec3 (0.0f, 0.0f, -1.0f));
            add_face (v, Vec3 (-h, -h, -h), Vec3 (-h, -h, h), Vec3 (-h, h, h), Vec3 (-h, h, -h), Vec3 (-1.0f, 0.0f, 0.0f));
            add_face (v, Vec3 (h, -h, h), Vec3 (h, -h, -h), Vec3 (h, h, -h), Vec3 (h, h, h), Vec3 (1.0f, 0.0f, 0.0f));
            add_face (v, Vec3 (-h, h, h), Vec3 (h, h, h), Vec3 (h, h, -h), Vec3 (-h, h, -h), Vec3 (0.0f, 1.0f, 0.0f));
            add_face (v, Vec3 (-h, -h, -h), Vec3 (h, -h, -h), Vec3 (h, -h, h), Vec3 (-h, -h, h), Vec3 (0.0f, -1.0f, 0.0f));

            return new Mesh (v.to_array ());
        }

        public static Mesh plane (float width = 1.0f, float depth = 1.0f) {
            float hw = width * 0.5f;
            float hd = depth * 0.5f;
            var v = new FloatBuilder ();
            add_face (v, Vec3 (-hw, 0.0f, hd), Vec3 (hw, 0.0f, hd), Vec3 (hw, 0.0f, -hd), Vec3 (-hw, 0.0f, -hd), Vec3 (0.0f, 1.0f, 0.0f));
            return new Mesh (v.to_array ());
        }

        public static Mesh sphere (float radius = 0.5f, int rings = 24, int segments = 32) {
            int safe_rings = int.max (4, rings);
            int safe_segments = int.max (8, segments);
            var v = new FloatBuilder ();

            for (int y = 0; y < safe_rings; y++) {
                float v0 = (float) y / (float) safe_rings;
                float v1 = (float) (y + 1) / (float) safe_rings;
                float theta0 = v0 * (float) Math.PI;
                float theta1 = v1 * (float) Math.PI;

                for (int x = 0; x < safe_segments; x++) {
                    float u0 = (float) x / (float) safe_segments;
                    float u1 = (float) (x + 1) / (float) safe_segments;
                    float phi0 = u0 * (float) Math.PI * 2.0f;
                    float phi1 = u1 * (float) Math.PI * 2.0f;

                    Vec3 p00 = sphere_point (radius, theta0, phi0);
                    Vec3 p10 = sphere_point (radius, theta0, phi1);
                    Vec3 p11 = sphere_point (radius, theta1, phi1);
                    Vec3 p01 = sphere_point (radius, theta1, phi0);

                    append_vertex (v, p00, p00.normalized (), Vec2 (u0, v0));
                    append_vertex (v, p01, p01.normalized (), Vec2 (u0, v1));
                    append_vertex (v, p11, p11.normalized (), Vec2 (u1, v1));
                    append_vertex (v, p00, p00.normalized (), Vec2 (u0, v0));
                    append_vertex (v, p11, p11.normalized (), Vec2 (u1, v1));
                    append_vertex (v, p10, p10.normalized (), Vec2 (u1, v0));
                }
            }

            return new Mesh (v.to_array ());
        }

        public static Mesh cylinder (float radius = 0.5f, float height = 1.0f, int segments = 32) {
            int safe_segments = int.max (8, segments);
            float half = height * 0.5f;
            var v = new FloatBuilder ();

            for (int i = 0; i < safe_segments; i++) {
                float u0 = (float) i / (float) safe_segments;
                float u1 = (float) (i + 1) / (float) safe_segments;
                float a0 = u0 * (float) Math.PI * 2.0f;
                float a1 = u1 * (float) Math.PI * 2.0f;
                Vec3 b0 = Vec3 ((float) Math.cos (a0) * radius, -half, (float) Math.sin (a0) * radius);
                Vec3 b1 = Vec3 ((float) Math.cos (a1) * radius, -half, (float) Math.sin (a1) * radius);
                Vec3 t0 = Vec3 (b0.x, half, b0.z);
                Vec3 t1 = Vec3 (b1.x, half, b1.z);
                Vec3 n0 = Vec3 (b0.x, 0.0f, b0.z).normalized ();
                Vec3 n1 = Vec3 (b1.x, 0.0f, b1.z).normalized ();

                append_vertex (v, b0, n0, Vec2 (u0, 0.0f));
                append_vertex (v, b1, n1, Vec2 (u1, 0.0f));
                append_vertex (v, t1, n1, Vec2 (u1, 1.0f));
                append_vertex (v, b0, n0, Vec2 (u0, 0.0f));
                append_vertex (v, t1, n1, Vec2 (u1, 1.0f));
                append_vertex (v, t0, n0, Vec2 (u0, 1.0f));

                append_vertex (v, Vec3 (0.0f, half, 0.0f), Vec3 (0.0f, 1.0f, 0.0f), Vec2 (0.5f, 0.5f));
                append_vertex (v, t1, Vec3 (0.0f, 1.0f, 0.0f), Vec2 (1.0f, 0.0f));
                append_vertex (v, t0, Vec3 (0.0f, 1.0f, 0.0f), Vec2 (0.0f, 0.0f));

                append_vertex (v, Vec3 (0.0f, -half, 0.0f), Vec3 (0.0f, -1.0f, 0.0f), Vec2 (0.5f, 0.5f));
                append_vertex (v, b0, Vec3 (0.0f, -1.0f, 0.0f), Vec2 (0.0f, 0.0f));
                append_vertex (v, b1, Vec3 (0.0f, -1.0f, 0.0f), Vec2 (1.0f, 0.0f));
            }

            return new Mesh (v.to_array ());
        }

        private static Vec3 sphere_point (float radius, float theta, float phi) {
            float st = (float) Math.sin (theta);
            return Vec3 (
                radius * st * (float) Math.cos (phi),
                radius * (float) Math.cos (theta),
                radius * st * (float) Math.sin (phi)
            );
        }

        private static void add_face (FloatBuilder values, Vec3 p0, Vec3 p1, Vec3 p2, Vec3 p3, Vec3 normal) {
            append_vertex (values, p0, normal, Vec2 (0.0f, 0.0f));
            append_vertex (values, p1, normal, Vec2 (1.0f, 0.0f));
            append_vertex (values, p2, normal, Vec2 (1.0f, 1.0f));
            append_vertex (values, p0, normal, Vec2 (0.0f, 0.0f));
            append_vertex (values, p2, normal, Vec2 (1.0f, 1.0f));
            append_vertex (values, p3, normal, Vec2 (0.0f, 1.0f));
        }

        private static void append_vertex (FloatBuilder values, Vec3 position, Vec3 normal, Vec2 uv) {
            values.add (position.x);
            values.add (position.y);
            values.add (position.z);
            values.add (normal.x);
            values.add (normal.y);
            values.add (normal.z);
            values.add (uv.x);
            values.add (uv.y);
        }
    }

    public enum TransformGizmoMode {
        TRANSLATE,
        ROTATE,
        SCALE
    }

    public class TransformGizmo : GroupNode {
        private weak Node? _target;

        public TransformGizmoMode mode { get; set; default = TransformGizmoMode.TRANSLATE; }
        public float visual_scale { get; set; default = 1.0f; }

        public Node? target {
            get { return _target; }
            set {
                _target = value;
                visible = _target != null;
                sync_to_target ();
            }
        }

        public TransformGizmo (string? name = "transform-gizmo") {
            base (name);
            visible = false;
            add_axis ("x-axis", Vec3 (1.0f, 0.0f, 0.0f), Color.rgb255 (235, 82, 82));
            add_axis ("y-axis", Vec3 (0.0f, 1.0f, 0.0f), Color.rgb255 (92, 205, 118));
            add_axis ("z-axis", Vec3 (0.0f, 0.0f, 1.0f), Color.rgb255 (82, 145, 235));
        }

        public void attach_to (Node? target) {
            this.target = target;
        }

        public void clear_target () {
            target = null;
        }

        public void sync_to_target () {
            if (_target == null) {
                return;
            }

            position = _target.world_position ();
            rotation = Vec3.zero ();
            scale = Vec3 (visual_scale, visual_scale, visual_scale);
        }

        public void apply_axis_delta (float x, float y, float z) {
            if (_target == null) {
                return;
            }

            var delta = Vec3 (x, y, z);
            switch (mode) {
            case TransformGizmoMode.TRANSLATE:
                _target.position = _target.position.add (delta);
                break;
            case TransformGizmoMode.ROTATE:
                _target.rotation = _target.rotation.add (delta);
                break;
            case TransformGizmoMode.SCALE:
                _target.scale = Vec3 (
                    float.max (0.001f, _target.scale.x + x),
                    float.max (0.001f, _target.scale.y + y),
                    float.max (0.001f, _target.scale.z + z)
                );
                break;
            }

            sync_to_target ();
        }

        public override void update (double delta_seconds) {
            sync_to_target ();
            base.update (delta_seconds);
        }

        private void add_axis (string name, Vec3 axis, Color color) {
            var bar = new MeshNode (MeshPrimitives.cube (1.0f), name);
            bar.material.albedo = color;
            bar.material.emission = Color.rgba (color.r * 0.12f, color.g * 0.12f, color.b * 0.12f, 1.0f);
            bar.material.shininess = 20.0f;

            if (axis.x > 0.0f) {
                bar.set_position_xyz (0.55f, 0.0f, 0.0f);
                bar.set_scale_xyz (1.1f, 0.035f, 0.035f);
            } else if (axis.y > 0.0f) {
                bar.set_position_xyz (0.0f, 0.55f, 0.0f);
                bar.set_scale_xyz (0.035f, 1.1f, 0.035f);
            } else {
                bar.set_position_xyz (0.0f, 0.0f, 0.55f);
                bar.set_scale_xyz (0.035f, 0.035f, 1.1f);
            }

            add_child (bar);
        }
    }

    public enum TweenProperty {
        POSITION_X,
        POSITION_Y,
        POSITION_Z,
        ROTATION_X,
        ROTATION_Y,
        ROTATION_Z,
        SCALE_X,
        SCALE_Y,
        SCALE_Z,
        OPACITY
    }

    public class Tween : Object {
        private weak Node _target;
        private TweenProperty _property;
        private double _from;
        private double _to;
        private double _duration;
        private double _elapsed;
        private bool _repeat;
        private bool _yoyo;
        private bool _reverse;

        public bool finished { get; private set; default = false; }

        public Tween (Node target, TweenProperty property, double from, double to, double duration_seconds, bool repeat = false, bool yoyo = false) {
            _target = target;
            _property = property;
            _from = from;
            _to = to;
            _duration = double.max (0.0001, duration_seconds);
            _elapsed = 0.0;
            _repeat = repeat;
            _yoyo = yoyo;
            _reverse = false;
        }

        public void update (double delta_seconds) {
            if (finished) {
                return;
            }

            _elapsed += delta_seconds;
            double t = clamp (_elapsed / _duration, 0.0, 1.0);
            double eased = t * t * (3.0 - 2.0 * t);
            double start = _reverse ? _to : _from;
            double end = _reverse ? _from : _to;
            apply (start + (end - start) * eased);

            if (_elapsed >= _duration) {
                if (_repeat) {
                    _elapsed = 0.0;
                    if (_yoyo) {
                        _reverse = !_reverse;
                    }
                } else {
                    finished = true;
                }
            }
        }

        private void apply (double value) {
            float v = (float) value;

            switch (_property) {
            case TweenProperty.POSITION_X:
                var p = _target.position;
                p.x = v;
                _target.position = p;
                break;
            case TweenProperty.POSITION_Y:
                var p = _target.position;
                p.y = v;
                _target.position = p;
                break;
            case TweenProperty.POSITION_Z:
                var p = _target.position;
                p.z = v;
                _target.position = p;
                break;
            case TweenProperty.ROTATION_X:
                var r = _target.rotation;
                r.x = v;
                _target.rotation = r;
                break;
            case TweenProperty.ROTATION_Y:
                var r = _target.rotation;
                r.y = v;
                _target.rotation = r;
                break;
            case TweenProperty.ROTATION_Z:
                var r = _target.rotation;
                r.z = v;
                _target.rotation = r;
                break;
            case TweenProperty.SCALE_X:
                var s = _target.scale;
                s.x = v;
                _target.scale = s;
                break;
            case TweenProperty.SCALE_Y:
                var s = _target.scale;
                s.y = v;
                _target.scale = s;
                break;
            case TweenProperty.SCALE_Z:
                var s = _target.scale;
                s.z = v;
                _target.scale = s;
                break;
            case TweenProperty.OPACITY:
                _target.opacity = value;
                break;
            }
        }
    }

    public class Timeline : Object {
        private Tween[] _tweens = {};

        public void add (Tween tween) {
            _tweens += tween;
        }

        public void clear () {
            _tweens = {};
        }

        public void update (double delta_seconds) {
            Tween[] active = {};
            foreach (var tween in _tweens) {
                tween.update (delta_seconds);
                if (!tween.finished) {
                    active += tween;
                }
            }
            _tweens = active;
        }
    }

    public class Scene : Object {
        public GroupNode root { get; private set; }
        public CameraNode camera { get; private set; }
        public Timeline timeline { get; private set; }
        public Color background { get; set; default = Color.rgb255 (17, 19, 24, 1.0f); }
        public Color ambient_light { get; set; default = Color.rgba (0.08f, 0.09f, 0.11f, 1.0f); }
        public bool paused { get; set; default = false; }

        public Scene () {
            root = new GroupNode ("root");
            camera = new CameraNode ("camera");
            timeline = new Timeline ();
            root.add_child (camera);
        }

        public void set_background_rgba (float r, float g, float b, float a = 1.0f) {
            background = Color.rgba (r, g, b, a);
        }

        public void set_background_rgb255 (int r, int g, int b, float a = 1.0f) {
            background = Color.rgb255 (clamp_byte (r), clamp_byte (g), clamp_byte (b), a);
        }

        public void set_ambient_light_rgba (float r, float g, float b, float a = 1.0f) {
            ambient_light = Color.rgba (r, g, b, a);
        }

        public void set_active_camera (CameraNode camera) {
            this.camera = camera;
            if (camera.parent == null) {
                root.add_child (camera);
            }
        }

        public void update (double delta_seconds) {
            if (paused) {
                return;
            }

            timeline.update (delta_seconds);
            root.update (delta_seconds);
        }

        public LightNode[] collect_lights () {
            LightNode[] lights = {};
            root.traverse ((node) => {
                if (node is LightNode && node.visible) {
                    lights += (LightNode) node;
                }
                return true;
            });
            return lights;
        }

        public MeshNode[] collect_mesh_nodes (bool visible_only = true) {
            MeshNode[] meshes = {};
            root.traverse ((node) => {
                if (node is MeshNode && (!visible_only || (node.visible && node.opacity > 0.0))) {
                    meshes += (MeshNode) node;
                }
                return true;
            });
            return meshes;
        }

        public Bounds3D get_world_bounds () {
            return root.get_world_bounds ();
        }

        public Bounds3D get_visible_world_bounds () {
            return root.get_visible_world_bounds ();
        }

        public bool frame_scene (float padding = 1.25f) {
            return camera.frame_bounds (get_visible_world_bounds (), padding);
        }

        public PickHit? pick (Ray3D ray) {
            PickHit? best = null;
            pick_node (root, ray, ref best);
            return best;
        }

        public PickHit? pick_ray_xyz (float origin_x, float origin_y, float origin_z, float direction_x, float direction_y, float direction_z) {
            return pick (new Ray3D.with_values (Vec3 (origin_x, origin_y, origin_z), Vec3 (direction_x, direction_y, direction_z)));
        }

        private void pick_node (Node node, Ray3D ray, ref PickHit? best) {
            if (!node.visible || node.opacity <= 0.0) {
                return;
            }

            if (node is MeshNode) {
                var hit = ((MeshNode) node).pick (ray);
                if (hit != null && (best == null || hit.distance < ((PickHit) best).distance)) {
                    best = hit;
                }
            }

            for (int i = 0; i < node.child_count; i++) {
                var child = node.get_child (i);
                if (child != null) {
                    pick_node (child, ray, ref best);
                }
            }
        }

        public string to_json () {
            var builder = new StringBuilder ();
            int next_id = 0;
            bool first = true;

            builder.append ("{\n");
            builder.append ("  \"version\": 1,\n");
            builder.append ("  \"background\": ");
            append_color (builder, background);
            builder.append (",\n");
            builder.append ("  \"ambient_light\": ");
            append_color (builder, ambient_light);
            builder.append (",\n");
            builder.append ("  \"nodes\": [\n");
            append_node_json (builder, root, -1, ref next_id, ref first);
            builder.append ("\n  ]\n");
            builder.append ("}\n");
            return builder.str;
        }

        public void save_json (string path) throws Error {
            FileUtils.set_contents (path, to_json ());
        }

        public static Scene load_json (string path) throws Error {
            string data;
            FileUtils.get_contents (path, out data);
            return from_json (data);
        }

        public static Scene from_json (string json) throws Error {
            var scene = new Scene ();
            scene.background = parse_color (extract_array (json, "background"), Color.rgb255 (17, 19, 24));
            scene.ambient_light = parse_color (extract_array (json, "ambient_light"), Color.rgba (0.08f, 0.09f, 0.11f, 1.0f));

            string[] objects = split_node_objects (json);
            Node?[] nodes = new Node?[objects.length];
            int[] parents = new int[objects.length];

            for (int i = 0; i < objects.length; i++) {
                string obj = objects[i];
                string type = extract_string (obj, "type", "GroupNode");
                string name = extract_string (obj, "name", "");
                parents[i] = extract_int (obj, "parent", -1);

                Node node;
                if (type == "CameraNode") {
                    var camera = new CameraNode (name);
                    camera.projection = extract_string (obj, "projection", "PERSPECTIVE") == "ORTHOGRAPHIC" ? CameraProjection.ORTHOGRAPHIC : CameraProjection.PERSPECTIVE;
                    camera.fov_y = extract_float (obj, "fov_y", camera.fov_y);
                    camera.near_plane = extract_float (obj, "near_plane", camera.near_plane);
                    camera.far_plane = extract_float (obj, "far_plane", camera.far_plane);
                    camera.orthographic_height = extract_float (obj, "orthographic_height", camera.orthographic_height);
                    node = camera;
                    scene.camera = camera;
                } else if (type == "LightNode") {
                    var kind = parse_light_kind (extract_string (obj, "kind", "POINT"));
                    var light = new LightNode (kind, name);
                    light.color = parse_color (extract_array (obj, "color"), light.color);
                    light.intensity = extract_float (obj, "intensity", light.intensity);
                    light.range = extract_float (obj, "range", light.range);
                    light.inner_cone = extract_float (obj, "inner_cone", light.inner_cone);
                    light.outer_cone = extract_float (obj, "outer_cone", light.outer_cone);
                    node = light;
                } else if (type == "MeshNode") {
                    float[] vertex_data = parse_float_array (extract_array (obj, "vertex_data"));
                    uint[] index_data = parse_uint_array (extract_array (obj, "index_data"));
                    Mesh mesh = index_data.length > 0 ? new Mesh.indexed (vertex_data, index_data) : new Mesh (vertex_data);
                    var mesh_node = new MeshNode (mesh, name);
                    mesh_node.material.albedo = parse_color (extract_array (obj, "albedo"), mesh_node.material.albedo);
                    mesh_node.material.specular = parse_color (extract_array (obj, "specular"), mesh_node.material.specular);
                    mesh_node.material.emission = parse_color (extract_array (obj, "emission"), mesh_node.material.emission);
                    mesh_node.material.shininess = extract_float (obj, "shininess", mesh_node.material.shininess);
                    mesh_node.material.metallic = extract_float (obj, "metallic", mesh_node.material.metallic);
                    mesh_node.material.roughness = extract_float (obj, "roughness", mesh_node.material.roughness);
                    string texture_path = extract_string (obj, "texture", "");
                    if (texture_path.length > 0) {
                        try {
                            mesh_node.material.set_texture_from_file (texture_path);
                        } catch (Error error) {
                            mesh_node.material.imported_texture_path = texture_path;
                        }
                    }
                    node = mesh_node;
                } else {
                    node = new GroupNode (name);
                }

                node.position = parse_vec3 (extract_array (obj, "position"), Vec3.zero ());
                node.rotation = parse_vec3 (extract_array (obj, "rotation"), Vec3.zero ());
                node.scale = parse_vec3 (extract_array (obj, "scale"), Vec3.one ());
                node.opacity = extract_float (obj, "opacity", 1.0f);
                node.visible = extract_bool (obj, "visible", true);
                nodes[i] = node;
            }

            for (int i = 0; i < nodes.length; i++) {
                if (nodes[i] == null) {
                    continue;
                }

                int parent = parents[i];
                if (parent >= 0 && parent < nodes.length && nodes[parent] != null) {
                    nodes[parent].add_child (nodes[i]);
                } else if (nodes[i] is GroupNode) {
                    scene.root = (GroupNode) nodes[i];
                }
            }

            if (scene.root == null) {
                scene.root = new GroupNode ("root");
            }
            if (scene.camera == null) {
                scene.camera = new CameraNode ("camera");
                scene.root.add_child (scene.camera);
            } else if (scene.camera.parent == null) {
                scene.root.add_child (scene.camera);
            }
            scene.timeline = new Timeline ();
            return scene;
        }

        private static void append_node_json (StringBuilder builder, Node node, int parent_id, ref int next_id, ref bool first) {
            int id = next_id++;
            if (!first) {
                builder.append (",\n");
            }
            first = false;

            builder.append ("    {");
            append_json_int (builder, "id", id, true);
            append_json_int (builder, "parent", parent_id);
            append_json_string (builder, "type", node_type_name (node));
            append_json_string (builder, "name", node.name);
            append_json_vec3 (builder, "position", node.position);
            append_json_vec3 (builder, "rotation", node.rotation);
            append_json_vec3 (builder, "scale", node.scale);
            append_json_float (builder, "opacity", (float) node.opacity);
            append_json_bool (builder, "visible", node.visible);

            if (node is CameraNode) {
                var camera = (CameraNode) node;
                append_json_string (builder, "projection", camera.projection == CameraProjection.ORTHOGRAPHIC ? "ORTHOGRAPHIC" : "PERSPECTIVE");
                append_json_float (builder, "fov_y", camera.fov_y);
                append_json_float (builder, "near_plane", camera.near_plane);
                append_json_float (builder, "far_plane", camera.far_plane);
                append_json_float (builder, "orthographic_height", camera.orthographic_height);
            } else if (node is LightNode) {
                var light = (LightNode) node;
                append_json_string (builder, "kind", light.kind.to_string ());
                append_json_color (builder, "color", light.color);
                append_json_float (builder, "intensity", light.intensity);
                append_json_float (builder, "range", light.range);
                append_json_float (builder, "inner_cone", light.inner_cone);
                append_json_float (builder, "outer_cone", light.outer_cone);
            } else if (node is MeshNode) {
                var mesh_node = (MeshNode) node;
                append_json_float_array (builder, "vertex_data", mesh_node.mesh.vertex_data);
                append_json_uint_array (builder, "index_data", mesh_node.mesh.index_data);
                append_json_color (builder, "albedo", mesh_node.material.albedo);
                append_json_color (builder, "specular", mesh_node.material.specular);
                append_json_color (builder, "emission", mesh_node.material.emission);
                append_json_float (builder, "shininess", mesh_node.material.shininess);
                append_json_float (builder, "metallic", mesh_node.material.metallic);
                append_json_float (builder, "roughness", mesh_node.material.roughness);
                append_json_string (builder, "texture", mesh_node.material.imported_texture_path);
            }

            builder.append (" }");

            for (int i = 0; i < node.child_count; i++) {
                var child = node.get_child (i);
                if (child != null) {
                    append_node_json (builder, child, id, ref next_id, ref first);
                }
            }
        }

        private static string node_type_name (Node node) {
            if (node is CameraNode) return "CameraNode";
            if (node is LightNode) return "LightNode";
            if (node is MeshNode) return "MeshNode";
            return "GroupNode";
        }

        private static void append_color (StringBuilder builder, Color color) {
            builder.append_printf ("[%.9g, %.9g, %.9g, %.9g]", color.r, color.g, color.b, color.a);
        }

        private static void append_json_key (StringBuilder builder, string key, bool first = false) {
            if (!first) {
                builder.append (",");
            }
            builder.append_printf (" \"%s\": ", key);
        }

        private static void append_json_int (StringBuilder builder, string key, int value, bool first = false) {
            append_json_key (builder, key, first);
            builder.append_printf ("%d", value);
        }

        private static void append_json_float (StringBuilder builder, string key, float value, bool first = false) {
            append_json_key (builder, key, first);
            builder.append_printf ("%.9g", value);
        }

        private static void append_json_bool (StringBuilder builder, string key, bool value, bool first = false) {
            append_json_key (builder, key, first);
            builder.append (value ? "true" : "false");
        }

        private static void append_json_string (StringBuilder builder, string key, string value, bool first = false) {
            append_json_key (builder, key, first);
            builder.append_printf ("\"%s\"", json_escape (value));
        }

        private static void append_json_vec3 (StringBuilder builder, string key, Vec3 value, bool first = false) {
            append_json_key (builder, key, first);
            builder.append_printf ("[%.9g, %.9g, %.9g]", value.x, value.y, value.z);
        }

        private static void append_json_color (StringBuilder builder, string key, Color value, bool first = false) {
            append_json_key (builder, key, first);
            append_color (builder, value);
        }

        private static void append_json_float_array (StringBuilder builder, string key, float[] values, bool first = false) {
            append_json_key (builder, key, first);
            builder.append ("[");
            for (int i = 0; i < values.length; i++) {
                if (i > 0) builder.append (",");
                builder.append_printf ("%.9g", values[i]);
            }
            builder.append ("]");
        }

        private static void append_json_uint_array (StringBuilder builder, string key, uint[] values, bool first = false) {
            append_json_key (builder, key, first);
            builder.append ("[");
            for (int i = 0; i < values.length; i++) {
                if (i > 0) builder.append (",");
                builder.append_printf ("%u", values[i]);
            }
            builder.append ("]");
        }

        private static string json_escape (string value) {
            return value.replace ("\\", "\\\\").replace ("\"", "\\\"");
        }

        private static string extract_string (string obj, string key, string fallback = "") {
            string marker = "\"%s\"".printf (key);
            int start = obj.index_of (marker);
            if (start < 0) return fallback;
            start = obj.index_of ("\"", start + marker.length);
            if (start < 0) return fallback;
            start++;
            int end = start;
            while (end < obj.length) {
                if (obj[end] == '"' && (end == start || obj[end - 1] != '\\')) break;
                end++;
            }
            if (end <= start || end > obj.length) return fallback;
            return obj.substring (start, end - start).replace ("\\\"", "\"").replace ("\\\\", "\\");
        }

        private static string extract_array (string obj, string key) {
            string marker = "\"%s\"".printf (key);
            int start = obj.index_of (marker);
            if (start < 0) return "[]";
            start = obj.index_of ("[", start + marker.length);
            if (start < 0) return "[]";
            int depth = 0;
            for (int i = start; i < obj.length; i++) {
                if (obj[i] == '[') depth++;
                else if (obj[i] == ']') {
                    depth--;
                    if (depth == 0) return obj.substring (start, i - start + 1);
                }
            }
            return "[]";
        }

        private static float extract_float (string obj, string key, float fallback = 0.0f) {
            string raw = extract_raw_value (obj, key);
            if (raw.length == 0) return fallback;
            return (float) double.parse (raw);
        }

        private static int extract_int (string obj, string key, int fallback = 0) {
            string raw = extract_raw_value (obj, key);
            if (raw.length == 0) return fallback;
            return int.parse (raw);
        }

        private static bool extract_bool (string obj, string key, bool fallback = false) {
            string raw = extract_raw_value (obj, key);
            if (raw.length == 0) return fallback;
            return raw == "true";
        }

        private static string extract_raw_value (string obj, string key) {
            string marker = "\"%s\"".printf (key);
            int start = obj.index_of (marker);
            if (start < 0) return "";
            start = obj.index_of (":", start + marker.length);
            if (start < 0) return "";
            start++;
            while (start < obj.length && (obj[start] == ' ' || obj[start] == '\n' || obj[start] == '\r' || obj[start] == '\t')) start++;
            int end = start;
            while (end < obj.length && obj[end] != ',' && obj[end] != '}') end++;
            return obj.substring (start, end - start).strip ();
        }

        private static float[] parse_float_array (string array_text) {
            float[] values = {};
            string inner = strip_array (array_text);
            if (inner.length == 0) return values;
            foreach (var part in inner.split (",")) {
                string trimmed = part.strip ();
                if (trimmed.length > 0) values += (float) double.parse (trimmed);
            }
            return values;
        }

        private static uint[] parse_uint_array (string array_text) {
            uint[] values = {};
            string inner = strip_array (array_text);
            if (inner.length == 0) return values;
            foreach (var part in inner.split (",")) {
                string trimmed = part.strip ();
                if (trimmed.length > 0) values += (uint) uint64.parse (trimmed);
            }
            return values;
        }

        private static Vec3 parse_vec3 (string array_text, Vec3 fallback) {
            float[] values = parse_float_array (array_text);
            if (values.length < 3) return fallback;
            return Vec3 (values[0], values[1], values[2]);
        }

        private static Color parse_color (string array_text, Color fallback) {
            float[] values = parse_float_array (array_text);
            if (values.length < 4) return fallback;
            return Color.rgba (values[0], values[1], values[2], values[3]);
        }

        private static string strip_array (string array_text) {
            string text = array_text.strip ();
            if (text.has_prefix ("[")) text = text.substring (1);
            if (text.has_suffix ("]")) text = text.substring (0, text.length - 1);
            return text.strip ();
        }

        private static string[] split_node_objects (string json) {
            string[] objects = {};
            int nodes_start = json.index_of ("\"nodes\"");
            if (nodes_start < 0) return objects;
            int array_start = json.index_of ("[", nodes_start);
            if (array_start < 0) return objects;
            int depth = 0;
            int object_start = -1;
            for (int i = array_start; i < json.length; i++) {
                if (json[i] == '{') {
                    if (depth == 0) object_start = i;
                    depth++;
                } else if (json[i] == '}') {
                    depth--;
                    if (depth == 0 && object_start >= 0) {
                        objects += json.substring (object_start, i - object_start + 1);
                        object_start = -1;
                    }
                } else if (json[i] == ']' && depth == 0) {
                    break;
                }
            }
            return objects;
        }

        private static LightKind parse_light_kind (string value) {
            if (value.has_suffix ("DIRECTIONAL") || value == "DIRECTIONAL") return LightKind.DIRECTIONAL;
            if (value.has_suffix ("SPOT") || value == "SPOT") return LightKind.SPOT;
            return LightKind.POINT;
        }
    }

    private class RenderMeshItem : Object {
        public MeshNode node;
        public Mat4 model;
        public Material3D material;
        public double opacity;
        public float distance;

        public RenderMeshItem (MeshNode node, Mat4 model, Material3D material, double opacity, Vec3 camera_position) {
            this.node = node;
            this.model = model;
            this.material = material;
            this.opacity = opacity;
            this.distance = model.transform_point (Vec3.zero ()).subtract (camera_position).length ();
        }
    }

    public class RenderContext : Object {
        public MeshRenderer renderer;
        public Scene scene;
        public CameraNode camera;
        public LightNode[] lights;
        public int width;
        public int height;
        public double delta_seconds;
        private RenderMeshItem[] _transparent_items = {};

        internal RenderContext (MeshRenderer renderer, Scene scene, CameraNode camera, LightNode[] lights, int width, int height, double delta_seconds) {
            this.renderer = renderer;
            this.scene = scene;
            this.camera = camera;
            this.lights = lights;
            this.width = width;
            this.height = height;
            this.delta_seconds = delta_seconds;
        }

        internal void add_transparent_mesh (MeshNode node, Mat4 model, Material3D material, double opacity) {
            _transparent_items += new RenderMeshItem (node, model, material, opacity, camera.world_position ());
        }

        internal void flush_transparent () {
            if (_transparent_items.length == 0) {
                return;
            }

            for (int i = 0; i < _transparent_items.length - 1; i++) {
                int best = i;
                for (int j = i + 1; j < _transparent_items.length; j++) {
                    if (_transparent_items[j].distance > _transparent_items[best].distance) {
                        best = j;
                    }
                }

                if (best != i) {
                    var tmp = _transparent_items[i];
                    _transparent_items[i] = _transparent_items[best];
                    _transparent_items[best] = tmp;
                }
            }

            renderer.begin_transparent_pass ();
            foreach (var item in _transparent_items) {
                renderer.draw_mesh (item.node, item.model, item.material, item.opacity);
            }
            renderer.end_transparent_pass ();
            _transparent_items = {};
        }
    }

    public class MeshRenderer : Object {
        private const int MAX_LIGHTS = 8;

        private uint _program = 0;
        private Mat4 _view;
        private Mat4 _projection;
        private Vec3 _camera_position;
        private Color _ambient;
        private LightNode[] _lights = {};

        private int _model_location = -1;
        private int _normal_matrix_location = -1;
        private int _view_location = -1;
        private int _projection_location = -1;
        private int _camera_position_location = -1;
        private int _ambient_location = -1;
        private int _albedo_location = -1;
        private int _specular_location = -1;
        private int _emission_location = -1;
        private int _shininess_location = -1;
        private int _opacity_location = -1;
        private int _has_texture_location = -1;
        private int _texture_location = -1;
        private int _texture_scale_location = -1;
        private int _texture_offset_location = -1;
        private int _metallic_location = -1;
        private int _roughness_location = -1;
        private int _light_count_location = -1;

        public bool wireframe { get; set; default = false; }

        public MeshRenderer () throws Error {
            string shader_preamble = GL.is_desktop () ? GL_SHADER_PREAMBLE : GLES_SHADER_PREAMBLE;
            _program = create_program (shader_preamble + VERTEX_SHADER_SOURCE, shader_preamble + FRAGMENT_SHADER_SOURCE);
            _model_location = GL.get_uniform_location (_program, "u_model");
            _normal_matrix_location = GL.get_uniform_location (_program, "u_normal_matrix");
            _view_location = GL.get_uniform_location (_program, "u_view");
            _projection_location = GL.get_uniform_location (_program, "u_projection");
            _camera_position_location = GL.get_uniform_location (_program, "u_camera_position");
            _ambient_location = GL.get_uniform_location (_program, "u_ambient");
            _albedo_location = GL.get_uniform_location (_program, "u_albedo");
            _specular_location = GL.get_uniform_location (_program, "u_specular");
            _emission_location = GL.get_uniform_location (_program, "u_emission");
            _shininess_location = GL.get_uniform_location (_program, "u_shininess");
            _opacity_location = GL.get_uniform_location (_program, "u_opacity");
            _has_texture_location = GL.get_uniform_location (_program, "u_has_texture");
            _texture_location = GL.get_uniform_location (_program, "u_texture");
            _texture_scale_location = GL.get_uniform_location (_program, "u_texture_scale");
            _texture_offset_location = GL.get_uniform_location (_program, "u_texture_offset");
            _metallic_location = GL.get_uniform_location (_program, "u_metallic");
            _roughness_location = GL.get_uniform_location (_program, "u_roughness");
            _light_count_location = GL.get_uniform_location (_program, "u_light_count");
        }

        public void begin (int width, int height, Scene scene, CameraNode camera, LightNode[] lights) {
            int safe_width = int.max (1, width);
            int safe_height = int.max (1, height);
            float aspect = (float) safe_width / (float) safe_height;

            _view = camera.view_matrix ();
            _projection = camera.projection_matrix (aspect);
            _camera_position = camera.world_position ();
            _ambient = scene.ambient_light;
            _lights = lights;

            GL.viewport (0, 0, safe_width, safe_height);
            GL.clear_color (scene.background.r, scene.background.g, scene.background.b, scene.background.a);
            GL.clear (GL.COLOR_BUFFER_BIT | GL.DEPTH_BUFFER_BIT);
            GL.enable (GL.DEPTH_TEST);
            GL.enable (GL.BLEND);
            GL.blend_func (GL.SRC_ALPHA, GL.ONE_MINUS_SRC_ALPHA);
        }

        public void begin_transparent_pass () {
            GL.depth_mask (0);
        }

        public void end_transparent_pass () {
            GL.depth_mask (1);
        }

        public void draw_mesh (MeshNode node, Mat4 model, Material3D material, double opacity) {
            if (node.vao_id == 0 || node.vertex_count <= 0) {
                return;
            }

            Color albedo = material.albedo;
            float resolved_opacity = (float) clamp (opacity, 0.0, 1.0);
            uint texture_id = 0;

            if (wireframe) {
                draw_wireframe_mesh (node, model, albedo.with_alpha (resolved_opacity));
                return;
            }

            if (material.texture != null) {
                texture_id = material.texture.ensure_uploaded ();
            }

            GL.use_program (_program);
            GL.uniform_matrix4fv (_model_location, 1, 0, model.to_array ());
            GL.uniform_matrix3fv (_normal_matrix_location, 1, 0, model.normal_matrix3 ());
            GL.uniform_matrix4fv (_view_location, 1, 0, _view.to_array ());
            GL.uniform_matrix4fv (_projection_location, 1, 0, _projection.to_array ());
            GL.uniform3f (_camera_position_location, _camera_position.x, _camera_position.y, _camera_position.z);
            GL.uniform3f (_ambient_location, _ambient.r, _ambient.g, _ambient.b);
            GL.uniform4f (_albedo_location, albedo.r, albedo.g, albedo.b, albedo.a);
            GL.uniform3f (_specular_location, material.specular.r, material.specular.g, material.specular.b);
            GL.uniform3f (_emission_location, material.emission.r, material.emission.g, material.emission.b);
            GL.uniform1f (_shininess_location, material.shininess);
            GL.uniform1f (_opacity_location, resolved_opacity);
            GL.uniform1i (_has_texture_location, texture_id != 0 ? 1 : 0);
            GL.uniform1i (_texture_location, 0);
            GL.uniform2f (_texture_scale_location, material.texture_scale.x, material.texture_scale.y);
            GL.uniform2f (_texture_offset_location, material.texture_offset.x, material.texture_offset.y);
            GL.uniform1f (_metallic_location, (float) clamp (material.metallic, 0.0, 1.0));
            GL.uniform1f (_roughness_location, (float) clamp (material.roughness, 0.0, 1.0));

            GL.active_texture (GL.TEXTURE0);
            GL.bind_texture (GL.TEXTURE_2D, texture_id);
            upload_lights ();

            GL.bind_vertex_array (node.vao_id);
            if (node.uses_indices) {
                GL.draw_elements (GL.TRIANGLES, node.index_count, GL.UNSIGNED_INT, null);
            } else {
                GL.draw_arrays (GL.TRIANGLES, 0, node.vertex_count);
            }
            GL.bind_texture (GL.TEXTURE_2D, 0);
        }

        private void draw_wireframe_mesh (MeshNode node, Mat4 model, Color color) {
            float[] mesh_data = node.mesh.vertex_data;
            var line_data = new FloatBuilder ();

            if (node.uses_indices) {
                for (int i = 0; i + 2 < node.index_count; i += 3) {
                    uint a = node.mesh.index_data[i];
                    uint b = node.mesh.index_data[i + 1];
                    uint c = node.mesh.index_data[i + 2];

                    append_wire_edge (mesh_data, a, b, line_data);
                    append_wire_edge (mesh_data, b, c, line_data);
                    append_wire_edge (mesh_data, c, a, line_data);
                }
            } else {
                for (uint i = 0; i + 2 < node.vertex_count; i += 3) {
                    append_wire_edge (mesh_data, i, i + 1, line_data);
                    append_wire_edge (mesh_data, i + 1, i + 2, line_data);
                    append_wire_edge (mesh_data, i + 2, i, line_data);
                }
            }

            float[] vertices = line_data.to_array ();
            if (vertices.length > 0) {
                draw_debug_vertices_with_model (vertices, GL.LINES, color, 1.0f, model);
            }
        }

        private void append_wire_edge (float[] mesh_data, uint first, uint second, FloatBuilder line_data) {
            append_wire_vertex (mesh_data, first, line_data);
            append_wire_vertex (mesh_data, second, line_data);
        }

        private void append_wire_vertex (float[] mesh_data, uint vertex_index, FloatBuilder line_data) {
            int source = (int) vertex_index * 8;
            if (source + 7 >= mesh_data.length) {
                return;
            }

            for (int i = 0; i < 8; i++) {
                line_data.add (mesh_data[source + i]);
            }
        }

        public void draw_bounds (Bounds3D bounds, Color color, float line_width = 2.0f) {
            if (!bounds.valid) {
                return;
            }

            Vec3[] c = new Vec3[8];
            for (int i = 0; i < 8; i++) {
                c[i] = bounds.corner (i);
            }

            int[] edges = {
                0, 1, 1, 3, 3, 2, 2, 0,
                4, 5, 5, 7, 7, 6, 6, 4,
                0, 4, 1, 5, 2, 6, 3, 7
            };
            float[] data = new float[edges.length * 8];
            int cursor = 0;
            for (int i = 0; i < edges.length; i++) {
                Vec3 p = c[edges[i]];
                data[cursor++] = p.x;
                data[cursor++] = p.y;
                data[cursor++] = p.z;
                data[cursor++] = 0.0f;
                data[cursor++] = 1.0f;
                data[cursor++] = 0.0f;
                data[cursor++] = 0.0f;
                data[cursor++] = 0.0f;
            }

            draw_debug_vertices (data, GL.LINES, color, line_width);
        }

        private void draw_debug_vertices (float[] data, uint mode, Color color, float width = 1.0f) {
            draw_debug_vertices_with_model (data, mode, color, width, Mat4.identity ());
        }

        private void draw_debug_vertices_with_model (float[] data, uint mode, Color color, float width, Mat4 model) {
            if (data.length < 8) {
                return;
            }

            uint[] vaos = new uint[1];
            uint[] vbos = new uint[1];
            GL.gen_vertex_arrays (1, vaos);
            GL.gen_buffers (1, vbos);

            GL.bind_vertex_array (vaos[0]);
            GL.bind_buffer (GL.ARRAY_BUFFER, vbos[0]);
            GL.buffer_data_float (GL.ARRAY_BUFFER, (size_t) (data.length * (int) sizeof (float)), data, GL.STATIC_DRAW);

            int stride = 8 * (int) sizeof (float);
            GL.enable_vertex_attrib_array (0);
            GL.vertex_attrib_pointer (0, 3, GL.FLOAT, 0, stride, null);
            GL.enable_vertex_attrib_array (1);
            GL.vertex_attrib_pointer (1, 3, GL.FLOAT, 0, stride, (void*) (3 * (int) sizeof (float)));
            GL.enable_vertex_attrib_array (2);
            GL.vertex_attrib_pointer (2, 2, GL.FLOAT, 0, stride, (void*) (6 * (int) sizeof (float)));

            GL.use_program (_program);
            GL.uniform_matrix4fv (_model_location, 1, 0, model.to_array ());
            GL.uniform_matrix3fv (_normal_matrix_location, 1, 0, model.normal_matrix3 ());
            GL.uniform_matrix4fv (_view_location, 1, 0, _view.to_array ());
            GL.uniform_matrix4fv (_projection_location, 1, 0, _projection.to_array ());
            GL.uniform3f (_camera_position_location, _camera_position.x, _camera_position.y, _camera_position.z);
            GL.uniform3f (_ambient_location, 0.0f, 0.0f, 0.0f);
            GL.uniform4f (_albedo_location, 0.0f, 0.0f, 0.0f, color.a);
            GL.uniform3f (_specular_location, 0.0f, 0.0f, 0.0f);
            GL.uniform3f (_emission_location, color.r, color.g, color.b);
            GL.uniform1f (_shininess_location, 1.0f);
            GL.uniform1f (_opacity_location, color.a);
            GL.uniform1i (_has_texture_location, 0);
            GL.uniform1i (_texture_location, 0);
            GL.uniform2f (_texture_scale_location, 1.0f, 1.0f);
            GL.uniform2f (_texture_offset_location, 0.0f, 0.0f);
            GL.uniform1f (_metallic_location, 0.0f);
            GL.uniform1f (_roughness_location, 1.0f);
            GL.uniform1i (_light_count_location, 0);

            GL.line_width (width);
            GL.draw_arrays (mode, 0, data.length / 8);
            GL.line_width (1.0f);

            GL.bind_vertex_array (0);
            GL.delete_buffers (1, vbos);
            GL.delete_vertex_arrays (1, vaos);
        }

        public void dispose_gl () {
            if (_program != 0) {
                GL.delete_program (_program);
                _program = 0;
            }
        }

        private void upload_lights () {
            int count = int.min (_lights.length, MAX_LIGHTS);
            GL.uniform1i (_light_count_location, count);

            for (int i = 0; i < count; i++) {
                var light = _lights[i];
                string prefix = "u_lights[%d].".printf (i);
                Vec3 position = light.world_position ();
                Vec3 direction = light.direction ();

                GL.uniform1i (GL.get_uniform_location (_program, prefix + "kind"), (int) light.kind);
                GL.uniform3f (GL.get_uniform_location (_program, prefix + "position"), position.x, position.y, position.z);
                GL.uniform3f (GL.get_uniform_location (_program, prefix + "direction"), direction.x, direction.y, direction.z);
                GL.uniform3f (GL.get_uniform_location (_program, prefix + "color"), light.color.r, light.color.g, light.color.b);
                GL.uniform1f (GL.get_uniform_location (_program, prefix + "intensity"), light.intensity);
                GL.uniform1f (GL.get_uniform_location (_program, prefix + "range"), light.range);
                GL.uniform1f (GL.get_uniform_location (_program, prefix + "inner_cone"), (float) Math.cos (light.inner_cone));
                GL.uniform1f (GL.get_uniform_location (_program, prefix + "outer_cone"), (float) Math.cos (light.outer_cone));
            }
        }

        private uint create_program (string vertex_source, string fragment_source) throws Error {
            uint vertex = compile_shader (GL.VERTEX_SHADER, vertex_source);
            uint fragment = compile_shader (GL.FRAGMENT_SHADER, fragment_source);
            uint program = GL.create_program ();

            GL.attach_shader (program, vertex);
            GL.attach_shader (program, fragment);
            GL.bind_attrib_location (program, 0, "a_position");
            GL.bind_attrib_location (program, 1, "a_normal");
            GL.bind_attrib_location (program, 2, "a_uv");
            GL.link_program (program);

            int linked = 0;
            GL.get_program_iv (program, GL.LINK_STATUS, out linked);
            GL.delete_shader (vertex);
            GL.delete_shader (fragment);

            if (linked == 0) {
                GL.delete_program (program);
                throw new IOError.FAILED ("OpenGL program link failed");
            }

            return program;
        }

        private uint compile_shader (uint type, string source) throws Error {
            uint shader = GL.create_shader (type);
            string[] sources = { source };
            GL.shader_source (shader, 1, sources, null);
            GL.compile_shader (shader);

            int compiled = 0;
            GL.get_shader_iv (shader, GL.COMPILE_STATUS, out compiled);
            if (compiled == 0) {
                GL.delete_shader (shader);
                throw new IOError.FAILED ("OpenGL shader compilation failed");
            }

            return shader;
        }

        private const string GLES_SHADER_PREAMBLE = """#version 300 es
            precision highp float;
            precision highp int;
        """;

        private const string GL_SHADER_PREAMBLE = """#version 130
        """;

        private const string VERTEX_SHADER_SOURCE = """
            in vec3 a_position;
            in vec3 a_normal;
            in vec2 a_uv;

            uniform mat4 u_model;
            uniform mat3 u_normal_matrix;
            uniform mat4 u_view;
            uniform mat4 u_projection;

            out vec3 v_world_position;
            out vec3 v_normal;
            out vec2 v_uv;

            void main () {
                vec4 world = u_model * vec4 (a_position, 1.0);
                v_world_position = world.xyz;
                v_normal = normalize (u_normal_matrix * a_normal);
                v_uv = a_uv;
                gl_Position = u_projection * u_view * world;
            }
        """;

        private const string FRAGMENT_SHADER_SOURCE = """
            struct Light {
                int kind;
                vec3 position;
                vec3 direction;
                vec3 color;
                float intensity;
                float range;
                float inner_cone;
                float outer_cone;
            };

            in vec3 v_world_position;
            in vec3 v_normal;
            in vec2 v_uv;

            uniform vec3 u_camera_position;
            uniform vec3 u_ambient;
            uniform vec4 u_albedo;
            uniform vec3 u_specular;
            uniform vec3 u_emission;
            uniform float u_shininess;
            uniform float u_metallic;
            uniform float u_roughness;
            uniform float u_opacity;
            uniform int u_has_texture;
            uniform sampler2D u_texture;
            uniform vec2 u_texture_scale;
            uniform vec2 u_texture_offset;
            uniform int u_light_count;
            uniform Light u_lights[8];

            out vec4 frag_color;

            void main () {
                vec3 normal = normalize (v_normal);
                vec3 view_dir = normalize (u_camera_position - v_world_position);
                vec4 surface = u_albedo;
                if (u_has_texture == 1) {
                    surface *= texture (u_texture, v_uv * u_texture_scale + u_texture_offset);
                }

                vec3 lit = u_ambient * surface.rgb + u_emission;

                for (int i = 0; i < u_light_count; i++) {
                    Light light = u_lights[i];
                    vec3 light_dir;
                    float attenuation = 1.0;
                    float spot = 1.0;

                    if (light.kind == 0) {
                        light_dir = normalize (-light.direction);
                    } else {
                        vec3 to_light = light.position - v_world_position;
                        float distance_to_light = length (to_light);
                        light_dir = normalize (to_light);
                        float range = max (light.range, 0.001);
                        attenuation = 1.0 / (1.0 + (distance_to_light * distance_to_light) / (range * range));

                        if (light.kind == 2) {
                            float theta = dot (light_dir, normalize (-light.direction));
                            float epsilon = max (light.inner_cone - light.outer_cone, 0.001);
                            spot = clamp ((theta - light.outer_cone) / epsilon, 0.0, 1.0);
                        }
                    }

                    float diffuse_strength = max (dot (normal, light_dir), 0.0);
                    vec3 reflect_dir = reflect (-light_dir, normal);
                    float roughness_shininess = mix (max (u_shininess, 1.0), 8.0, clamp (u_roughness, 0.0, 1.0));
                    float specular_strength = pow (max (dot (view_dir, reflect_dir), 0.0), roughness_shininess);
                    vec3 diffuse = diffuse_strength * surface.rgb;
                    vec3 specular_color = mix (u_specular, surface.rgb, clamp (u_metallic, 0.0, 1.0));
                    vec3 specular = specular_strength * specular_color;
                    lit += (diffuse + specular) * light.color * light.intensity * attenuation * spot;
                }

                frag_color = vec4 (lit, surface.a * u_opacity);
            }
        """;
    }

    public class AssimpLoader : Object {
        public static bool is_available () {
            return NativeAssimpModel.is_available ();
        }

        public static GroupNode load (string path) throws Error {
            return load_animated (path);
        }

        public static AnimatedModelNode load_animated (string path) throws Error {
            if (!NativeAssimpModel.is_available ()) {
                throw new IOError.NOT_SUPPORTED ("Assimp support was not enabled at build time. Install assimp development files and reconfigure Meson.");
            }

            var native = NativeAssimpModel.load (path);
            if (native == null) {
                throw new IOError.FAILED ("Assimp could not load '%s'".printf (path));
            }

            unowned string? error = native.get_error ();
            if (error != null && error.length > 0) {
                throw new IOError.FAILED (error);
            }

            return build_model (native, path, Path.get_basename (path));
        }

        private static AnimatedModelNode build_model (NativeAssimpModel native, string path, string model_name) {
            var group = new AnimatedModelNode (model_name);
            var resolver = new AssetResolver.for_model_path (path);
            int mesh_count = native.get_mesh_count ();
            int node_count = native.get_node_count ();

            if (node_count > 0) {
                GroupNode?[] nodes = new GroupNode?[node_count];

                for (int i = 0; i < node_count; i++) {
                    string node_name = safe_name (native.get_node_name (i), "node-%d".printf (i));
                    var node = new GroupNode (node_name);
                    node.position = Vec3 (
                        native.get_node_position (i, 0),
                        native.get_node_position (i, 1),
                        native.get_node_position (i, 2)
                    );
                    node.rotation = Vec3 (
                        native.get_node_rotation (i, 0),
                        native.get_node_rotation (i, 1),
                        native.get_node_rotation (i, 2)
                    );
                    node.scale = Vec3 (
                        native.get_node_scale (i, 0),
                        native.get_node_scale (i, 1),
                        native.get_node_scale (i, 2)
                    );
                    nodes[i] = node;
                }

                for (int i = 0; i < node_count; i++) {
                    var node = nodes[i];
                    if (node == null) {
                        continue;
                    }

                    int parent_index = native.get_node_parent_index (i);
                    if (parent_index >= 0 && parent_index < node_count && nodes[parent_index] != null) {
                        nodes[parent_index].add_child (node);
                    } else {
                        group.add_child (node);
                    }
                }

                for (int node_index = 0; node_index < node_count; node_index++) {
                    var node = nodes[node_index];
                    if (node == null) {
                        continue;
                    }

                    int node_mesh_count = native.get_node_mesh_count (node_index);
                    for (int mesh_slot = 0; mesh_slot < node_mesh_count; mesh_slot++) {
                        int mesh_index = native.get_node_mesh_index (node_index, mesh_slot);
                        var mesh_node = create_mesh_node (native, mesh_index, resolver);
                        if (mesh_node != null) {
                            node.add_child (mesh_node);
                        }
                    }
                }
            } else {
                for (int i = 0; i < mesh_count; i++) {
                    var mesh_node = create_mesh_node (native, i, resolver);
                    if (mesh_node != null) {
                        group.add_child (mesh_node);
                    }
                }
            }

            add_animations (native, group);
            return group;
        }

        private static MeshNode? create_mesh_node (NativeAssimpModel native, int mesh_index, AssetResolver resolver) {
            if (mesh_index < 0 || mesh_index >= native.get_mesh_count ()) {
                return null;
            }

            int float_count = native.get_mesh_float_count (mesh_index);
            if (float_count <= 0) {
                return null;
            }

            float[] data = new float[float_count];
            for (int j = 0; j < float_count; j++) {
                data[j] = native.get_mesh_float (mesh_index, j);
            }

            string mesh_name = safe_name (native.get_mesh_name (mesh_index), "mesh-%d".printf (mesh_index));
            var node = new MeshNode (new Mesh (data), mesh_name);
            apply_imported_material (native, mesh_index, node.material, resolver);
            return node;
        }

        private static void apply_imported_material (NativeAssimpModel native, int mesh_index, Material3D material, AssetResolver resolver) {
            material.albedo = Color.rgba (
                native.get_mesh_material_albedo (mesh_index, 0),
                native.get_mesh_material_albedo (mesh_index, 1),
                native.get_mesh_material_albedo (mesh_index, 2),
                native.get_mesh_material_albedo (mesh_index, 3)
            );
            material.specular = Color.rgba (
                native.get_mesh_material_specular (mesh_index, 0),
                native.get_mesh_material_specular (mesh_index, 1),
                native.get_mesh_material_specular (mesh_index, 2),
                native.get_mesh_material_specular (mesh_index, 3)
            );
            material.emission = Color.rgba (
                native.get_mesh_material_emission (mesh_index, 0),
                native.get_mesh_material_emission (mesh_index, 1),
                native.get_mesh_material_emission (mesh_index, 2),
                native.get_mesh_material_emission (mesh_index, 3)
            );
            material.shininess = float.max (1.0f, native.get_mesh_material_shininess (mesh_index));
            material.metallic = (float) clamp (native.get_mesh_material_metallic (mesh_index), 0.0, 1.0);
            material.roughness = (float) clamp (native.get_mesh_material_roughness (mesh_index), 0.0, 1.0);

            unowned string? texture_path = native.get_mesh_material_texture_path (mesh_index);
            if (texture_path != null && texture_path.length > 0 && !texture_path.has_prefix ("*")) {
                string? resolved = resolver.resolve_texture (texture_path);
                if (resolved == null) {
                    resolved = resolver.resolve (texture_path);
                }
                if (resolved != null) {
                    try {
                        material.set_texture_from_file (resolved);
                    } catch (Error error) {
                    }
                } else {
                    material.imported_texture_path = texture_path;
                }
            }
        }

        private static void add_animations (NativeAssimpModel native, AnimatedModelNode model) {
            int animation_count = native.get_animation_count ();
            for (int animation_index = 0; animation_index < animation_count; animation_index++) {
                string animation_name = safe_name (native.get_animation_name (animation_index), "animation-%d".printf (animation_index));
                var animation = new ModelAnimation (
                    animation_name,
                    native.get_animation_duration (animation_index),
                    native.get_animation_ticks_per_second (animation_index)
                );

                int channel_count = native.get_animation_channel_count (animation_index);
                for (int channel_index = 0; channel_index < channel_count; channel_index++) {
                    string node_name = safe_name (
                        native.get_animation_channel_node_name (animation_index, channel_index),
                        ""
                    );
                    if (node_name.length == 0) {
                        continue;
                    }

                    var track = new ImportedAnimationTrack (node_name);
                    copy_position_keys (native, animation_index, channel_index, track);
                    copy_rotation_keys (native, animation_index, channel_index, track);
                    copy_scaling_keys (native, animation_index, channel_index, track);
                    animation.add_track (track);
                }

                model.add_animation (animation);
            }
        }

        private static void copy_position_keys (NativeAssimpModel native, int animation_index, int channel_index, ImportedAnimationTrack track) {
            int count = native.get_position_key_count (animation_index, channel_index);
            for (int key_index = 0; key_index < count; key_index++) {
                track.add_position_key (
                    native.get_position_key_time (animation_index, channel_index, key_index),
                    Vec3 (
                        native.get_position_key_value (animation_index, channel_index, key_index, 0),
                        native.get_position_key_value (animation_index, channel_index, key_index, 1),
                        native.get_position_key_value (animation_index, channel_index, key_index, 2)
                    )
                );
            }
        }

        private static void copy_rotation_keys (NativeAssimpModel native, int animation_index, int channel_index, ImportedAnimationTrack track) {
            int count = native.get_rotation_key_count (animation_index, channel_index);
            for (int key_index = 0; key_index < count; key_index++) {
                track.add_rotation_key (
                    native.get_rotation_key_time (animation_index, channel_index, key_index),
                    Vec3 (
                        native.get_rotation_key_value (animation_index, channel_index, key_index, 0),
                        native.get_rotation_key_value (animation_index, channel_index, key_index, 1),
                        native.get_rotation_key_value (animation_index, channel_index, key_index, 2)
                    )
                );
            }
        }

        private static void copy_scaling_keys (NativeAssimpModel native, int animation_index, int channel_index, ImportedAnimationTrack track) {
            int count = native.get_scaling_key_count (animation_index, channel_index);
            for (int key_index = 0; key_index < count; key_index++) {
                track.add_scale_key (
                    native.get_scaling_key_time (animation_index, channel_index, key_index),
                    Vec3 (
                        native.get_scaling_key_value (animation_index, channel_index, key_index, 0),
                        native.get_scaling_key_value (animation_index, channel_index, key_index, 1),
                        native.get_scaling_key_value (animation_index, channel_index, key_index, 2)
                    )
                );
            }
        }

        private static string safe_name (string? value, string fallback) {
            if (value == null || value.length == 0) {
                return fallback;
            }

            return value;
        }
    }

    public class GLSceneView : Gtk.GLArea {
        private MeshRenderer? _renderer;
        private int64 _last_frame_time = 0;
        private double _last_delta = 0.0;
        private CameraControlMode _camera_control_mode = CameraControlMode.NONE;
        private Vec3 _orbit_target = Vec3.zero ();
        private float _orbit_distance = 6.0f;
        private float _orbit_yaw = 0.0f;
        private float _orbit_pitch = -0.25f;
        private double _last_drag_x = 0.0;
        private double _last_drag_y = 0.0;
        private double _last_pan_x = 0.0;
        private double _last_pan_y = 0.0;
        private bool _fly_forward = false;
        private bool _fly_backward = false;
        private bool _fly_left = false;
        private bool _fly_right = false;
        private bool _fly_up = false;
        private bool _fly_down = false;
        private bool _fly_boost = false;
        private double _click_start_x = 0.0;
        private double _click_start_y = 0.0;
        private bool _click_dragged = false;
        private Node? _selected_node = null;
        private TransformGizmo? _transform_gizmo = null;

        public Scene scene { get; private set; }
        public bool animate { get; set; default = true; }
        public bool picking_enabled { get; set; default = true; }
        public bool auto_select_on_pick { get; set; default = true; }
        public bool show_selection_bounds { get; set; default = true; }
        public bool show_debug_bounds { get; set; default = false; }
        public bool show_wireframe { get; set; default = false; }
        public bool show_transform_gizmo { get; set; default = false; }
        public PickHit? last_pick { get; private set; default = null; }
        public Color selection_color { get; set; default = Color.rgb255 (255, 218, 92, 1.0f); }
        public Color debug_bounds_color { get; set; default = Color.rgba (0.35f, 0.75f, 1.0f, 1.0f); }
        public float orbit_rotate_sensitivity { get; set; default = 0.006f; }
        public float orbit_zoom_sensitivity { get; set; default = 0.12f; }
        public float orbit_pan_sensitivity { get; set; default = 0.0012f; }
        public float orbit_min_distance { get; set; default = 0.25f; }
        public float orbit_max_distance { get; set; default = 200.0f; }
        public float fly_move_speed { get; set; default = 4.5f; }
        public float fly_boost_multiplier { get; set; default = 3.0f; }
        public float fly_look_sensitivity { get; set; default = 0.004f; }
        public float fly_scroll_speed { get; set; default = 1.5f; }

        public Node? selected_node {
            get { return _selected_node; }
            set {
                if (_selected_node == value) {
                    return;
                }

                _selected_node = value;
                if (_transform_gizmo != null) {
                    _transform_gizmo.target = _selected_node;
                    _transform_gizmo.visible = show_transform_gizmo && _selected_node != null;
                }
                selection_changed (_selected_node);
                queue_render ();
            }
        }

        public CameraControlMode camera_control_mode {
            get { return _camera_control_mode; }
            set {
                if (_camera_control_mode == value) {
                    return;
                }

                _camera_control_mode = value;
                reset_fly_keys ();

                if (_camera_control_mode == CameraControlMode.ORBIT) {
                    sync_orbit_from_camera ();
                    apply_orbit_camera ();
                } else {
                    queue_render ();
                }
            }
        }

        public Vec3 orbit_target {
            get { return _orbit_target; }
            set {
                _orbit_target = value;
                if (_camera_control_mode == CameraControlMode.ORBIT) {
                    apply_orbit_camera ();
                }
            }
        }

        public float orbit_distance {
            get { return _orbit_distance; }
            set {
                _orbit_distance = clamp_orbit_distance (value);
                if (_camera_control_mode == CameraControlMode.ORBIT) {
                    apply_orbit_camera ();
                }
            }
        }

        public signal void frame (double delta_seconds);
        public signal void camera_controlled ();
        public signal void selection_changed (Node? node);
        public signal void picked (PickHit hit);
        public signal void pick_missed (Ray3D ray, double x, double y);

        public GLSceneView () {
            scene = new Scene ();
            has_depth_buffer = true;
            has_stencil_buffer = false;
            auto_render = false;
            set_allowed_apis (Gdk.GLAPI.GL | Gdk.GLAPI.GLES);
            set_required_version (3, 0);
            set_focusable (true);
            install_camera_input ();

            add_tick_callback ((widget, clock) => {
                int64 now = clock.get_frame_time ();
                if (_last_frame_time == 0) {
                    _last_frame_time = now;
                }

                _last_delta = (double) (now - _last_frame_time) / 1000000.0;
                _last_frame_time = now;

                bool camera_moved = update_camera_controls (_last_delta);

                if (animate) {
                    scene.update (_last_delta);
                    frame (_last_delta);
                    queue_render ();
                } else if (camera_moved) {
                    queue_render ();
                }

                return true;
            });
        }

        public void disable_camera_controls () {
            _camera_control_mode = CameraControlMode.NONE;
            reset_fly_keys ();
            queue_render ();
        }

        public void select_node (Node? node) {
            selected_node = node;
        }

        public void clear_selection () {
            selected_node = null;
        }

        public TransformGizmo enable_transform_gizmo (TransformGizmoMode mode = TransformGizmoMode.TRANSLATE) {
            if (_transform_gizmo == null) {
                _transform_gizmo = new TransformGizmo ();
                scene.root.add_child (_transform_gizmo);
            }

            _transform_gizmo.mode = mode;
            _transform_gizmo.target = selected_node;
            _transform_gizmo.visible = show_transform_gizmo && selected_node != null;
            show_transform_gizmo = true;
            queue_render ();
            return _transform_gizmo;
        }

        public void disable_transform_gizmo () {
            show_transform_gizmo = false;
            if (_transform_gizmo != null) {
                _transform_gizmo.visible = false;
            }
            queue_render ();
        }

        public bool frame_node (Node node, float padding = 1.25f) {
            bool framed = scene.camera.frame_node (node, padding);
            if (framed && _camera_control_mode == CameraControlMode.ORBIT) {
                var bounds = node.get_visible_world_bounds ();
                if (bounds.valid) {
                    _orbit_target = bounds.center;
                    sync_orbit_from_camera ();
                }
            }
            queue_render ();
            return framed;
        }

        public bool frame_selected (float padding = 1.25f) {
            return selected_node != null ? frame_node (selected_node, padding) : false;
        }

        public bool frame_scene (float padding = 1.25f) {
            bool framed = scene.frame_scene (padding);
            if (framed && _camera_control_mode == CameraControlMode.ORBIT) {
                var bounds = scene.get_visible_world_bounds ();
                if (bounds.valid) {
                    _orbit_target = bounds.center;
                    sync_orbit_from_camera ();
                }
            }
            queue_render ();
            return framed;
        }

        public bool frame_scene_from_direction_xyz (
            float view_x,
            float view_y,
            float view_z,
            float up_x,
            float up_y,
            float up_z,
            float padding = 1.25f
        ) {
            var bounds = scene.get_visible_world_bounds ();
            bool framed = scene.camera.frame_bounds_from_direction (
                bounds,
                Vec3 (view_x, view_y, view_z),
                Vec3 (up_x, up_y, up_z),
                padding
            );
            if (framed && _camera_control_mode == CameraControlMode.ORBIT) {
                _orbit_target = bounds.center;
                sync_orbit_from_camera ();
            }
            camera_controlled ();
            queue_render ();
            return framed;
        }

        public CameraBookmark save_camera_bookmark () {
            return new CameraBookmark (scene.camera);
        }

        public void restore_camera_bookmark (CameraBookmark bookmark) {
            bookmark.apply_to (scene.camera);
            if (_camera_control_mode == CameraControlMode.ORBIT) {
                sync_orbit_from_camera ();
            }
            camera_controlled ();
            queue_render ();
        }

        public void use_orbit_camera (float target_x = 0.0f, float target_y = 0.0f, float target_z = 0.0f, float distance = 0.0f) {
            _orbit_target = Vec3 (target_x, target_y, target_z);
            sync_orbit_from_camera ();

            if (distance > 0.0f) {
                _orbit_distance = clamp_orbit_distance (distance);
            }

            _camera_control_mode = CameraControlMode.ORBIT;
            reset_fly_keys ();
            apply_orbit_camera ();
        }

        public void use_fly_camera (float move_speed = 4.5f, float look_sensitivity = 0.004f) {
            if (move_speed > 0.0f) {
                fly_move_speed = move_speed;
            }
            if (look_sensitivity > 0.0f) {
                fly_look_sensitivity = look_sensitivity;
            }

            _camera_control_mode = CameraControlMode.FLY;
            reset_fly_keys ();
            queue_render ();
        }

        public void set_orbit_target_xyz (float x, float y, float z) {
            orbit_target = Vec3 (x, y, z);
        }

        public void set_orbit_angles (float yaw, float pitch) {
            _orbit_yaw = yaw;
            _orbit_pitch = (float) clamp (pitch, -1.52, 1.52);
            if (_camera_control_mode == CameraControlMode.ORBIT) {
                apply_orbit_camera ();
            }
        }

        public Ray3D screen_ray_at (double x, double y) {
            int width = int.max (1, get_width ());
            int height = int.max (1, get_height ());
            float ndc_x = (float) ((x / (double) width) * 2.0 - 1.0);
            float ndc_y = (float) (1.0 - (y / (double) height) * 2.0);
            float aspect = (float) width / (float) height;

            Mat4 projection = scene.camera.projection_matrix (aspect);
            Mat4 view = scene.camera.view_matrix ();
            Mat4 inverse = Mat4.multiply (projection, view).inverted ();
            Vec3 near_point = inverse.transform_projected_point (Vec3 (ndc_x, ndc_y, -1.0f));
            Vec3 far_point = inverse.transform_projected_point (Vec3 (ndc_x, ndc_y, 1.0f));
            return new Ray3D.with_values (near_point, far_point.subtract (near_point));
        }

        public PickHit? pick_at (double x, double y) {
            var ray = screen_ray_at (x, y);
            return scene.pick (ray);
        }

        public void pick_click_at (double x, double y) {
            var ray = screen_ray_at (x, y);
            var hit = scene.pick (ray);
            last_pick = hit;

            if (hit != null) {
                if (auto_select_on_pick) {
                    selected_node = hit.node;
                }
                picked (hit);
            } else {
                if (auto_select_on_pick) {
                    selected_node = null;
                }
                pick_missed (ray, x, y);
            }
        }

        private void install_camera_input () {
            var click = new Gtk.GestureClick ();
            click.set_button (1);
            click.pressed.connect ((n_press, x, y) => {
                grab_focus ();
                _click_start_x = x;
                _click_start_y = y;
                _click_dragged = false;
            });
            click.released.connect ((n_press, x, y) => {
                handle_primary_release (n_press, x, y);
            });
            add_controller (click);

            var drag = new Gtk.GestureDrag ();
            drag.set_button (1);
            drag.drag_begin.connect ((start_x, start_y) => {
                grab_focus ();
                _last_drag_x = 0.0;
                _last_drag_y = 0.0;
            });
            drag.drag_update.connect ((offset_x, offset_y) => {
                if (Math.sqrt (offset_x * offset_x + offset_y * offset_y) > 4.0) {
                    _click_dragged = true;
                }
                handle_primary_drag (offset_x, offset_y);
            });
            drag.drag_end.connect ((offset_x, offset_y) => {
                _last_drag_x = 0.0;
                _last_drag_y = 0.0;
            });
            add_controller (drag);

            var pan_drag = new Gtk.GestureDrag ();
            pan_drag.set_button (3);
            pan_drag.drag_begin.connect ((start_x, start_y) => {
                grab_focus ();
                _last_pan_x = 0.0;
                _last_pan_y = 0.0;
            });
            pan_drag.drag_update.connect ((offset_x, offset_y) => {
                handle_orbit_pan_drag (offset_x, offset_y);
            });
            pan_drag.drag_end.connect ((offset_x, offset_y) => {
                _last_pan_x = 0.0;
                _last_pan_y = 0.0;
            });
            add_controller (pan_drag);

            var scroll = new Gtk.EventControllerScroll (Gtk.EventControllerScrollFlags.VERTICAL | Gtk.EventControllerScrollFlags.DISCRETE);
            scroll.scroll.connect ((dx, dy) => {
                return handle_scroll (dy);
            });
            add_controller (scroll);

            var keys = new Gtk.EventControllerKey ();
            keys.key_pressed.connect ((keyval, keycode, state) => {
                return handle_key (keyval, true);
            });
            keys.key_released.connect ((keyval, keycode, state) => {
                handle_key (keyval, false);
            });
            add_controller (keys);
        }

        private void handle_primary_release (int n_press, double x, double y) {
            double dx = x - _click_start_x;
            double dy = y - _click_start_y;
            bool moved = Math.sqrt (dx * dx + dy * dy) > 4.0;

            if (picking_enabled && n_press == 1 && !_click_dragged && !moved) {
                pick_click_at (x, y);
            }

            _click_dragged = false;
        }

        private void handle_primary_drag (double offset_x, double offset_y) {
            double dx = offset_x - _last_drag_x;
            double dy = offset_y - _last_drag_y;
            _last_drag_x = offset_x;
            _last_drag_y = offset_y;

            if (_camera_control_mode == CameraControlMode.ORBIT) {
                _orbit_yaw -= (float) dx * orbit_rotate_sensitivity;
                _orbit_pitch = (float) clamp (_orbit_pitch + (float) dy * orbit_rotate_sensitivity, -1.52, 1.52);
                apply_orbit_camera ();
            } else if (_camera_control_mode == CameraControlMode.FLY) {
                var rotation = scene.camera.rotation;
                rotation.y -= (float) dx * fly_look_sensitivity;
                rotation.x = (float) clamp (rotation.x - (float) dy * fly_look_sensitivity, -1.52, 1.52);
                rotation.z = 0.0f;
                scene.camera.rotation = rotation;
                camera_controlled ();
                queue_render ();
            }
        }

        private void handle_orbit_pan_drag (double offset_x, double offset_y) {
            double dx = offset_x - _last_pan_x;
            double dy = offset_y - _last_pan_y;
            _last_pan_x = offset_x;
            _last_pan_y = offset_y;

            if (_camera_control_mode != CameraControlMode.ORBIT) {
                return;
            }

            float scale = _orbit_distance * orbit_pan_sensitivity;
            Vec3 right = scene.camera.right_vector ();
            Vec3 up = scene.camera.up_vector ();
            Vec3 delta = right.scale_by (((float) (-dx)) * scale).add (up.scale_by (((float) dy) * scale));
            _orbit_target = _orbit_target.add (delta);
            apply_orbit_camera ();
        }

        private bool handle_scroll (double dy) {
            if (_camera_control_mode == CameraControlMode.ORBIT) {
                _orbit_distance = clamp_orbit_distance ((float) ((double) _orbit_distance * Math.exp (dy * orbit_zoom_sensitivity)));
                apply_orbit_camera ();
                return true;
            }

            if (_camera_control_mode == CameraControlMode.FLY) {
                var position = scene.camera.position;
                position = position.add (camera_forward_vector ().scale_by ((float) (-dy) * fly_scroll_speed));
                scene.camera.position = position;
                camera_controlled ();
                queue_render ();
                return true;
            }

            return false;
        }

        private bool handle_key (uint keyval, bool pressed) {
            if (_camera_control_mode != CameraControlMode.FLY) {
                return false;
            }

            bool handled = true;
            uint32 ch = Gdk.keyval_to_unicode (keyval);
            if (ch >= 65 && ch <= 90) {
                ch += 32;
            }

            switch (ch) {
            case 119:
                _fly_forward = pressed;
                break;
            case 115:
                _fly_backward = pressed;
                break;
            case 97:
                _fly_left = pressed;
                break;
            case 100:
                _fly_right = pressed;
                break;
            case 101:
                _fly_up = pressed;
                break;
            case 113:
                _fly_down = pressed;
                break;
            default:
                handled = false;
                break;
            }

            if (keyval == Gdk.Key.space) {
                _fly_up = pressed;
                handled = true;
            } else if (keyval == Gdk.Key.Control_L || keyval == Gdk.Key.Control_R) {
                _fly_down = pressed;
                handled = true;
            } else if (keyval == Gdk.Key.Shift_L || keyval == Gdk.Key.Shift_R) {
                _fly_boost = pressed;
                handled = true;
            }

            return handled;
        }

        private bool update_camera_controls (double delta_seconds) {
            if (_camera_control_mode != CameraControlMode.FLY || !fly_has_movement ()) {
                return false;
            }

            Vec3 movement = Vec3.zero ();
            Vec3 forward = camera_forward_vector ();
            Vec3 right = camera_right_vector ();
            Vec3 up = Vec3 (0.0f, 1.0f, 0.0f);

            if (_fly_forward) {
                movement = movement.add (forward);
            }
            if (_fly_backward) {
                movement = movement.subtract (forward);
            }
            if (_fly_right) {
                movement = movement.add (right);
            }
            if (_fly_left) {
                movement = movement.subtract (right);
            }
            if (_fly_up) {
                movement = movement.add (up);
            }
            if (_fly_down) {
                movement = movement.subtract (up);
            }

            if (movement.length () <= 0.00001f) {
                return false;
            }

            float speed = fly_move_speed * (_fly_boost ? fly_boost_multiplier : 1.0f);
            var position = scene.camera.position;
            position = position.add (movement.normalized ().scale_by (speed * (float) delta_seconds));
            scene.camera.position = position;
            camera_controlled ();
            return true;
        }

        private bool fly_has_movement () {
            return _fly_forward || _fly_backward || _fly_left || _fly_right || _fly_up || _fly_down;
        }

        private void reset_fly_keys () {
            _fly_forward = false;
            _fly_backward = false;
            _fly_left = false;
            _fly_right = false;
            _fly_up = false;
            _fly_down = false;
            _fly_boost = false;
        }

        private Vec3 camera_forward_vector () {
            return scene.camera.forward_vector ();
        }

        private Vec3 camera_right_vector () {
            return scene.camera.right_vector ();
        }

        private void sync_orbit_from_camera () {
            Vec3 to_target = _orbit_target.subtract (scene.camera.position);
            float distance = to_target.length ();
            if (distance <= 0.00001f) {
                _orbit_yaw = scene.camera.rotation.y;
                _orbit_pitch = (float) clamp (scene.camera.rotation.x, -1.52, 1.52);
                _orbit_distance = clamp_orbit_distance (_orbit_distance);
                return;
            }

            Vec3 direction = to_target.normalized ();
            _orbit_distance = clamp_orbit_distance (distance);
            _orbit_pitch = (float) Math.asin (clamp (direction.y, -1.0, 1.0));
            _orbit_yaw = (float) Math.atan2 (-direction.x, -direction.z);
        }

        private float clamp_orbit_distance (float distance) {
            float min_distance = float.max (0.05f, orbit_min_distance);
            float max_distance = float.max (min_distance, orbit_max_distance);
            return (float) clamp (distance, min_distance, max_distance);
        }

        private void apply_orbit_camera () {
            _orbit_distance = clamp_orbit_distance (_orbit_distance);
            _orbit_pitch = (float) clamp (_orbit_pitch, -1.52, 1.52);

            float cos_pitch = (float) Math.cos (_orbit_pitch);
            Vec3 position = Vec3 (
                _orbit_target.x + ((float) Math.sin (_orbit_yaw)) * cos_pitch * _orbit_distance,
                _orbit_target.y - ((float) Math.sin (_orbit_pitch)) * _orbit_distance,
                _orbit_target.z + ((float) Math.cos (_orbit_yaw)) * cos_pitch * _orbit_distance
            );

            scene.camera.position = position;
            scene.camera.look_at (_orbit_target);
            camera_controlled ();
            queue_render ();
        }

        protected override void realize () {
            base.realize ();
            make_current ();

            if (get_error () != null) {
                warning ("Unable to create Gtk.GLArea context: %s", get_error ().message);
                return;
            }

            Gdk.GLAPI api = get_api ();
            if (api != Gdk.GLAPI.GL && api != Gdk.GLAPI.GLES) {
                warning ("Gtk.GLArea created an unsupported GL context");
                return;
            }

            try {
                _renderer = new MeshRenderer ();
            } catch (Error error) {
                warning ("Unable to initialize scene renderer: %s", error.message);
            }
        }

        protected override void unrealize () {
            make_current ();

            if (_renderer != null) {
                scene.root.dispose_gl_resources ();
                _renderer.dispose_gl ();
                _renderer = null;
            }

            base.unrealize ();
        }

        protected override bool render (Gdk.GLContext context) {
            if (_renderer == null) {
                return true;
            }

            int scale = get_scale_factor ();
            int pixel_width = int.max (1, get_width () * scale);
            int pixel_height = int.max (1, get_height () * scale);
            var lights = scene.collect_lights ();

            _renderer.wireframe = show_wireframe;
            _renderer.begin (pixel_width, pixel_height, scene, scene.camera, lights);
            var render_context = new RenderContext (_renderer, scene, scene.camera, lights, get_width (), get_height (), _last_delta);
            scene.root.render_tree (render_context, Mat4.identity (), 1.0);
            render_context.flush_transparent ();

            if (show_debug_bounds) {
                _renderer.draw_bounds (scene.get_visible_world_bounds (), debug_bounds_color, 1.0f);
            }

            if (show_selection_bounds && selected_node != null) {
                _renderer.draw_bounds (selected_node.get_visible_world_bounds (), selection_color, 2.5f);
            }
            return true;
        }
    }
}
