using Gtk;
using GSceneGraph;

public class MinimalApp : Gtk.Application {
    public MinimalApp () {
        Object (application_id: "dev.gscenegraph.Minimal");
    }

    protected override void activate () {
        var view = new GLSceneView ();
        view.scene.camera.set_position_xyz (0.0f, 1.5f, 5.0f);
        view.scene.camera.set_rotation_xyz (-0.18f, 0.0f, 0.0f);

        var light = new LightNode (LightKind.DIRECTIONAL);
        light.set_rotation_xyz (-0.75f, -0.4f, 0.0f);
        view.scene.root.add_child (light);

        var cube = new MeshNode (MeshPrimitives.cube (1.4f), "cube");
        cube.material.set_albedo_rgb255 (39, 119, 171);
        view.scene.root.add_child (cube);
        view.scene.timeline.add (new Tween (cube, TweenProperty.ROTATION_Y, 0.0, Math.PI * 2.0, 4.0, true, false));

        var window = new Gtk.ApplicationWindow (this);
        window.title = "GSceneGraph Minimal";
        window.default_width = 640;
        window.default_height = 420;
        window.child = view;
        window.present ();
    }
}

public int main (string[] args) {
    return new MinimalApp ().run (args);
}
