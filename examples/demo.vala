using Gtk;
using GSceneGraph;

public class DemoApp : Gtk.Application {
    public DemoApp () {
        Object (application_id: "dev.gscenegraph.Demo");
    }

    protected override void activate () {
        var view = new GLSceneView ();
        view.hexpand = true;
        view.vexpand = true;

        build_scene (view);

        var window = new Gtk.ApplicationWindow (this);
        window.title = "GSceneGraph 3D Demo";
        window.default_width = 1000;
        window.default_height = 700;
        window.child = view;
        window.present ();
    }

    private void build_scene (GLSceneView view) {
        view.scene.background = Color.rgb255 (16, 18, 24);
        view.scene.ambient_light = Color.rgba (0.10f, 0.11f, 0.14f, 1.0f);

        view.scene.camera.position = Vec3 (0.0f, 2.1f, 7.2f);
        view.scene.camera.rotation = Vec3 (-0.18f, 0.0f, 0.0f);
        view.scene.camera.fov_y = (float) (Math.PI / 3.4);

        var key_light = new LightNode (LightKind.DIRECTIONAL, "key-light");
        key_light.rotation = Vec3 (-0.85f, -0.55f, 0.0f);
        key_light.color = Color.rgb255 (255, 246, 222);
        key_light.intensity = 1.35f;
        view.scene.root.add_child (key_light);

        var fill_light = new LightNode (LightKind.POINT, "fill-light");
        fill_light.position = Vec3 (-3.0f, 2.6f, 3.0f);
        fill_light.color = Color.rgb255 (126, 180, 255);
        fill_light.intensity = 2.4f;
        fill_light.range = 9.0f;
        view.scene.root.add_child (fill_light);

        var floor = new MeshNode (MeshPrimitives.plane (10.0f, 10.0f), "floor");
        floor.position = Vec3 (0.0f, -1.05f, 0.0f);
        floor.material.albedo = Color.rgb255 (42, 47, 56);
        floor.material.specular = Color.rgba (0.08f, 0.08f, 0.08f, 1.0f);
        view.scene.root.add_child (floor);

        var cube = new MeshNode (MeshPrimitives.cube (1.7f), "cube");
        cube.position = Vec3 (-1.6f, 0.0f, 0.0f);
        cube.rotation = Vec3 (0.28f, 0.55f, 0.0f);
        cube.material.albedo = Color.rgb255 (39, 119, 171);
        cube.material.specular = Color.rgb255 (180, 214, 235);
        cube.material.shininess = 48.0f;
        view.scene.root.add_child (cube);

        var sphere = new MeshNode (MeshPrimitives.sphere (0.95f, 28, 40), "sphere");
        sphere.position = Vec3 (1.45f, -0.05f, 0.2f);
        sphere.material.albedo = Color.rgb255 (231, 92, 78);
        sphere.material.specular = Color.rgb255 (255, 220, 210);
        sphere.material.shininess = 64.0f;
        view.scene.root.add_child (sphere);

        var cylinder = new MeshNode (MeshPrimitives.cylinder (0.55f, 1.8f, 36), "cylinder");
        cylinder.position = Vec3 (0.0f, -0.15f, -1.65f);
        cylinder.material.albedo = Color.rgb255 (236, 180, 72);
        cylinder.material.specular = Color.rgb255 (255, 236, 175);
        cylinder.material.shininess = 32.0f;
        view.scene.root.add_child (cylinder);

        view.scene.timeline.add (new Tween (cube, TweenProperty.ROTATION_Y, 0.55, 0.55 + Math.PI * 2.0, 6.5, true, false));
        view.scene.timeline.add (new Tween (sphere, TweenProperty.POSITION_Y, -0.05, 0.45, 1.4, true, true));
        view.scene.timeline.add (new Tween (cylinder, TweenProperty.ROTATION_X, 0.0, Math.PI * 2.0, 5.0, true, false));
    }
}

public int main (string[] args) {
    var app = new DemoApp ();
    return app.run (args);
}
