API Reference
=============

This is a hand-written public API reference for the Vala/GObject surface. The
canonical implementation is ``src/gscenegraph.vala``.

Math Types
----------

``Vec2``
  Two floats, ``x`` and ``y``.

``Vec3``
  Three floats, ``x``, ``y``, and ``z``. Includes ``zero()``, ``one()``,
  ``add()``, ``subtract()``, ``scale_by()``, ``length()``, ``normalized()``,
  ``dot()``, and ``cross()``.

``Color``
  RGBA floats. Use ``Color.rgba()`` or ``Color.rgb255()``.

``Mat4``
  Column-major 4x4 matrix. Includes identity, translation, scale, X/Y/Z
  rotation, perspective, orthographic, multiply, transform, inversion, and
  array conversion helpers. ``normal_matrix3()`` returns the matrix used for
  normal transforms.

``Bounds3D``
  Axis-aligned bounds with validity, min/max, center, size, radius, point and
  bounds inclusion, transformation, containment, and intersection helpers.

Nodes
-----

``Node``
  Base graph object with transform, visibility, opacity, naming, child
  management, lookup, traversal, and update hooks.

``GroupNode``
  Transform-only node for grouping children.

``MeshNode``
  Renderable node with ``mesh`` and ``material``. Also supports
  ``pick(ray)``.

``AnimatedModelNode``
  ``GroupNode`` with imported animation clips and playback controls.

Rendering Data
--------------

``Mesh``
  Packed vertex data, optional index data, vertex/index counts, local bounds,
  and bounding radius.

``MeshPrimitives``
  Static constructors for cube, plane, sphere, and cylinder meshes.

``Material3D``
  Surface color, specular, emission, shininess, PBR-facing roughness/metallic
  values, shadow flags, texture, imported texture path, and UV transform.

``Texture2D``
  Image texture loaded through gdk-pixbuf and uploaded lazily to OpenGL ES.

Scene and View
--------------

``Scene``
  Holds ``root``, active ``camera``, ``timeline``, background, ambient light,
  pause state, light collection, update, and picking.

``GLSceneView``
  GTK widget that renders a scene. Provides animation ticking, built-in camera
  controls, screen rays, picking, selection, bounds visualization, transform
  gizmo helpers, camera framing, camera bookmarks, and interaction signals.

Cameras and Lights
------------------

``CameraNode``
  Node with perspective or orthographic projection. Provides look-at,
  view-matrix, projection-matrix, direction-vector, and frame-bounds helpers.

``CameraProjection``
  ``PERSPECTIVE`` or ``ORTHOGRAPHIC``.

``CameraControlMode``
  ``NONE``, ``ORBIT``, or ``FLY``.

``LightNode``
  Node with light kind, color, intensity, range, and spot cone settings.

``LightKind``
  ``DIRECTIONAL``, ``POINT``, or ``SPOT``.

Picking
-------

``Ray3D``
  Origin and normalized direction, plus helpers for setting values and
  evaluating a point along the ray.

``PickHit``
  Mesh hit result containing node, point, normal, distance, and triangle index.

Animation
---------

``Tween``
  Animates one ``TweenProperty`` on a node over time, with repeat and yoyo
  options.

``Timeline``
  Owns and updates active tweens.

``TweenProperty``
  Position, rotation, scale axis properties and opacity.

``ModelAnimation``
  Imported animation clip metadata: name, duration, ticks-per-second,
  duration in seconds, track count, and track node names.

Import
------

``AssimpLoader``
  Static loader class.

  * ``is_available()``
  * ``load(path)``
  * ``load_animated(path)``

Assets and Serialization
------------------------

``AssetResolver``
  Searches configured roots for generic assets, textures, and models.

``Scene`` also provides JSON helpers:

* ``to_json()``
* ``save_json(path)``
* ``Scene.from_json(json)``
* ``Scene.load_json(path)``

GI-Friendly Helper Methods
--------------------------

The public API intentionally includes scalar helpers that are pleasant from
SQGI and other GI users:

* ``Node.set_position_xyz()``
* ``Node.set_rotation_xyz()``
* ``Node.set_scale_xyz()``
* ``CameraNode.look_at_xyz()``
* ``LightNode.set_color_rgba()``
* ``LightNode.set_color_rgb255()``
* ``Scene.set_background_rgba()``
* ``Scene.set_background_rgb255()``
* ``Scene.set_ambient_light_rgba()``
* ``Material3D.set_albedo_rgba()``
* ``Material3D.set_albedo_rgb255()``
* ``Material3D.set_specular_rgba()``
* ``Material3D.set_specular_rgb255()``
* ``Material3D.set_emission_rgba()``
* ``Material3D.set_texture_uv_scale()``
* ``Material3D.set_texture_uv_offset()``
* ``Ray3D.set_origin_xyz()``
* ``Ray3D.set_direction_xyz()``
* ``Scene.pick_ray_xyz()``
