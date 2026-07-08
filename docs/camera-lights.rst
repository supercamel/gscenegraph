Camera and Lights
=================

Cameras
-------

``CameraNode`` inherits ``Node``. It supports perspective and orthographic
projection.

Properties:

* ``projection``: ``PERSPECTIVE`` or ``ORTHOGRAPHIC``.
* ``fov_y``: perspective vertical field of view in radians.
* ``near_plane`` and ``far_plane``.
* ``orthographic_height``.

Methods:

* ``set_perspective(fov_y_radians, near_plane, far_plane)``
* ``set_orthographic(height, near_plane, far_plane)``
* ``look_at(target)``
* ``look_at_xyz(x, y, z)``
* ``forward_vector()``, ``right_vector()``, and ``up_vector()``
* ``frame_bounds(bounds, padding)``
* ``frame_node(node, padding)``
* ``view_matrix()``
* ``projection_matrix(aspect)``

Orbit Controls
--------------

Orbit mode rotates the camera around a target and zooms by changing the orbit
distance.

.. code-block:: vala

   view.scene.camera.set_position_xyz (4.5f, 2.8f, 7.0f);
   view.scene.camera.look_at_xyz (0.0f, 0.6f, 0.0f);
   view.use_orbit_camera (0.0f, 0.6f, 0.0f, 8.0f);

Relevant properties:

* ``orbit_target``
* ``orbit_distance``
* ``orbit_rotate_sensitivity``
* ``orbit_zoom_sensitivity``
* ``orbit_pan_sensitivity``
* ``orbit_min_distance``
* ``orbit_max_distance``

Right-drag pans the orbit target.

Fly Controls
------------

Fly mode is useful for first-person navigation.

.. code-block:: vala

   view.use_fly_camera (4.5f, 0.004f);

Default inputs:

* Left drag: look around.
* W/A/S/D: move forward/left/back/right.
* Q/E or Ctrl/Space: move down/up.
* Shift: boost.
* Scroll: move along the view direction.

Relevant properties:

* ``fly_move_speed``
* ``fly_boost_multiplier``
* ``fly_look_sensitivity``
* ``fly_scroll_speed``

Lights
------

``LightNode`` inherits ``Node``. Light position and direction come from the
node transform.

Kinds:

* ``DIRECTIONAL``: uses node rotation for direction.
* ``POINT``: uses node world position and range.
* ``SPOT``: uses position, direction, range, and cone angles.

Properties:

* ``kind``
* ``color``
* ``intensity``
* ``range``
* ``inner_cone``
* ``outer_cone``

Example:

.. code-block:: vala

   var key = new LightNode (LightKind.DIRECTIONAL, "key");
   key.set_rotation_xyz (-0.75f, -0.45f, 0.0f);
   key.set_color_rgb255 (255, 238, 210);
   key.intensity = 1.2f;
   scene.root.add_child (key);

   var fill = new LightNode (LightKind.POINT, "fill");
   fill.set_position_xyz (-3.0f, 2.5f, 3.5f);
   fill.range = 8.0f;
   fill.intensity = 2.1f;
   scene.root.add_child (fill);
