GSceneGraph
===========

|project| is a GTK 4 ``Gtk.GLArea`` widget written in Vala for building
interactive OpenGL 3.0 and OpenGL ES 3.0 scene graph views.

It provides hierarchical nodes, cameras, lights, primitives, materials,
textures, picking, camera controls, Assimp imports, transform-keyframe
animation playback, native Vala demos, and SQGI/Squirrel examples through
GObject Introspection.

.. toctree::
   :maxdepth: 2
   :caption: User Guide

   getting-started
   installation
   quickstart
   concepts
   scene-graph
   rendering
   camera-lights
   materials-textures
   picking
   assimp-animation
   sqgi
   examples

.. toctree::
   :maxdepth: 2
   :caption: Reference

   api-reference
   assets-licenses
   troubleshooting
   roadmap

Project Status
--------------

The current renderer is intentionally small and hackable. It is useful for
interactive tools, examples, demos, and as a base for a richer 3D widget.
The supported animation path is Assimp node transform animation: translation,
rotation, and scale channels applied to imported scene graph nodes. Assimp
material colors, scalar factors, and external base-color/diffuse texture paths
are imported. Skeletal skinning, morph targets, full PBR shading, and shadow
maps remain planned follow-up work.
