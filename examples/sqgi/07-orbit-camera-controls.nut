local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function material_rgb(node, r, g, b, shininess = 36.0) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(220, 230, 245, 1.0)
    node.material.shininess = shininess
}

function add_lights(scene) {
    local sun = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "sun")
    sun.set_rotation_xyz(-0.85, -0.45, 0.0)
    sun.set_color_rgb255(255, 242, 218, 1.0)
    sun.intensity = 1.15
    scene.root.add_child(sun)

    local rim = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "rim")
    rim.set_position_xyz(-4.0, 3.0, 4.5)
    rim.set_color_rgb255(102, 168, 255, 1.0)
    rim.intensity = 2.8
    rim.range = 10.0
    scene.root.add_child(rim)
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.orbit_camera_controls", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(11, 13, 19, 1.0)
    scene.set_ambient_light_rgba(0.08, 0.09, 0.12, 1.0)
    add_lights(scene)

    scene.camera.set_position_xyz(6.0, 3.4, 7.0)
    scene.camera.look_at_xyz(0.0, 0.0, 0.0)
    view.orbit_rotate_sensitivity = 0.005
    view.orbit_zoom_sensitivity = 0.11
    view.orbit_min_distance = 2.0
    view.orbit_max_distance = 26.0
    view.use_orbit_camera(0.0, 0.0, 0.0, 8.5)

    local ground = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(12.0, 12.0), "ground")
    ground.set_position_xyz(0.0, -1.0, 0.0)
    ground.material.set_albedo_rgb255(31, 36, 45, 1.0)
    ground.material.set_specular_rgba(0.04, 0.04, 0.05, 1.0)
    scene.root.add_child(ground)

    local focus = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.75, 24, 36), "orbit-focus")
    material_rgb(focus, 236, 96, 86, 48.0)
    scene.root.add_child(focus)

    local ring = GSceneGraph.GroupNode.new("rotating-reference-ring")
    scene.root.add_child(ring)

    for (local i = 0; i < 12; i = i + 1) {
        local angle = i * 0.523599
        local marker = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.42), "marker-" + i)
        marker.set_position_xyz(3.0 * cos(angle), -0.55, 3.0 * sin(angle))
        marker.set_rotation_xyz(0.2, angle, 0.0)
        marker.set_scale_xyz(1.0, 0.45 + 0.04 * i, 1.0)
        material_rgb(marker, 74 + i * 11, 128 + i * 4, 212 - i * 8, 32.0)
        ring.add_child(marker)
    }

    local mast = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.08, 3.0, 20), "vertical-reference")
    mast.set_position_xyz(0.0, 0.5, 0.0)
    material_rgb(mast, 230, 230, 238, 16.0)
    scene.root.add_child(mast)

    scene.timeline.add(GSceneGraph.Tween.new(ring, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 12.0, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(focus, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 3.0, true, false))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Camera Controls: Orbit"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
