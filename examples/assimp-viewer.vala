using Gtk;
using GSceneGraph;

public class AssimpViewerApp : Gtk.Application {
    private string? model_path;

    public AssimpViewerApp (string? model_path) {
        Object (application_id: "dev.gscenegraph.AssimpViewer");
        this.model_path = model_path;
    }

    protected override void activate () {
        var view = new GLSceneView ();
        view.hexpand = true;
        view.vexpand = true;
        build_scene (view);

        var window = new Gtk.ApplicationWindow (this);
        window.title = "GSceneGraph Assimp Viewer";
        window.default_width = 1100;
        window.default_height = 760;
        window.child = view;
        window.present ();
    }

    private void build_scene (GLSceneView view) {
        view.scene.set_background_rgb255 (14, 15, 20);
        view.scene.set_ambient_light_rgba (0.12f, 0.12f, 0.15f);
        view.scene.camera.set_position_xyz (0.0f, 1.8f, 7.5f);
        view.scene.camera.set_rotation_xyz (-0.18f, 0.0f, 0.0f);

        var key = new LightNode (LightKind.DIRECTIONAL, "key");
        key.set_rotation_xyz (-0.75f, -0.45f, 0.0f);
        key.set_color_rgb255 (255, 244, 220);
        key.intensity = 1.4f;
        view.scene.root.add_child (key);

        var fill = new LightNode (LightKind.POINT, "fill");
        fill.set_position_xyz (-3.0f, 2.0f, 4.0f);
        fill.set_color_rgb255 (120, 170, 255);
        fill.intensity = 2.0f;
        fill.range = 10.0f;
        view.scene.root.add_child (fill);

        GSceneGraph.Node model;
        if (model_path != null && AssimpLoader.is_available ()) {
            try {
                model = AssimpLoader.load ((!) model_path);
            } catch (Error error) {
                warning ("Unable to load model '%s': %s", (!) model_path, error.message);
                model = fallback_model ();
            }
        } else {
            model = fallback_model ();
        }

        model.set_position_xyz (0.0f, 0.0f, 0.0f);
        view.scene.root.add_child (model);
        view.scene.timeline.add (new Tween (model, TweenProperty.ROTATION_Y, 0.0, Math.PI * 2.0, 12.0, true, false));
    }

    private GSceneGraph.Node fallback_model () {
        var group = new GroupNode ("fallback-model");
        var cube = new MeshNode (MeshPrimitives.cube (1.7f), "fallback-cube");
        cube.material.set_albedo_rgb255 (74, 145, 214);
        cube.material.set_specular_rgb255 (220, 235, 255);
        cube.material.shininess = 48.0f;
        group.add_child (cube);
        return group;
    }
}

public int main (string[] args) {
    string? model_path = args.length > 1 ? args[1] : null;
    return new AssimpViewerApp (model_path).run (args);
}
