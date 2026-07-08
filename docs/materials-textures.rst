Materials and Textures
======================

Material3D
----------

Every ``MeshNode`` owns a ``Material3D``.

Properties:

* ``albedo``: base surface color.
* ``specular``: specular highlight color.
* ``emission``: added emissive color.
* ``shininess``: specular exponent.
* ``metallic`` and ``roughness``: PBR-facing material parameters used lightly
  by the current shader and preserved for future rendering.
* ``casts_shadows`` and ``receives_shadows``: first-pass shadow-facing API
  flags for future renderer work.
* ``texture``: optional ``Texture2D``.
* ``texture_scale``: UV scale.
* ``texture_offset``: UV offset.
* ``imported_texture_path``: source texture path when loaded or imported.

Convenience methods:

* ``set_albedo_rgba(r, g, b, a)``
* ``set_albedo_rgb255(r, g, b, a)``
* ``set_specular_rgba(r, g, b, a)``
* ``set_specular_rgb255(r, g, b, a)``
* ``set_emission_rgba(r, g, b, a)``
* ``set_texture_object(texture)``
* ``set_texture_from_file(path)``
* ``set_texture_from_asset(name)``
* ``clear_texture()``
* ``set_texture_uv_scale(u, v)``
* ``set_texture_uv_offset(u, v)``

Texture2D
---------

``Texture2D`` loads image files through gdk-pixbuf and uploads them lazily on
the GL context.

Properties:

* ``path``
* ``width``
* ``height``
* ``repeat``
* ``generate_mipmaps``

Example:

.. code-block:: vala

   var ground = new MeshNode (MeshPrimitives.plane (12.0f, 12.0f), "ground");
   ground.material.set_texture_from_file ("examples/assets/textures/grass004-color.jpg");
   ground.material.set_texture_uv_scale (8.0f, 8.0f);
   scene.root.add_child (ground);

SQGI Asset Path Pattern
-----------------------

The texture demos search several paths so they work from the repo root and
from ``examples/sqgi``:

.. code-block:: text

   function set_texture_from_asset(material, name) {
       local paths = [
           "examples/assets/textures/" + name,
           "assets/textures/" + name,
           "../assets/textures/" + name
       ]

       for (local i = 0; i < paths.len(); i = i + 1) {
           try {
               material.set_texture_from_file(paths[i])
               return paths[i]
           } catch (err) {
           }
       }

       material.set_texture_from_file(paths[0])
       return paths[0]
   }

Included Texture Assets
-----------------------

The example textures live in ``examples/assets/textures``. Their source and
license notes are documented in ``examples/assets/textures/README.md``.

AssetResolver
-------------

``AssetResolver`` searches configured roots for assets. The default roots are
``.``, ``examples/assets``, ``assets``, and ``../assets``.

The Assimp material demos use ``resolve_model()`` with bundled Khronos glTF
sample folders, for example ``Avocado/glTF/Avocado.gltf``. Separate ``.gltf``
folders are useful here because the current importer resolves external
base-color/diffuse texture paths; embedded GLB image data is not extracted yet.

Useful methods:

* ``add_root(root)``
* ``resolve(path)``
* ``resolve_texture(name)``
* ``resolve_model(name)``
* ``require(path)``
* ``require_texture(name)``
* ``require_model(name)``
