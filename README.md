# GSceneGraph

`GSceneGraph.GLSceneView` is a GTK 4 `Gtk.GLArea` widget written in Vala for rendering a 3D scene graph with OpenGL 3.0 or OpenGL ES 3.0. The available API is selected at runtime, including desktop OpenGL on Windows.

| Primitives demo | Camera and lights demo |
|:---:|:---:|
| ![Colored cube, cylinder, and sphere rendered by GSceneGraph](docs/images/demo.png) | ![Row of cubes illuminated by red and blue point lights](docs/images/camera-lights.png) |

Full documentation lives in `docs/` and is configured for Read the Docs with `.readthedocs.yaml`.

It includes:

- Hierarchical 3D nodes with position, Euler rotation, scale, visibility, opacity, traversal, and updates.
- Camera nodes with perspective and orthographic projection options.
- Built-in GLSceneView camera controls for orbit and WASD/fly navigation.
- Light nodes for directional, point, and spot lighting.
- Mesh nodes with Phong-style material properties.
- Texture loading for mesh materials through gdk-pixbuf image files.
- Ray/triangle picking with widget click signals for interactive scenes.
- Bounds queries, selection bounds, and a lightweight transform gizmo helper.
- Built-in primitives: cube, plane, sphere, and cylinder.
- Timeline tweens for position, rotation, scale, and opacity.
- Optional Assimp model loading through `AssimpLoader` when Assimp development files are available at build time.
- Assimp transform-keyframe animation playback through `AnimatedModelNode`.
- Assimp material color/texture import where the source file exposes it.
- JSON scene save/load helpers for built-in node, mesh, camera, light, and material state.

## Build

```powershell
meson setup build
meson compile -C build
.\build\gscenegraph-demo.exe
```

If Assimp is installed and visible to `pkg-config`, Meson enables the loader automatically.

## Install

If you are using Ooblerg, use the sysroot prefix reported by the Ooblerg installer. For example:

```powershell
meson setup build --prefix=<path-to-ooblerg-sysroot>/mingw64
meson compile -C build
meson install -C build
```

For an existing build directory:

```powershell
meson configure build -Dprefix=<path-to-ooblerg-sysroot>/mingw64
meson compile -C build
meson install -C build
```

On MSYS2 and Linux, you can usually try your luck without setting `--prefix`, or use a normal install prefix for your environment.

Install now includes:

- `bin/libgscenegraph.dll`
- `lib/libgscenegraph.dll.a`
- `lib/pkgconfig/gscenegraph.pc`
- `include/gscenegraph/gscenegraph.h`
- `share/vala/vapi/gscenegraph.vapi`
- `share/gir-1.0/GSceneGraph-0.1.gir`
- `lib/girepository-1.0/GSceneGraph-0.1.typelib`

## Native Demos

```powershell
.\build\gscenegraph-minimal.exe
.\build\gscenegraph-demo.exe
.\build\gscenegraph-camera-lights.exe
.\build\gscenegraph-assimp-viewer.exe path\to\model.glb
```

`gscenegraph-assimp-viewer.exe` falls back to a cube when no model path is provided.

## SQGI Demos

Meson builds the local GObject Introspection typelib. To refresh it explicitly:

```powershell
.\scripts\build-local-typelib.cmd
```

Then run the Squirrel demos through the wrapper, which sets `GI_TYPELIB_PATH` and `PATH` so SQGI can find `GSceneGraph-0.1.typelib` and `libgscenegraph.dll`:

```powershell
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\01-primitives.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\02-assimp-viewer.nut path\to\model.glb
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\03-camera-lights.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\04-articulated-arm.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\05-vehicle-rig.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\06-orbiting-subparts.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\07-orbit-camera-controls.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\08-fly-camera-controls.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\09-textured-door-scene.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\10-textured-primitives.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\11-picking-demo.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\12-assimp-animation.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\13-selection-framing-gizmo.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\14-assimp-material-gallery.nut
.\scripts\run-sqgi-demo.cmd .\examples\sqgi\15-assimp-metal-roughness.nut
```

`07-orbit-camera-controls.nut` enables left-drag orbit and scroll zoom. `08-fly-camera-controls.nut` enables left-drag look, WASD movement, Q/E or Ctrl/Space vertical movement, and Shift boost.

The texture demos look for images in `examples/assets/textures` first, then `assets/textures`. The included CC0 ambientCG source/license notes are in `examples/assets/textures/README.md`.
`11-picking-demo.nut` uses the `picked` and `pick-missed` signals; click the door or knob to toggle it.
`12-assimp-animation.nut` plays the included `BoxAnimated.glb` Assimp animation; click the model to pause and resume it. The model source/license notes are in `examples/assets/models/README.md`.
`13-selection-framing-gizmo.nut` demonstrates automatic selection bounds, scene bounds, camera framing, and the transform gizmo helper.
`14-assimp-material-gallery.nut` loads CC0 Khronos glTF sample models with external material textures and prints imported material fields when meshes are clicked.
`15-assimp-metal-roughness.nut` loads a CC0 scalar metallic/roughness material grid and prints imported factors for each mesh.

The `.ps1` helpers are also available, but the `.cmd` wrappers avoid PowerShell execution-policy friction on default Windows setups.

After a real `meson install`, SQGI can import `GSceneGraph` from the installed typelib as long as the install prefix's `bin` directory is on `PATH` and its `lib/girepository-1.0` directory is on `GI_TYPELIB_PATH`.

## Small Example

```vala
var view = new GSceneGraph.GLSceneView ();

view.scene.camera.position = GSceneGraph.Vec3 (0, 2, 7);
view.scene.camera.rotation = GSceneGraph.Vec3 (-0.2f, 0, 0);

var light = new GSceneGraph.LightNode (GSceneGraph.LightKind.DIRECTIONAL);
light.rotation = GSceneGraph.Vec3 (-0.8f, -0.5f, 0);
view.scene.root.add_child (light);

var cube = new GSceneGraph.MeshNode (GSceneGraph.MeshPrimitives.cube (1.5f), "cube");
cube.material.albedo = GSceneGraph.Color.rgb255 (39, 119, 171);
view.scene.root.add_child (cube);
```

## Textures

```vala
var ground = new GSceneGraph.MeshNode (GSceneGraph.MeshPrimitives.plane (12, 12), "ground");
ground.material.set_texture_from_file ("examples/assets/textures/grass004-color.jpg");
ground.material.set_texture_uv_scale (8, 8);
view.scene.root.add_child (ground);
```

## Assimp

```vala
if (GSceneGraph.AssimpLoader.is_available ()) {
    var model = GSceneGraph.AssimpLoader.load ("asset.glb");
    view.scene.root.add_child (model);
}
```

For animated imports:

```vala
var model = GSceneGraph.AssimpLoader.load_animated ("examples/assets/models/BoxAnimated.glb");
if (model.animation_count > 0) {
    model.play_animation (0, true);
}
view.scene.root.add_child (model);
```

This currently plays Assimp node transform channels: translation, rotation, and scale. Skeletal skinning and morph targets are still future work.

## Scene Queries and Serialization

```vala
var bounds = view.scene.get_visible_world_bounds ();
view.frame_scene ();

view.scene.save_json ("scene.json");
var loaded = GSceneGraph.Scene.load_json ("scene.json");
```
