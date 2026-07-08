local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function load_model_asset(name) {
    local paths = [
        "examples/assets/models/" + name,
        "assets/models/" + name,
        "../assets/models/" + name
    ]

    local last_error = null
    for (local i = 0; i < paths.len(); i = i + 1) {
        try {
            return GSceneGraph.AssimpLoader.load_animated(paths[i])
        } catch (err) {
            last_error = err
        }
    }

    throw "Failed to load " + name + ": " + last_error
}

function fallback_model() {
    local model = GSceneGraph.AnimatedModelNode.new("fallback-model")
    local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "fallback-cube")
    cube.material.set_albedo_rgb255(75, 145, 215, 1.0)
    cube.material.set_specular_rgb255(220, 235, 255, 1.0)
    cube.material.shininess = 54.0
    model.add_child(cube)
    return model
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.assimp_animation", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene
    local paused_by_click = false

    scene.set_background_rgb255(13, 16, 23, 1.0)
    scene.set_ambient_light_rgba(0.12, 0.13, 0.16, 1.0)
    scene.camera.set_position_xyz(3.7, 2.2, 5.0)
    scene.camera.look_at_xyz(0.0, 0.55, 0.0)
    view.use_orbit_camera(0.0, 0.55, 0.0, 5.4)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.72, -0.55, 0.0)
    key.set_color_rgb255(255, 240, 218, 1.0)
    key.intensity = 1.35
    scene.root.add_child(key)

    local fill = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "fill")
    fill.set_position_xyz(-2.5, 2.1, 2.6)
    fill.set_color_rgb255(105, 165, 255, 1.0)
    fill.intensity = 1.7
    fill.range = 7.0
    scene.root.add_child(fill)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(6.0, 6.0), "matte-floor")
    floor.set_position_xyz(0.0, -0.04, 0.0)
    floor.material.set_albedo_rgb255(39, 44, 52, 1.0)
    floor.material.set_specular_rgba(0.03, 0.03, 0.035, 1.0)
    scene.root.add_child(floor)

    local model = null
    try {
        model = load_model_asset("BoxAnimated.glb")
    } catch (err) {
        print(err + "\n")
        model = fallback_model()
    }

    model.set_position_xyz(0.0, 0.62, 0.0)
    model.set_scale_xyz(1.55, 1.55, 1.55)
    scene.root.add_child(model)

    if (model.animation_count > 0) {
        local clip_name = model.get_animation_name(0)
        print("playing animation: " + clip_name + "\n")
        model.play_animation(0, true)
    } else {
        print("model has no imported animations\n")
        scene.timeline.add(GSceneGraph.Tween.new(model, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 3.5, true, false))
    }

    view.connect("picked", function(hit) {
        if (model.animation_count <= 0) {
            return
        }

        paused_by_click = !paused_by_click
        if (paused_by_click) {
            model.pause_animation()
            print("animation paused at " + model.animation_time + "s\n")
        } else {
            model.resume_animation()
            print("animation resumed\n")
        }
    })

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Assimp Animation"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
