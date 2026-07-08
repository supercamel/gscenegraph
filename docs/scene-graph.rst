Scene Graph
===========

Nodes
-----

``Node`` is the base class for the scene graph. It is also useful directly
when you need a transform-only parent, although ``GroupNode`` exists for that
semantic role.

Important properties:

* ``name``: useful for picking, lookup, imported animation targets, and demos.
* ``parent``: the current parent node, or null.
* ``child_count``: number of direct children.
* ``position``: local translation.
* ``rotation``: local Euler rotation in radians.
* ``scale``: local scale.
* ``opacity``: local opacity multiplier from 0 to 1.
* ``visible``: whether this node and its children should render.

Important methods:

* ``add_child(child)``
* ``remove_child(child)``
* ``remove_from_parent()``
* ``get_child(index)``
* ``find_by_name(name)``
* ``traverse(visitor)``
* ``update(delta_seconds)``
* ``local_matrix()``
* ``global_matrix()``
* ``world_position()``
* ``set_position_xyz(x, y, z)``
* ``set_rotation_xyz(x, y, z)``
* ``set_scale_xyz(x, y, z)``

Groups
------

``GroupNode`` is a plain transform group. Use it for:

* Imported scene roots.
* Articulated sub-parts.
* Door hinges and wheel pivots.
* Moving several meshes together.
* Attaching lights or cameras to rigs.

Meshes
------

``Mesh`` stores packed vertex data. The current format is eight floats per
vertex:

.. code-block:: text

   position.xyz, normal.xyz, uv.xy

``MeshNode`` renders a ``Mesh`` and owns a ``Material3D``.

Built-In Primitives
-------------------

``MeshPrimitives`` creates simple meshes:

* ``cube(size)``
* ``plane(width, depth)``
* ``sphere(radius, rings, segments)``
* ``cylinder(radius, height, segments)``

Hierarchy Example
-----------------

.. code-block:: vala

   var arm = new GroupNode ("arm");
   arm.set_position_xyz (0.0f, 0.0f, 0.0f);
   scene.root.add_child (arm);

   var upper = new MeshNode (MeshPrimitives.cube (1.0f), "upper-arm");
   upper.set_position_xyz (0.0f, 0.8f, 0.0f);
   upper.set_scale_xyz (0.25f, 1.6f, 0.25f);
   arm.add_child (upper);

   var elbow = new GroupNode ("elbow");
   elbow.set_position_xyz (0.0f, 1.6f, 0.0f);
   arm.add_child (elbow);

   var lower = new MeshNode (MeshPrimitives.cube (1.0f), "lower-arm");
   lower.set_position_xyz (0.0f, 0.7f, 0.0f);
   lower.set_scale_xyz (0.22f, 1.4f, 0.22f);
   elbow.add_child (lower);

   elbow.set_rotation_xyz (0.0f, 0.0f, 0.8f);
