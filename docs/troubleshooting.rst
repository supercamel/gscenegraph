Troubleshooting
===============

AssimpLoader Is Not Available
-----------------------------

Check Meson's summary after configuration. It reports whether the Assimp
loader is enabled.

Assimp must be visible to ``pkg-config`` before running ``meson setup`` or
``meson configure``. After installing Assimp development files, reconfigure:

.. code-block:: powershell

   meson setup build --reconfigure
   meson compile -C build

SQGI Cannot Import GSceneGraph
------------------------------

If you are running from the build tree, use the wrapper:

.. code-block:: powershell

   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\01-primitives.nut

If you are running against an installed library, make sure:

* ``GI_TYPELIB_PATH`` includes ``<prefix>/lib/girepository-1.0``.
* ``PATH`` includes ``<prefix>/bin`` on Windows.
* ``GSceneGraph-0.1.typelib`` exists in the typelib directory.
* ``libgscenegraph.dll`` exists in ``bin`` on Windows.

Meson Installed to ``C:\`` by Accident
--------------------------------------

Use the Ooblerg sysroot prefix reported by the installer if you are using
Ooblerg:

.. code-block:: powershell

   meson configure build -Dprefix=<path-to-ooblerg-sysroot>/mingw64
   meson install -C build

Do not put a hardcoded personal username in docs or scripts.

Typelib Was Not Installed
-------------------------

The project uses a custom install script to install the generated header, VAPI,
GIR, and typelib. Run:

.. code-block:: powershell

   meson compile -C build
   meson install -C build

Then check for:

.. code-block:: text

   <prefix>/share/gir-1.0/GSceneGraph-0.1.gir
   <prefix>/lib/girepository-1.0/GSceneGraph-0.1.typelib

Texture or Model Asset Not Found
--------------------------------

SQGI examples should search multiple relative locations:

* ``examples/assets/textures`` or ``examples/assets/models``
* ``assets/textures`` or ``assets/models``
* ``../assets/textures`` or ``../assets/models``

This handles running from the repo root and from ``examples/sqgi``.

Window Closes and SQGI Reports an Error
---------------------------------------

If a command was interrupted because a GTK demo window was closed, first check
whether the traceback points at actual loading or parsing work. A closed GUI
window can make a timed command look noisy even when the demo itself ran.

Docs Build Fails Locally
------------------------

Install the docs requirements:

.. code-block:: powershell

   python -m pip install -r docs\requirements.txt

Then build with warnings as errors:

.. code-block:: powershell

   python -m sphinx -W -b html docs docs\_build\html
