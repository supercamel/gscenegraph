# SQGI Demos

Build the native library first:

```powershell
meson setup build
meson compile -C build
.\scripts\build-local-typelib.cmd
```

Run the GTK demos:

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
