Installation
============

Dependencies
------------

Build-time requirements:

* Vala
* Meson and Ninja
* GTK 4.12 or newer development files
* gdk-pixbuf development files
* epoxy, discovered with ``pkg-config``
* GObject Introspection development files and tools
* Assimp development files if you want model import and animation import

Assimp is optional at build time. When ``pkg-config`` can find ``assimp``,
Meson enables the loader automatically. If Assimp is not found,
``AssimpLoader.is_available()`` returns false.

At runtime, the renderer accepts either OpenGL 3.0 or OpenGL ES 3.0 and uses
the API selected by GTK. This permits desktop OpenGL on Windows while retaining
OpenGL ES support on platforms that provide it.

Configure and Compile
---------------------

From the project root:

.. code-block:: powershell

   meson setup build
   meson compile -C build

Run a native demo:

.. code-block:: powershell

   .\build\gscenegraph-demo.exe

Ooblerg Prefix
--------------

If you are using Ooblerg, use the sysroot prefix reported by the Ooblerg
installer. Do not hardcode another user's path in project documentation or
scripts.

For a fresh build directory:

.. code-block:: powershell

   meson setup build --prefix=<path-to-ooblerg-sysroot>/mingw64
   meson compile -C build
   meson install -C build

For an existing build directory:

.. code-block:: powershell

   meson configure build -Dprefix=<path-to-ooblerg-sysroot>/mingw64
   meson compile -C build
   meson install -C build

On MSYS2 and Linux, you can usually use the default prefix or a normal prefix
for your environment.

Installed Files
---------------

``meson install`` installs the native library and introspection artifacts:

* ``bin/libgscenegraph.dll`` on Windows
* ``lib/libgscenegraph.dll.a`` on Windows
* ``lib/pkgconfig/gscenegraph.pc``
* ``include/gscenegraph/gscenegraph.h``
* ``share/vala/vapi/gscenegraph.vapi``
* ``share/gir-1.0/GSceneGraph-0.1.gir``
* ``lib/girepository-1.0/GSceneGraph-0.1.typelib``

Local Typelib for SQGI
----------------------

``meson compile`` builds a local typelib for examples. To refresh it explicitly:

.. code-block:: powershell

   .\scripts\build-local-typelib.cmd

The SQGI runner scripts call this automatically, then add the build directory
to ``GI_TYPELIB_PATH`` and ``PATH``.

Read the Docs Build
-------------------

The documentation site is configured by ``.readthedocs.yaml`` and
``docs/conf.py``. Read the Docs installs ``docs/requirements.txt`` and builds
the Sphinx project from ``docs``.

For a local docs build:

.. code-block:: powershell

   python -m pip install -r docs\requirements.txt
   python -m sphinx -W -b html docs docs\_build\html
