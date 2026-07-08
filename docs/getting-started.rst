Getting Started
===============

What You Get
------------

|project| gives you a reusable GTK 4 widget for rendering and interacting with
3D content:

* ``GLSceneView``, a ``Gtk.GLArea`` subclass that owns a ``Scene``.
* Hierarchical ``Node`` objects with position, Euler rotation, scale,
  visibility, opacity, traversal, and per-frame updates.
* ``CameraNode`` with perspective and orthographic projection.
* Built-in orbit and fly camera input modes.
* ``LightNode`` for directional, point, and spot lights.
* ``MeshNode`` with Phong-style material settings and optional texture.
* Built-in primitives: cube, plane, sphere, and cylinder.
* Ray/triangle picking and widget click signals.
* Bounds queries, automatic selection bounds, and transform gizmo helpers.
* A small timeline/tween system.
* Optional Assimp model import.
* Basic Assimp material color and texture import.
* Assimp transform-keyframe animation playback through ``AnimatedModelNode``.
* GObject Introspection output for SQGI/Squirrel and other GI consumers.

Core Idea
---------

Create a ``GLSceneView``, add nodes under ``view.scene.root``, position a
camera, add lights, and let GTK run the frame loop.

The widget updates ``scene.timeline`` and ``scene.root`` every frame when
``view.animate`` is true. Rendering happens from the active camera in
``view.scene.camera``.

Minimal Mental Model
--------------------

The runtime shape is:

.. code-block:: text

   GLSceneView
     Scene
       root: GroupNode
         camera: CameraNode
         lights: LightNode...
         models: Node...
       timeline: Timeline

Transforms are local to each node. A child inherits its parent transform, so
groups are the normal way to make articulated parts, pivot points, imported
model hierarchies, and reusable rigs.

When To Use It
--------------

Use |project| when you want a GTK-native 3D view that is easy to script and
embed. It is a good fit for tools, visualizers, demos, simple model viewers,
interactive educational scenes, and experiments that want GTK widgets around
a 3D viewport.

It is not a full game engine yet. In particular, the current model importer
does not yet perform skeletal skinning, morph targets, packed PBR texture-map
shading, shadow maps, post-processing, or physics.
