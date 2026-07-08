Assimp and Animation
====================

Assimp Availability
-------------------

Assimp support is optional. At runtime:

.. code-block:: vala

   if (AssimpLoader.is_available ()) {
       var model = AssimpLoader.load ("asset.glb");
       scene.root.add_child (model);
   }

If Assimp was not found during Meson configuration, ``is_available()`` returns
false and loading will throw ``IOError.NOT_SUPPORTED``.

Static Model Loading
--------------------

``AssimpLoader.load(path)`` returns a ``GroupNode``. Internally it currently
delegates to the animated loader, so files with node hierarchy keep that
hierarchy even if you do not play animations.

Material Import
---------------

The Assimp loader imports the first useful material values it can find:

* Base/diffuse color.
* Specular color.
* Emissive color.
* Opacity.
* Shininess.
* Metallic and roughness factors where available.
* Base-color or diffuse texture path, resolved relative to the model and the
  normal asset roots.

The SQGI material examples load separate ``.gltf`` folders rather than only
``.glb`` files because the current loader imports external texture paths. Run
``14-assimp-material-gallery.nut`` to inspect imported base-color texture paths,
and ``15-assimp-metal-roughness.nut`` to inspect scalar metallic and roughness
factors.

Animated Model Loading
----------------------

``AssimpLoader.load_animated(path)`` returns ``AnimatedModelNode``.

.. code-block:: vala

   var model = AssimpLoader.load_animated ("examples/assets/models/BoxAnimated.glb");
   scene.root.add_child (model);

   if (model.animation_count > 0) {
       model.play_animation (0, true);
   }

``AnimatedModelNode`` inherits ``GroupNode``, so it can be positioned, scaled,
added to other groups, and picked like any other imported model root.

AnimatedModelNode API
---------------------

Properties:

* ``animation_count``
* ``has_animations``
* ``active_animation_index``
* ``playing``
* ``loop``
* ``animation_speed``
* ``animation_time``

Methods:

* ``get_animation(index)``
* ``get_animation_name(index)``
* ``play_animation(index, loop)``
* ``play_animation_by_name(name, loop)``
* ``pause_animation()``
* ``resume_animation()``
* ``stop_animation()``
* ``seek_animation(seconds)``

ModelAnimation API
------------------

``ModelAnimation`` describes one imported clip.

Properties:

* ``name``
* ``duration``, in imported ticks.
* ``ticks_per_second``
* ``duration_seconds``
* ``track_count``

Methods:

* ``get_track_node_name(index)``

What Is Supported
-----------------

The current animation importer supports Assimp node animation channels:

* Translation keys.
* Rotation keys, imported from quaternions and applied as Euler rotation.
* Scale keys.
* Clip duration and ticks-per-second.
* Looping and non-looping playback.
* Animation speed scaling.

This is enough for transform-animated props, simple test models, doors,
platforms, moving parts, and glTF samples such as ``BoxAnimated.glb``.

What Is Not Supported Yet
-------------------------

These are not implemented yet:

* Skeletal skinning.
* Bone matrices.
* Vertex weight attributes.
* Morph targets.
* Animation blending or cross-fades.
* Per-channel interpolation modes beyond simple linear sampling.

Included Animated Asset
-----------------------

``examples/assets/models/BoxAnimated.glb`` is included as a tiny known-good
animation asset. Its source and license are documented in
``examples/assets/models/README.md``.

SQGI Demo
---------

Run:

.. code-block:: powershell

   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\12-assimp-animation.nut
   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\14-assimp-material-gallery.nut
   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\15-assimp-metal-roughness.nut

``12-assimp-animation.nut`` loads ``BoxAnimated.glb``, plays its first clip,
and pauses or resumes the animation when the model is clicked. The material
demos load the bundled Khronos glTF sample folders and print imported material
values when meshes are clicked.
