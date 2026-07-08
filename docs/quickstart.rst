Quickstart
==========

Minimal Vala Application
------------------------

This creates a GTK application with one rotating cube.

.. code-block:: vala

   using Gtk;
   using GSceneGraph;

   public class App : Gtk.Application {
       public App () {
           Object (application_id: "dev.example.GSceneGraphQuickstart");
       }

       protected override void activate () {
           var view = new GLSceneView ();

           view.scene.camera.set_position_xyz (0.0f, 1.5f, 5.0f);
           view.scene.camera.look_at_xyz (0.0f, 0.0f, 0.0f);

           var light = new LightNode (LightKind.DIRECTIONAL, "key");
           light.set_rotation_xyz (-0.75f, -0.4f, 0.0f);
           view.scene.root.add_child (light);

           var cube = new MeshNode (MeshPrimitives.cube (1.4f), "cube");
           cube.material.set_albedo_rgb255 (39, 119, 171);
           view.scene.root.add_child (cube);

           view.scene.timeline.add (
               new Tween (cube, TweenProperty.ROTATION_Y, 0.0, Math.PI * 2.0, 4.0, true, false)
           );

           var window = new Gtk.ApplicationWindow (this);
           window.title = "GSceneGraph Quickstart";
           window.default_width = 800;
           window.default_height = 520;
           window.child = view;
           window.present ();
       }
   }

   public int main (string[] args) {
       return new App ().run (args);
   }

Scene Setup Checklist
---------------------

Most scenes follow this order:

1. Create ``GLSceneView``.
2. Set background and ambient light.
3. Position the camera or enable a camera control mode.
4. Add at least one light.
5. Add meshes, imported models, or groups.
6. Add tweens or connect to ``view.frame`` for per-frame behavior.
7. Present the view inside a GTK window.

SQGI Quickstart
---------------

Run the first Squirrel example:

.. code-block:: powershell

   .\scripts\run-sqgi-demo.cmd .\examples\sqgi\01-primitives.nut

The wrapper builds the local typelib, sets ``GI_TYPELIB_PATH``, adjusts
``PATH`` so the DLL can be loaded, and launches ``sqgi``.
