Rendering
=========

GLSceneView
-----------

``GLSceneView`` is the GTK widget you pack into windows and layouts. It
subclasses ``Gtk.GLArea`` and owns a ``Scene``.

Important properties:

* ``scene``: the active ``Scene``.
* ``animate``: when true, frame updates run automatically.
* ``picking_enabled``: when true, pointer clicks emit picking signals.
* ``auto_select_on_pick``: when true, successful picks update
  ``selected_node``.
* ``show_selection_bounds``: draws selected-node bounds.
* ``show_debug_bounds``: draws visible scene bounds.
* ``show_wireframe``: renders meshes with an OpenGL ES compatible line pass.
* ``last_pick``: the last successful ``PickHit``.
* ``selected_node``: current selected node.

Signals:

* ``frame(delta_seconds)``: emitted during the animation tick.
* ``camera_controlled()``: emitted after built-in camera controls move.
* ``picked(hit)``: emitted when a click hits a mesh.
* ``pick_missed(ray, x, y)``: emitted when a click misses all meshes.
* ``selection_changed(node)``: emitted when view selection changes.

Scene
-----

``Scene`` contains:

* ``root``: the scene root group.
* ``camera``: active camera.
* ``timeline``: active tweens.
* ``background``: clear color.
* ``ambient_light``: base scene light color.
* ``paused``: stops scene updates when true.

Methods:

* ``set_background_rgba(r, g, b, a)``
* ``set_background_rgb255(r, g, b, a)``
* ``set_ambient_light_rgba(r, g, b, a)``
* ``set_active_camera(camera)``
* ``update(delta_seconds)``
* ``collect_lights()``
* ``pick(ray)``
* ``pick_ray_xyz(origin_x, origin_y, origin_z, direction_x, direction_y, direction_z)``

Timeline and Tweens
-------------------

``Timeline`` manages ``Tween`` objects. A tween animates one numeric property
on one node.

Supported ``TweenProperty`` values:

* ``POSITION_X``, ``POSITION_Y``, ``POSITION_Z``
* ``ROTATION_X``, ``ROTATION_Y``, ``ROTATION_Z``
* ``SCALE_X``, ``SCALE_Y``, ``SCALE_Z``
* ``OPACITY``

Example:

.. code-block:: vala

   scene.timeline.add (
       new Tween (cube, TweenProperty.ROTATION_Y, 0.0, Math.PI * 2.0, 4.0, true, false)
   );

Renderer Limits
---------------

The current renderer is intentionally direct:

* One built-in mesh shader.
* Up to eight uploaded lights.
* No shadows.
* Indexed meshes are supported, though built-in primitives still use expanded
  triangle data.
* Transparent meshes are rendered after opaque meshes and sorted back to front.
* The shader uses a normal matrix so non-uniform scale does not break normals.
* ``GLSceneView.show_wireframe`` draws an OpenGL ES compatible line pass.
* PBR-facing material fields exist, but the current shader remains
  Phong-style.

This keeps the widget easy to understand while the scene graph API settles.
