local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

local model_path = null
if (vargv.len() > 0) {
    model_path = vargv[0]
}

function fallback_model() {
    local group = GSceneGraph.GroupNode.new("fallback")
    local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.7), "fallback-cube")
    cube.material.set_albedo_rgb255(74, 145, 214, 1.0)
    cube.material.set_specular_rgb255(220, 235, 255, 1.0)
    cube.material.shininess = 48.0
    group.add_child(cube)
    return group
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.assimp", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(14, 15, 20, 1.0)
    scene.set_ambient_light_rgba(0.12, 0.12, 0.15, 1.0)
    scene.camera.set_position_xyz(0.0, 1.8, 7.5)
    scene.camera.set_rotation_xyz(-0.18, 0.0, 0.0)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.75, -0.45, 0.0)
    key.set_color_rgb255(255, 244, 220, 1.0)
    key.intensity = 1.4
    scene.root.add_child(key)

    local model = null
    if (model_path != null && GSceneGraph.AssimpLoader.is_available()) {
        try {
            model = GSceneGraph.AssimpLoader.load(model_path)
        } catch (e) {
            print("Assimp load failed: " + e + "\n")
            model = fallback_model()
        }
    } else {
        model = fallback_model()
    }

    scene.root.add_child(model)
    scene.timeline.add(GSceneGraph.Tween.new(model, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 12.0, true, false))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI GSceneGraph Assimp Viewer"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
