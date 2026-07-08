Picking
=======

Overview
--------

Picking converts a widget-space point into a world-space ray and tests it
against visible mesh triangles.

There are three common entry points:

* ``view.screen_ray_at(x, y)`` returns a ``Ray3D``.
* ``view.pick_at(x, y)`` returns a ``PickHit`` or null.
* ``view.pick_click_at(x, y)`` emits ``picked`` or ``pick_missed``.

If ``view.picking_enabled`` is true, the widget handles pointer clicks and
emits the same signals automatically.

When ``view.auto_select_on_pick`` is true, the view also updates
``view.selected_node`` and draws its bounds when ``show_selection_bounds`` is
enabled.

PickHit
-------

``PickHit`` contains:

* ``node``: the hit ``MeshNode``.
* ``point``: world-space hit point.
* ``normal``: world-space hit normal.
* ``distance``: distance from the ray origin.
* ``triangle_index``: index of the triangle inside the expanded mesh.

Ray3D
-----

``Ray3D`` contains:

* ``origin``
* ``direction``

Useful methods:

* ``set_origin_xyz(x, y, z)``
* ``set_direction_vector(direction)``
* ``set_direction_xyz(x, y, z)``
* ``point_at(distance)``

Signal Example
--------------

.. code-block:: vala

   view.picked.connect ((hit) => {
       stdout.printf ("picked %s at distance %.3f\n", hit.node.name, hit.distance);
       hit.node.material.set_emission_rgba (0.18f, 0.24f, 0.32f, 1.0f);
   });

   view.pick_missed.connect ((ray, x, y) => {
       stdout.printf ("miss at %.1f, %.1f\n", x, y);
   });

Interactive Door Pattern
------------------------

For doors, knobs, switches, and other clickable assemblies, name the mesh nodes
that should react. On a hit, inspect ``hit.node.name`` and animate the parent
pivot group.

The SQGI picking demo uses this pattern:

.. code-block:: text

   view.connect("picked", function(hit) {
       local node = hit.node
       if (node.name == "click-door" || node.name == "click-door-knob") {
           scene.timeline.add(
               GSceneGraph.Tween.new(hinge, GSceneGraph.TweenProperty.rotation_y,
                                     0.0, -1.25, 0.45, false, false)
           )
       }
   })

Selection and Gizmo
-------------------

``TransformGizmo`` is a lightweight helper node with translate, rotate, and
scale modes. It can be attached to the selected node and moved with API calls:

.. code-block:: vala

   var gizmo = view.enable_transform_gizmo (TransformGizmoMode.TRANSLATE);
   gizmo.attach_to (view.selected_node);
   gizmo.apply_axis_delta (0.25f, 0.0f, 0.0f);

Performance Notes
-----------------

Picking currently tests expanded triangle data on the CPU. It uses a local
bounding sphere as a cheap rejection test before checking individual triangles.
For small and medium interactive scenes this is fine. Large imported models
will eventually want a BVH or other acceleration structure.
