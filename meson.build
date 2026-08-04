project(
  'gscenegraph',
  ['vala', 'c'],
  version: '0.1.0',
  meson_version: '>=1.0.0',
  default_options: ['warning_level=2']
)

pkgconfig = import('pkgconfig')
cc = meson.get_compiler('c')

gtk_dep = dependency('gtk4', version: '>=4.12')
gdk_pixbuf_dep = dependency('gdk-pixbuf-2.0')
gobject_introspection_dep = dependency('gobject-introspection-1.0')
assimp_dep = dependency('assimp', required: false)
math_dep = cc.find_library('m', required: false)
epoxy_c_args = run_command('pkg-config', '--cflags', 'epoxy', check: true).stdout().strip().split()
epoxy_link_args = run_command('pkg-config', '--libs', 'epoxy', check: true).stdout().strip().split()
extra_deps = [gtk_dep, gdk_pixbuf_dep]
extra_c_args = epoxy_c_args
extra_link_args = epoxy_link_args

if math_dep.found()
  extra_deps += math_dep
  extra_link_args += ['-lm']
endif

if assimp_dep.found()
  extra_c_args += ['-DHAVE_ASSIMP']
  extra_c_args += run_command('pkg-config', '--cflags', 'assimp', check: true).stdout().strip().split()
  extra_link_args += run_command('pkg-config', '--libs', 'assimp', check: true).stdout().strip().split()
endif

src_inc = include_directories('src')
gscenegraph_api_version = '0.1'
gscenegraph_gir = 'GSceneGraph-' + gscenegraph_api_version + '.gir'
gscenegraph_typelib = 'GSceneGraph-' + gscenegraph_api_version + '.typelib'
gscenegraph_sources = files('src/gscenegraph.vala', 'src/glshim.c', 'src/assimp_loader.c')
gscenegraph_include_dir = join_paths(get_option('includedir'), 'gscenegraph')
gscenegraph_vapi_dir = join_paths(get_option('datadir'), 'vala', 'vapi')
gscenegraph_gir_dir = join_paths(get_option('datadir'), 'gir-1.0')
gscenegraph_typelib_dir = join_paths(get_option('libdir'), 'girepository-1.0')

gscenegraph_lib = library(
  'gscenegraph',
  gscenegraph_sources,
  dependencies: extra_deps,
  include_directories: src_inc,
  c_args: extra_c_args,
  link_args: extra_link_args,
  vala_header: 'gscenegraph.h',
  vala_vapi: 'gscenegraph.vapi',
  vala_gir: gscenegraph_gir,
  install_dir: [true, gscenegraph_include_dir, gscenegraph_vapi_dir, gscenegraph_gir_dir],
  install: true
)

g_ir_compiler = find_program('g-ir-compiler')

if host_machine.system() == 'windows'
  gscenegraph_shared_library = 'libgscenegraph.dll'
elif host_machine.system() == 'darwin'
  gscenegraph_shared_library = 'libgscenegraph.dylib'
else
  gscenegraph_shared_library = 'libgscenegraph.so'
endif

custom_target(
  'GSceneGraph typelib',
  command: [
    g_ir_compiler,
    '--shared-library', gscenegraph_shared_library,
    '--output', '@OUTPUT@',
    meson.current_build_dir() / gscenegraph_gir
  ],
  output: gscenegraph_typelib,
  depends: gscenegraph_lib,
  build_by_default: true,
  install: true,
  install_dir: gscenegraph_typelib_dir
)

gscenegraph_dep = declare_dependency(
  link_with: gscenegraph_lib,
  dependencies: extra_deps,
  compile_args: extra_c_args,
  link_args: extra_link_args,
  include_directories: src_inc
)

pkgconfig.generate(
  gscenegraph_lib,
  name: 'gscenegraph',
  description: 'GTK 4 GLArea 3D scene graph widget',
  version: meson.project_version(),
  subdirs: 'gscenegraph',
  requires: ['gtk4', 'gdk-pixbuf-2.0'],
  libraries_private: extra_link_args,
  install_dir: join_paths(get_option('libdir'), 'pkgconfig')
)

executable(
  'gscenegraph-demo',
  [gscenegraph_sources, files('examples/demo.vala')],
  dependencies: extra_deps,
  include_directories: src_inc,
  c_args: extra_c_args,
  link_args: extra_link_args,
  install: false
)

executable(
  'gscenegraph-minimal',
  [gscenegraph_sources, files('examples/minimal.vala')],
  dependencies: extra_deps,
  include_directories: src_inc,
  c_args: extra_c_args,
  link_args: extra_link_args,
  install: false
)

executable(
  'gscenegraph-camera-lights',
  [gscenegraph_sources, files('examples/camera-lights.vala')],
  dependencies: extra_deps,
  include_directories: src_inc,
  c_args: extra_c_args,
  link_args: extra_link_args,
  install: false
)

executable(
  'gscenegraph-assimp-viewer',
  [gscenegraph_sources, files('examples/assimp-viewer.vala')],
  dependencies: extra_deps,
  include_directories: src_inc,
  c_args: extra_c_args,
  link_args: extra_link_args,
  install: false
)

summary('Native demos', 'gscenegraph-demo, gscenegraph-minimal, gscenegraph-camera-lights, gscenegraph-assimp-viewer')
summary('SQGI demos', 'Run .\\scripts\\build-local-typelib.cmd, then .\\scripts\\run-sqgi-demo.cmd .\\examples\\sqgi\\01-primitives.nut')
summary('GObject Introspection', gscenegraph_gir + ', ' + gscenegraph_typelib)
summary('Assimp loader', assimp_dep.found() ? 'enabled' : 'disabled, install assimp development files to enable')
