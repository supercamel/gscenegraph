Roadmap
=======

Renderer
--------

Useful next renderer work:

* Shadow maps.
* PBR materials.
* Debug drawing for axes, bounds, rays, and light cones.

Scene Graph
-----------

Useful graph work:

* Stable unique node identifiers.
* Better duplicate-name handling for imported scenes.
* Convenience APIs for cloning and instancing.
* Node-local bounding boxes.
* Scene serialization.

Picking
-------

Useful picking work:

* BVH acceleration for large models.
* Layer masks or pick filters.
* Drag gestures that keep a selected node active.
* Helpers for world-plane dragging and transform gizmos.

Animation
---------

The current imported animation path handles node transform channels. Bigger
animation work:

* Quaternion interpolation instead of Euler interpolation.
* Skeletal skinning.
* Morph targets.
* Clip blending and cross-fades.
* Named animation mixer.
* Playback signals for started, looped, and finished.

SQGI
----

Useful scripting work:

* More examples that combine picking, camera controls, and imported models.
* Small helper modules for common SQGI asset lookup.
* Example scripts for editor-like gizmos.
* More GI-friendly wrappers where struct mutation is awkward.
