Examples
========

Native Examples
---------------

Build first:

.. code-block:: powershell

   meson compile -C build

Run:

.. code-block:: powershell

   .\build\gscenegraph-minimal.exe
   .\build\gscenegraph-demo.exe
   .\build\gscenegraph-camera-lights.exe
   .\build\gscenegraph-assimp-viewer.exe path\to\model.glb

Native example files:

* ``examples/minimal.vala``: smallest rotating cube.
* ``examples/demo.vala``: primitives, lights, materials, and tweens.
* ``examples/camera-lights.vala``: camera and light options.
* ``examples/assimp-viewer.vala``: model loading with fallback cube.

SQGI Examples
-------------

Run through the wrapper:

.. code-block:: powershell

   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\01-primitives.nut

Available SQGI demos:

* ``01-primitives.nut``: built-in meshes and basic animation.
* ``02-assimp-viewer.nut``: model viewer; pass a model path as an argument.
* ``03-camera-lights.nut``: camera projection and light types.
* ``04-articulated-arm.nut``: parent/child pivots and sub-part rotation.
* ``05-vehicle-rig.nut``: grouped vehicle parts and wheel transforms.
* ``06-orbiting-subparts.nut``: multiple moving child parts.
* ``07-orbit-camera-controls.nut``: orbit camera mode.
* ``08-fly-camera-controls.nut``: WASD/fly camera mode.
* ``09-textured-door-scene.nut``: textured ground, walls, and animated door.
* ``10-textured-primitives.nut``: texture mapping on primitives.
* ``11-picking-demo.nut``: ray picking, highlighting, and click actions.
* ``12-assimp-animation.nut``: Assimp transform-keyframe playback.
* ``13-selection-framing-gizmo.nut``: selection bounds, scene bounds, camera
  framing, and transform gizmo helper.
* ``14-assimp-material-gallery.nut``: imported Assimp material colors,
  texture paths, and click-to-print inspection using CC0 glTF sample models.
* ``15-assimp-metal-roughness.nut``: scalar metallic/roughness import using a
  CC0 glTF material test grid.

Example Asset Layout
--------------------

Assets live under ``examples/assets``:

.. code-block:: text

   examples/assets/
     models/
       BoxAnimated.glb
       Avocado/glTF/Avocado.gltf
       BoomBox/glTF/BoomBox.gltf
       WaterBottle/glTF/WaterBottle.gltf
       MetalRoughSpheresNoTextures/glTF/MetalRoughSpheresNoTextures.gltf
       README.md
     textures/
       bricks031-color.jpg
       grass004-color.jpg
       wood026-color.jpg
       README.md

Example scripts should not assume the current working directory. Use the
multi-path lookup pattern documented in :doc:`sqgi`.
