SQGI and Squirrel
=================

Overview
--------

SQGI is Squirrel with GObject Introspection support. |project| emits
``GSceneGraph-0.1.gir`` and ``GSceneGraph-0.1.typelib`` so Squirrel scripts can
import and use the widget.

``meson compile`` builds the local typelib. To refresh it explicitly:

.. code-block:: powershell

   .\scripts\build-local-typelib.cmd

Run a demo:

.. code-block:: powershell

   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\01-primitives.nut

The runner script:

1. Builds the local typelib.
2. Adds ``build`` to ``GI_TYPELIB_PATH``.
3. Adds ``build`` to ``PATH`` so ``libgscenegraph.dll`` can load.
4. Calls ``sqgi`` with the script path and arguments.

Importing
---------

Every SQGI demo starts with:

.. code-block:: text

   local Gtk = import("Gtk", "4.0")
   local GSceneGraph = import("GSceneGraph", "0.1")

Then instantiate classes through their GI constructors:

.. code-block:: text

   local view = GSceneGraph.GLSceneView.new()
   local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "cube")

Structs and Helpers
-------------------

GI struct mutation can be awkward from Squirrel. Prefer helper methods when
they exist:

.. code-block:: text

   cube.set_position_xyz(0.0, 0.5, 0.0)
   cube.set_rotation_xyz(0.0, 0.8, 0.0)
   cube.set_scale_xyz(1.0, 2.0, 1.0)
   cube.material.set_albedo_rgb255(74, 145, 214, 1.0)

Reserved Words
--------------

Squirrel has reserved words. Avoid using identifiers such as ``base`` as local
variable names in examples.

Signals
-------

Use ``connect``:

.. code-block:: text

   view.connect("picked", function(hit) {
       print("picked " + hit.node.name + "\n")
   })

   view.connect("pick-missed", function(ray, x, y) {
       print("miss\n")
   })

Asset Paths
-----------

Examples that load assets should try paths relative to both the repo root and
``examples/sqgi``.

For textures:

.. code-block:: text

   local paths = [
       "examples/assets/textures/" + name,
       "assets/textures/" + name,
       "../assets/textures/" + name
   ]

For models:

.. code-block:: text

   local paths = [
       "examples/assets/models/" + name,
       "assets/models/" + name,
       "../assets/models/" + name
   ]

New code can also use ``GSceneGraph.AssetResolver`` from GI.

Installed Typelib
-----------------

After ``meson install``, SQGI can import the installed library when:

* The install prefix's ``bin`` directory is on ``PATH``.
* The install prefix's ``lib/girepository-1.0`` directory is on
  ``GI_TYPELIB_PATH``.

On Ooblerg, those directories live under the sysroot prefix reported by the
installer.
