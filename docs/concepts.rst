Concepts
========

Coordinate System
-----------------

|project| uses a conventional right-handed 3D scene layout:

* X moves left/right.
* Y moves up/down.
* Z moves forward/back.
* Planes produced by ``MeshPrimitives.plane(width, depth)`` lie on the X/Z
  plane with a normal along positive Y.

Transforms
----------

Every ``Node`` has:

* ``position`` as ``Vec3``.
* ``rotation`` as Euler angles in radians.
* ``scale`` as ``Vec3``.
* ``visible`` and ``opacity``.

The local matrix is composed as translation, then Z/Y/X Euler rotation, then
scale. A child's global transform is its parent transform multiplied by its
own local transform.

Groups and Pivots
-----------------

Use ``GroupNode`` whenever you need a transform that affects several children
or when you need a custom pivot.

For example, a door is usually a group at the hinge position. The visible door
mesh is offset from that group, and rotating the group swings the door around
the hinge.

Frame Updates
-------------

``GLSceneView`` installs a GTK tick callback. Each frame:

1. Camera controls are updated.
2. If ``view.animate`` is true, ``scene.update(delta_seconds)`` is called.
3. ``scene.timeline`` updates active tweens.
4. ``scene.root.update(delta_seconds)`` updates nodes recursively.
5. The view queues a render.

You can subclass nodes in Vala and override ``update``. From SQGI, the usual
approach is to use ``Timeline`` tweens or connect to the view's ``frame``
signal.

Rendering Model
---------------

The built-in renderer draws ``MeshNode`` objects with one shader. Materials
are Phong-style: albedo, specular, emission, shininess, opacity, and an
optional 2D texture. Lights are collected from visible ``LightNode`` instances
under ``scene.root``.

Bounds
------

Meshes compute local bounds from their vertex positions. Any node can return
world-space aggregate bounds for itself and its descendants:

* ``node.get_local_bounds()``
* ``node.get_world_bounds()``
* ``node.get_visible_world_bounds()``
* ``scene.get_world_bounds()``
* ``scene.get_visible_world_bounds()``

These bounds drive selection visualization, camera framing, debug views, and
future spatial acceleration.

Introspection
-------------

The Vala build emits a C header, VAPI, GIR, and typelib. SQGI uses the typelib
to expose the public API to Squirrel. Public methods that are intended for
Squirrel examples generally use simple scalar helpers, such as
``set_position_xyz`` and ``set_color_rgb255``, because those are easier to call
from GI bindings than struct property mutation.
