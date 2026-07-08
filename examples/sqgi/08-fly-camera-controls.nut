local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function material_rgb(node, r, g, b, shininess = 30.0) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(210, 220, 235, 1.0)
    node.material.shininess = shininess
}

function add_light(scene, name, x, y, z, r, g, b, intensity) {
    local light = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, name)
    light.set_position_xyz(x, y, z)
    light.set_color_rgb255(r, g, b, 1.0)
    light.intensity = intensity
    light.range = 8.0
    scene.root.add_child(light)
    return light
}

function add_marker(scene, name, x, y, z, r, g, b) {
    local marker = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.65), name)
    marker.set_position_xyz(x, y, z)
    marker.set_scale_xyz(1.0, 1.0 + y * 0.25, 1.0)
    material_rgb(marker, r, g, b, 42.0)
    scene.root.add_child(marker)
    return marker
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.fly_camera_controls", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(8, 10, 15, 1.0)
    scene.set_ambient_light_rgba(0.07, 0.08, 0.10, 1.0)

    scene.camera.set_position_xyz(0.0, 1.35, 8.0)
    scene.camera.look_at_xyz(0.0, 0.8, 0.0)
    view.fly_move_speed = 5.0
    view.fly_boost_multiplier = 3.0
    view.fly_scroll_speed = 1.2
    view.use_fly_camera(5.0, 0.0035)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.7, -0.35, 0.0)
    key.set_color_rgb255(255, 236, 210, 1.0)
    key.intensity = 0.8
    scene.root.add_child(key)

    add_light(scene, "blue-beacon", -3.0, 2.2, 2.5, 88, 150, 255, 2.2)
    add_light(scene, "red-beacon", 3.0, 2.2, -5.5, 255, 92, 80, 2.2)

    local ground = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(10.0, 24.0), "ground")
    ground.set_position_xyz(0.0, -0.85, -3.5)
    ground.material.set_albedo_rgb255(30, 35, 43, 1.0)
    ground.material.set_specular_rgba(0.035, 0.035, 0.04, 1.0)
    scene.root.add_child(ground)

    for (local i = 0; i < 9; i = i + 1) {
        local z = 4.0 - i * 2.0
        local left = add_marker(scene, "left-pylon-" + i, -2.8, 0.0, z, 56 + i * 12, 114, 186)
        local right = add_marker(scene, "right-pylon-" + i, 2.8, 0.0, z, 186, 96 + i * 10, 72)
        left.set_scale_xyz(0.55, 2.3, 0.55)
        right.set_scale_xyz(0.55, 2.3, 0.55)

        local top = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.5), "top-marker-" + i)
        top.set_position_xyz(0.0, 2.1, z)
        top.set_scale_xyz(4.6, 0.18, 0.18)
        material_rgb(top, 214, 220, 232, 18.0)
        scene.root.add_child(top)
    }

    for (local j = 0; j < 5; j = j + 1) {
        local spinner = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.75), "spinner-" + j)
        spinner.set_position_xyz(-1.6 + j * 0.8, 0.2 + j * 0.12, -1.5 - j * 2.4)
        material_rgb(spinner, 72, 170 + j * 12, 132 + j * 10, 48.0)
        scene.root.add_child(spinner)
        scene.timeline.add(GSceneGraph.Tween.new(spinner, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 2.4 + j * 0.25, true, false))
        scene.timeline.add(GSceneGraph.Tween.new(spinner, GSceneGraph.TweenProperty.rotation_x, 0.0, 6.28318, 3.4 + j * 0.25, true, false))
    }

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Camera Controls: Fly"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
