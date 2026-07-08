local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function add_light(scene) {
    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.8, -0.45, 0.0)
    key.set_color_rgb255(255, 244, 220, 1.0)
    key.intensity = 1.35
    scene.root.add_child(key)

    local fill = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "fill")
    fill.set_position_xyz(-3.0, 2.5, 3.5)
    fill.set_color_rgb255(125, 175, 255, 1.0)
    fill.intensity = 2.2
    fill.range = 9.0
    scene.root.add_child(fill)
}

function add_mesh(scene, node) {
    scene.root.add_child(node)
    return node
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.primitives", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(15, 17, 23, 1.0)
    scene.set_ambient_light_rgba(0.1, 0.11, 0.14, 1.0)
    scene.camera.set_position_xyz(0.0, 2.1, 7.2)
    scene.camera.set_rotation_xyz(-0.18, 0.0, 0.0)
    add_light(scene)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(10.0, 10.0), "floor")
    floor.set_position_xyz(0.0, -1.05, 0.0)
    floor.material.set_albedo_rgb255(42, 47, 56, 1.0)
    floor.material.set_specular_rgba(0.05, 0.05, 0.06, 1.0)
    add_mesh(scene, floor)

    local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.7), "sqgi-cube")
    cube.set_position_xyz(-1.6, 0.0, 0.0)
    cube.set_rotation_xyz(0.28, 0.55, 0.0)
    cube.material.set_albedo_rgb255(39, 119, 171, 1.0)
    cube.material.set_specular_rgb255(180, 214, 235, 1.0)
    cube.material.shininess = 48.0
    add_mesh(scene, cube)

    local sphere = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.95, 28, 40), "sqgi-sphere")
    sphere.set_position_xyz(1.45, -0.05, 0.2)
    sphere.material.set_albedo_rgb255(231, 92, 78, 1.0)
    sphere.material.set_specular_rgb255(255, 220, 210, 1.0)
    sphere.material.shininess = 64.0
    add_mesh(scene, sphere)

    local cylinder = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.55, 1.8, 36), "sqgi-cylinder")
    cylinder.set_position_xyz(0.0, -0.15, -1.65)
    cylinder.material.set_albedo_rgb255(236, 180, 72, 1.0)
    add_mesh(scene, cylinder)

    scene.timeline.add(GSceneGraph.Tween.new(cube, GSceneGraph.TweenProperty.rotation_y, 0.55, 6.83318, 6.5, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(sphere, GSceneGraph.TweenProperty.position_y, -0.05, 0.45, 1.4, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(cylinder, GSceneGraph.TweenProperty.rotation_x, 0.0, 6.28318, 5.0, true, false))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI GSceneGraph Primitives"
    win.set_default_size(1000, 700)
    win.set_child(view)
    win.present()
})

app.run(0, null)
