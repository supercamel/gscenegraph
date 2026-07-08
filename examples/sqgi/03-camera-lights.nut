local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function point_light(name, x, y, z, r, g, b) {
    local light = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, name)
    light.set_position_xyz(x, y, z)
    light.set_color_rgb255(r, g, b, 1.0)
    light.intensity = 3.2
    light.range = 6.0
    return light
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.camera_lights", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(12, 13, 18, 1.0)
    scene.set_ambient_light_rgba(0.06, 0.07, 0.09, 1.0)
    scene.camera.set_position_xyz(0.0, 3.0, 9.0)
    scene.camera.set_rotation_xyz(-0.32, 0.0, 0.0)
    scene.camera.set_perspective(0.8267, 0.05, 300.0)

    local sun = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "sun")
    sun.set_rotation_xyz(-0.9, -0.55, 0.0)
    sun.set_color_rgb255(255, 238, 205, 1.0)
    sun.intensity = 0.9
    scene.root.add_child(sun)

    local red = point_light("red", -3.0, 1.2, 2.5, 255, 84, 72)
    local blue = point_light("blue", 3.0, 1.2, 2.5, 84, 142, 255)
    scene.root.add_child(red)
    scene.root.add_child(blue)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(12.0, 12.0), "floor")
    floor.set_position_xyz(0.0, -1.1, 0.0)
    floor.material.set_albedo_rgb255(32, 36, 44, 1.0)
    scene.root.add_child(floor)

    for (local i = 0; i < 7; i = i + 1) {
        local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.85), "cube-" + i)
        cube.set_position_xyz(-3.0 + i, -0.45, 0.0)
        cube.set_rotation_xyz(0.2 * i, 0.35 * i, 0.0)
        cube.material.set_albedo_rgb255(60 + i * 20, 120, 190 - i * 12, 1.0)
        cube.material.shininess = 24.0 + i * 8.0
        scene.root.add_child(cube)
        scene.timeline.add(GSceneGraph.Tween.new(cube, GSceneGraph.TweenProperty.rotation_y, 0.35 * i, 0.35 * i + 6.28318, 5.0 + i * 0.35, true, false))
    }

    scene.timeline.add(GSceneGraph.Tween.new(red, GSceneGraph.TweenProperty.position_x, -3.0, 3.0, 3.0, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(blue, GSceneGraph.TweenProperty.position_x, 3.0, -3.0, 3.0, true, true))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI GSceneGraph Camera And Lights"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
