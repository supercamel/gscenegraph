local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function material(node, r, g, b) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(225, 232, 245, 1.0)
    node.material.shininess = 42.0
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.selection_framing_gizmo", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    view.show_selection_bounds = true
    view.show_debug_bounds = true
    view.use_orbit_camera(0.0, 0.5, 0.0, 7.0)
    view.enable_transform_gizmo(GSceneGraph.TransformGizmoMode.translate)

    scene.set_background_rgb255(12, 15, 22, 1.0)
    scene.set_ambient_light_rgba(0.09, 0.10, 0.13, 1.0)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.8, -0.45, 0.0)
    key.intensity = 1.3
    scene.root.add_child(key)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(8.0, 6.0), "floor")
    floor.set_position_xyz(0.0, -0.7, 0.0)
    floor.material.set_albedo_rgb255(36, 42, 50, 1.0)
    floor.material.set_specular_rgba(0.04, 0.04, 0.05, 1.0)
    scene.root.add_child(floor)

    local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "select-cube")
    cube.set_position_xyz(-2.0, 0.0, 0.0)
    cube.set_rotation_xyz(0.2, 0.45, 0.0)
    material(cube, 77, 145, 216)
    scene.root.add_child(cube)

    local sphere = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.62, 24, 32), "select-sphere")
    sphere.set_position_xyz(0.0, 0.0, 0.0)
    material(sphere, 230, 104, 92)
    scene.root.add_child(sphere)

    local cylinder = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.45, 1.35, 36), "select-cylinder")
    cylinder.set_position_xyz(2.0, 0.0, 0.0)
    material(cylinder, 112, 198, 135)
    scene.root.add_child(cylinder)

    view.connect("picked", function(hit) {
        print("selected " + hit.node.name + " bounds radius " + hit.node.get_visible_world_bounds().radius + "\n")
        view.frame_selected(1.8)
    })

    view.connect("pick-missed", function(ray, x, y) {
        print("selection cleared\n")
    })

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Selection, Bounds, Framing, Gizmo"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
