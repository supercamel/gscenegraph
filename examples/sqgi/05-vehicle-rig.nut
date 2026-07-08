local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function set_material(node, r, g, b) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(210, 220, 235, 1.0)
    node.material.shininess = 36.0
}

function make_wheel(name, x, z) {
    local pivot = GSceneGraph.GroupNode.new(name + "-pivot")
    pivot.set_position_xyz(x, -0.55, z)

    local wheel = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.34, 0.26, 36), name)
    wheel.set_rotation_xyz(0.0, 0.0, 1.5708)
    wheel.material.set_albedo_rgb255(24, 26, 31, 1.0)
    wheel.material.set_specular_rgba(0.03, 0.03, 0.035, 1.0)
    pivot.add_child(wheel)
    return pivot
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.vehicle_rig", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(14, 16, 22, 1.0)
    scene.set_ambient_light_rgba(0.10, 0.11, 0.14, 1.0)
    scene.camera.set_position_xyz(0.0, 2.8, 8.0)
    scene.camera.set_rotation_xyz(-0.30, 0.0, 0.0)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.8, -0.4, 0.0)
    key.set_color_rgb255(255, 242, 220, 1.0)
    key.intensity = 1.2
    scene.root.add_child(key)

    local ground = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(14.0, 10.0), "ground")
    ground.set_position_xyz(0.0, -1.0, 0.0)
    ground.material.set_albedo_rgb255(35, 40, 48, 1.0)
    scene.root.add_child(ground)

    local car = GSceneGraph.GroupNode.new("translated-car-parent")
    scene.root.add_child(car)

    local chassis = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "chassis")
    chassis.set_scale_xyz(2.6, 0.55, 1.25)
    chassis.set_position_xyz(0.0, -0.25, 0.0)
    set_material(chassis, 42, 128, 184)
    car.add_child(chassis)

    local cabin = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "cabin")
    cabin.set_scale_xyz(1.15, 0.65, 1.0)
    cabin.set_position_xyz(-0.25, 0.35, 0.0)
    set_material(cabin, 76, 156, 212)
    car.add_child(cabin)

    local front_left = make_wheel("front-left-wheel", -0.95, -0.72)
    local front_right = make_wheel("front-right-wheel", -0.95, 0.72)
    local back_left = make_wheel("back-left-wheel", 0.95, -0.72)
    local back_right = make_wheel("back-right-wheel", 0.95, 0.72)

    car.add_child(front_left)
    car.add_child(front_right)
    car.add_child(back_left)
    car.add_child(back_right)

    local headlight_left = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "left-headlight")
    headlight_left.set_position_xyz(-1.45, -0.05, -0.35)
    headlight_left.set_color_rgb255(255, 236, 180, 1.0)
    headlight_left.intensity = 1.8
    headlight_left.range = 4.0
    car.add_child(headlight_left)

    local headlight_right = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "right-headlight")
    headlight_right.set_position_xyz(-1.45, -0.05, 0.35)
    headlight_right.set_color_rgb255(255, 236, 180, 1.0)
    headlight_right.intensity = 1.8
    headlight_right.range = 4.0
    car.add_child(headlight_right)

    scene.timeline.add(GSceneGraph.Tween.new(car, GSceneGraph.TweenProperty.position_x, -2.2, 2.2, 4.0, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(car, GSceneGraph.TweenProperty.rotation_y, -0.18, 0.18, 2.0, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(front_left, GSceneGraph.TweenProperty.rotation_z, 0.0, 18.8495, 1.2, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(front_right, GSceneGraph.TweenProperty.rotation_z, 0.0, 18.8495, 1.2, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(back_left, GSceneGraph.TweenProperty.rotation_z, 0.0, 18.8495, 1.2, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(back_right, GSceneGraph.TweenProperty.rotation_z, 0.0, 18.8495, 1.2, true, false))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Hierarchy: Vehicle Rig"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
