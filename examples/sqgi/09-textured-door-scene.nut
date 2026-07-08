local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function set_texture_from_asset(material, name) {
    local paths = [
        "examples/assets/textures/" + name,
        "assets/textures/" + name,
        "../assets/textures/" + name
    ]

    for (local i = 0; i < paths.len(); i = i + 1) {
        try {
            material.set_texture_from_file(paths[i])
            return paths[i]
        } catch (err) {
        }
    }

    material.set_texture_from_file(paths[0])
    return paths[0]
}

function textured(node, texture_name, u, v, r = 255, g = 255, b = 255) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgba(0.08, 0.08, 0.08, 1.0)
    node.material.shininess = 18.0
    set_texture_from_asset(node.material, texture_name)
    node.material.set_texture_uv_scale(u, v)
}

function add_wall(scene, name, x, y, z, sx, sy, sz, yaw, brick_texture) {
    local wall = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), name)
    wall.set_position_xyz(x, y, z)
    wall.set_scale_xyz(sx, sy, sz)
    wall.set_rotation_xyz(0.0, yaw, 0.0)
    textured(wall, brick_texture, sx * 1.2, sy * 0.9, 238, 238, 238)
    scene.root.add_child(wall)
    return wall
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.textured_door_scene", 0)

app.connect("activate", function() {
    local grass_texture = "grass004-color.jpg"
    local brick_texture = "bricks031-color.jpg"
    local wood_texture = "wood026-color.jpg"

    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(126, 152, 184, 1.0)
    scene.set_ambient_light_rgba(0.16, 0.17, 0.18, 1.0)
    scene.camera.set_position_xyz(5.4, 3.0, 7.5)
    scene.camera.look_at_xyz(0.0, 0.6, 0.0)
    view.use_orbit_camera(0.0, 0.7, 0.0, 9.0)

    local sun = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "sun")
    sun.set_rotation_xyz(-0.75, -0.45, 0.0)
    sun.set_color_rgb255(255, 242, 216, 1.0)
    sun.intensity = 1.25
    scene.root.add_child(sun)

    local porch_light = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "porch-light")
    porch_light.set_position_xyz(0.0, 2.0, 1.6)
    porch_light.set_color_rgb255(255, 206, 130, 1.0)
    porch_light.intensity = 1.6
    porch_light.range = 5.5
    scene.root.add_child(porch_light)

    local ground = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(14.0, 14.0), "grass-ground")
    ground.set_position_xyz(0.0, -0.05, 0.0)
    textured(ground, grass_texture, 9.0, 9.0, 220, 235, 220)
    scene.root.add_child(ground)

    add_wall(scene, "back-wall-left", -1.75, 1.0, -1.0, 2.5, 2.1, 0.18, 0.0, brick_texture)
    add_wall(scene, "back-wall-right", 1.75, 1.0, -1.0, 2.5, 2.1, 0.18, 0.0, brick_texture)
    add_wall(scene, "left-return-wall", -3.1, 1.0, 0.95, 0.18, 2.1, 3.9, 0.0, brick_texture)
    add_wall(scene, "right-return-wall", 3.1, 1.0, 0.95, 0.18, 2.1, 3.9, 0.0, brick_texture)

    local lintel = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "door-lintel")
    lintel.set_position_xyz(0.0, 2.35, -0.98)
    lintel.set_scale_xyz(1.5, 0.35, 0.2)
    textured(lintel, brick_texture, 1.6, 0.35, 238, 238, 238)
    scene.root.add_child(lintel)

    local threshold = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "stone-threshold")
    threshold.set_position_xyz(0.0, 0.08, 0.3)
    threshold.set_scale_xyz(1.7, 0.18, 0.75)
    threshold.material.set_albedo_rgb255(118, 124, 132, 1.0)
    threshold.material.set_specular_rgba(0.12, 0.12, 0.13, 1.0)
    scene.root.add_child(threshold)

    local hinge = GSceneGraph.GroupNode.new("door-hinge-pivot")
    hinge.set_position_xyz(-0.72, 1.05, -0.78)
    scene.root.add_child(hinge)

    local door = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), "opening-wood-door")
    door.set_position_xyz(0.72, 0.0, 0.0)
    door.set_scale_xyz(1.38, 1.9, 0.16)
    textured(door, wood_texture, 1.0, 1.4, 235, 220, 198)
    hinge.add_child(door)

    local knob = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.08, 12, 16), "door-knob")
    knob.set_position_xyz(1.22, 0.05, 0.14)
    knob.material.set_albedo_rgb255(220, 184, 86, 1.0)
    knob.material.set_specular_rgb255(255, 236, 170, 1.0)
    knob.material.shininess = 72.0
    hinge.add_child(knob)

    local path = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(2.2, 4.5), "flat-walkway")
    path.set_position_xyz(0.0, -0.035, 2.7)
    path.material.set_albedo_rgb255(104, 108, 112, 1.0)
    path.material.set_specular_rgba(0.04, 0.04, 0.04, 1.0)
    scene.root.add_child(path)

    scene.timeline.add(GSceneGraph.Tween.new(hinge, GSceneGraph.TweenProperty.rotation_y, 0.0, -1.35, 2.2, true, true))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Textures: Grass, Brick Walls, Opening Door"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
