#pragma once

#include <stddef.h>

int gsg_gl_is_desktop (void);
void gsg_gl_viewport (int x, int y, int width, int height);
void gsg_gl_clear_color (float r, float g, float b, float a);
void gsg_gl_clear (unsigned int mask);
void gsg_gl_enable (unsigned int cap);
void gsg_gl_blend_func (unsigned int sfactor, unsigned int dfactor);
void gsg_gl_line_width (float width);
void gsg_gl_depth_mask (unsigned char enabled);

void gsg_gl_gen_vertex_arrays (int n, unsigned int *arrays);
void gsg_gl_bind_vertex_array (unsigned int array);
void gsg_gl_delete_vertex_arrays (int n, const unsigned int *arrays);
void gsg_gl_gen_buffers (int n, unsigned int *buffers);
void gsg_gl_bind_buffer (unsigned int target, unsigned int buffer);
void gsg_gl_buffer_data_float (unsigned int target, size_t size, const float *data, unsigned int usage);
void gsg_gl_buffer_data_uint (unsigned int target, size_t size, const unsigned int *data, unsigned int usage);
void gsg_gl_delete_buffers (int n, const unsigned int *buffers);
void gsg_gl_enable_vertex_attrib_array (unsigned int index);
void gsg_gl_vertex_attrib_pointer (unsigned int index, int size, unsigned int type, unsigned char normalized, int stride, const void *pointer);

unsigned int gsg_gl_create_shader (unsigned int type);
void gsg_gl_shader_source (unsigned int shader, int count, const char **source, const int *length);
void gsg_gl_compile_shader (unsigned int shader);
void gsg_gl_get_shader_iv (unsigned int shader, unsigned int pname, int *param);
void gsg_gl_delete_shader (unsigned int shader);
unsigned int gsg_gl_create_program (void);
void gsg_gl_attach_shader (unsigned int program, unsigned int shader);
void gsg_gl_bind_attrib_location (unsigned int program, unsigned int index, const char *name);
void gsg_gl_link_program (unsigned int program);
void gsg_gl_get_program_iv (unsigned int program, unsigned int pname, int *param);
void gsg_gl_use_program (unsigned int program);
void gsg_gl_delete_program (unsigned int program);
int gsg_gl_get_uniform_location (unsigned int program, const char *name);
void gsg_gl_uniform_matrix3fv (int location, int count, unsigned char transpose, const float *value);
void gsg_gl_uniform_matrix4fv (int location, int count, unsigned char transpose, const float *value);
void gsg_gl_uniform4f (int location, float v0, float v1, float v2, float v3);
void gsg_gl_uniform3f (int location, float v0, float v1, float v2);
void gsg_gl_uniform2f (int location, float v0, float v1);
void gsg_gl_uniform1f (int location, float v0);
void gsg_gl_uniform1i (int location, int v0);
void gsg_gl_draw_arrays (unsigned int mode, int first, int count);
void gsg_gl_draw_elements (unsigned int mode, int count, unsigned int type, const void *indices);

void gsg_gl_gen_textures (int n, unsigned int *textures);
void gsg_gl_bind_texture (unsigned int target, unsigned int texture);
void gsg_gl_delete_textures (int n, const unsigned int *textures);
void gsg_gl_tex_parameter_i (unsigned int target, unsigned int pname, int param);
void gsg_gl_tex_image_2d_u8 (unsigned int target, int level, int internal_format, int width, int height, int border, unsigned int format, unsigned int type, const unsigned char *pixels);
void gsg_gl_generate_mipmap (unsigned int target);
void gsg_gl_active_texture (unsigned int texture);
void gsg_gl_pixel_store_i (unsigned int pname, int param);
