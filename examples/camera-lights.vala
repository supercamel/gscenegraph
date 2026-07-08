using Gtk;
using GSceneGraph;

public class CameraLightsApp : Gtk.Application {
    public CameraLightsApp () {
        Object (application_id: "dev.gscenegraph.CameraLights");
    }

    protected override void activate () {
        var view = new GLSceneView ();
        view.hexpand = true;
        view.vexpand = true;
        build_scene (view);

        var window = new Gtk.ApplicationWindow (this);
        window.title = "GSceneGraph Camera And Lights";
        window.default_width = 1100;
        window.default_height = 760;
        window.child = view;
        window.present ();
    }

    private void build_scene (GLSceneView view) {
        view.scene.set_background_rgb255 (12, 13, 18);
        view.scene.set_ambient_light_rgba (0.06f, 0.07f, 0.09f);
        view.scene.camera.set_position_xyz (0.0f, 3.0f, 9.0f);
        view.scene.camera.set_rotation_xyz (-0.32f, 0.0f, 0.0f);
        view.scene.camera.set_perspective ((float) (Math.PI / 3.8), 0.05f, 300.0f);

        var sun = new LightNode (LightKind.DIRECTIONAL, "sun");
        sun.set_rotation_xyz (-0.9f, -0.55f, 0.0f);
        sun.set_color_rgb255 (255, 238, 205);
        sun.intensity = 0.9f;
        view.scene.root.add_child (sun);

        var red = point_light ("red-point", -3.0f, 1.2f, 2.5f, 255, 84, 72);
        var blue = point_light ("blue-point", 3.0f, 1.2f, 2.5f, 84, 142, 255);
        view.scene.root.add_child (red);
        view.scene.root.add_child (blue);

        var floor = new MeshNode (MeshPrimitives.plane (12.0f, 12.0f), "floor");
        floor.set_position_xyz (0.0f, -1.1f, 0.0f);
        floor.material.set_albedo_rgb255 (32, 36, 44);
        floor.material.set_specular_rgba (0.04f, 0.04f, 0.05f);
        view.scene.root.add_child (floor);

        for (int i = 0; i < 7; i++) {
            var cube = new MeshNode (MeshPrimitives.cube (0.85f), "cube-%d".printf (i));
            cube.set_position_xyz (-3.0f + i, -0.45f, 0.0f);
            cube.set_rotation_xyz (0.2f * i, 0.35f * i, 0.0f);
            cube.material.set_albedo_rgb255 (60 + i * 20, 120, 190 - i * 12);
            cube.material.shininess = 24.0f + i * 8.0f;
            view.scene.root.add_child (cube);
            view.scene.timeline.add (new Tween (cube, TweenProperty.ROTATION_Y, cube.rotation.y, cube.rotation.y + Math.PI * 2.0, 5.0 + i * 0.35, true, false));
        }

        view.scene.timeline.add (new Tween (red, TweenProperty.POSITION_X, -3.0, 3.0, 3.0, true, true));
        view.scene.timeline.add (new Tween (blue, TweenProperty.POSITION_X, 3.0, -3.0, 3.0, true, true));
    }

    private LightNode point_light (string name, float x, float y, float z, int r, int g, int b) {
        var light = new LightNode (LightKind.POINT, name);
        light.set_position_xyz (x, y, z);
        light.set_color_rgb255 (r, g, b);
        light.intensity = 3.2f;
        light.range = 6.0f;
        return light;
    }
}

public int main (string[] args) {
    return new CameraLightsApp ().run (args);
}
