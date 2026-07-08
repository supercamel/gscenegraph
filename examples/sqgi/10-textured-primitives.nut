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

function apply_texture(node, texture_name, u, v, r = 255, g = 255, b = 255) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(190, 198, 210, 1.0)
    node.material.shininess = 26.0
    set_texture_from_asset(node.material, texture_name)
    node.material.set_texture_uv_scale(u, v)
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.textured_primitives", 0)

app.connect("activate", function() {
    local grass_texture = "grass004-color.jpg"
    local brick_texture = "bricks031-color.jpg"
    local wood_texture = "wood026-color.jpg"

    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(12, 15, 22, 1.0)
    scene.set_ambient_light_rgba(0.10, 0.11, 0.14, 1.0)
    scene.camera.set_position_xyz(0.0, 3.0, 8.5)
    scene.camera.look_at_xyz(0.0, 0.3, 0.0)
    view.use_orbit_camera(0.0, 0.4, 0.0, 8.5)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.8, -0.45, 0.0)
    key.set_color_rgb255(255, 238, 212, 1.0)
    key.intensity = 1.25
    scene.root.add_child(key)

    local fill = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "fill")
    fill.set_position_xyz(-3.5, 2.2, 3.5)
    fill.set_color_rgb255(104, 164, 255, 1.0)
    fill.intensity = 2.4
    fill.range = 8.0
    scene.root.add_child(fill)

    local ground = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(10.0, 7.0), "tiled-grass-plane")
    ground.set_position_xyz(0.0, -0.85, 0.0)
    apply_texture(ground, grass_texture, 7.0, 5.0, 220, 238, 220)
    scene.root.add_child(ground)

    local brick_cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.35), "brick-textured-cube")
    brick_cube.set_position_xyz(-2.6, 0.0, 0.0)
    apply_texture(brick_cube, brick_texture, 1.5, 1.5, 240, 240, 240)
    scene.root.add_child(brick_cube)

    local wood_cylinder = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.62, 1.7, 48), "wood-textured-cylinder")
    wood_cylinder.set_position_xyz(0.0, 0.0, 0.0)
    apply_texture(wood_cylinder, wood_texture, 1.3, 1.0, 232, 218, 196)
    scene.root.add_child(wood_cylinder)

    local grass_sphere = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.8, 28, 36), "grass-textured-sphere")
    grass_sphere.set_position_xyz(2.6, 0.0, 0.0)
    apply_texture(grass_sphere, grass_texture, 2.0, 1.0, 210, 235, 210)
    scene.root.add_child(grass_sphere)

    scene.timeline.add(GSceneGraph.Tween.new(brick_cube, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 5.0, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(wood_cylinder, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 4.0, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(grass_sphere, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 6.0, true, false))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Textures: Primitive Gallery"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
