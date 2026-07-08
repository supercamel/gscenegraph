local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function material_rgb(node, r, g, b, shininess = 36.0) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(220, 230, 245, 1.0)
    node.material.shininess = shininess
}

function clear_highlight(node) {
    if (node != null) {
        node.material.set_emission_rgba(0.0, 0.0, 0.0, 1.0)
    }
}

function highlight(node) {
    node.material.set_emission_rgba(0.18, 0.24, 0.32, 1.0)
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.picking_demo", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene
    local selected = null
    local door_open = false

    scene.set_background_rgb255(12, 14, 20, 1.0)
    scene.set_ambient_light_rgba(0.08, 0.09, 0.12, 1.0)
    scene.camera.set_position_xyz(4.5, 2.8, 7.0)
    scene.camera.look_at_xyz(0.0, 0.6, 0.0)
    view.use_orbit_camera(0.0, 0.6, 0.0, 8.0)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.75, -0.45, 0.0)
    key.set_color_rgb255(255, 238, 210, 1.0)
    key.intensity = 1.2
    scene.root.add_child(key)

    local fill = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "fill")
    fill.set_position_xyz(-3.0, 2.5, 3.5)
    fill.set_color_rgb255(110, 168, 255, 1.0)
    fill.intensity = 2.1
    fill.range = 8.0
    scene.root.add_child(fill)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(9.0, 7.0), "floor")
    floor.set_position_xyz(0.0, -0.75, 0.0)
    floor.material.set_albedo_rgb255(34, 39, 48, 1.0)
    floor.material.set_specular_rgba(0.04, 0.04, 0.05, 1.0)
    scene.root.add_child(floor)

    local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "pick-cube")
    cube.set_position_xyz(-2.1, 0.0, 0.0)
    cube.set_rotation_xyz(0.2, 0.45, 0.0)
    material_rgb(cube, 72, 145, 214, 42.0)
    scene.root.add_child(cube)

    local sphere = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.62, 24, 32), "pick-sphere")
    sphere.set_position_xyz(0.0, 0.0, 0.0)
    material_rgb(sphere, 236, 112, 92, 54.0)
    scene.root.add_child(sphere)

    local cylinder = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.48, 1.25, 36), "pick-cylinder")
    cylinder.set_position_xyz(2.0, 0.0, 0.0)
    material_rgb(cylinder, 120, 196, 142, 34.0)
    scene.root.add_child(cylinder)

    local wall = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "door-wall")
    wall.set_position_xyz(0.0, 0.55, -1.95)
    wall.set_scale_xyz(4.6, 2.5, 0.18)
    material_rgb(wall, 92, 96, 108, 18.0)
    scene.root.add_child(wall)

    local hinge = GSceneGraph.GroupNode.new("door-hinge")
    hinge.set_position_xyz(-0.62, 0.4, -1.72)
    scene.root.add_child(hinge)

    local door = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "click-door")
    door.set_position_xyz(0.62, 0.0, 0.0)
    door.set_scale_xyz(1.2, 1.8, 0.14)
    material_rgb(door, 178, 118, 68, 26.0)
    hinge.add_child(door)

    local knob = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.08, 12, 16), "click-door-knob")
    knob.set_position_xyz(1.05, 0.0, 0.13)
    material_rgb(knob, 224, 184, 82, 72.0)
    hinge.add_child(knob)

    view.connect("picked", function(hit) {
        local node = hit.node
        clear_highlight(selected)
        selected = node
        highlight(node)
        print("picked " + node.name + " distance " + hit.distance + " triangle " + hit.triangle_index + "\n")

        if (node.name == "click-door" || node.name == "click-door-knob") {
            local from_angle = door_open ? -1.25 : 0.0
            local to_angle = door_open ? 0.0 : -1.25
            hinge.set_rotation_xyz(0.0, from_angle, 0.0)
            scene.timeline.add(GSceneGraph.Tween.new(hinge, GSceneGraph.TweenProperty.rotation_y, from_angle, to_angle, 0.45, false, false))
            door_open = !door_open
        }
    })

    view.connect("pick-missed", function(ray, x, y) {
        clear_highlight(selected)
        selected = null
        print("pick miss at " + x + ", " + y + "\n")
    })

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Picking: Click Meshes"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
