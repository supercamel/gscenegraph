local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function material_rgb(node, r, g, b, shininess = 36.0) {
    node.material.set_albedo_rgb255(r, g, b, 1.0)
    node.material.set_specular_rgb255(220, 230, 245, 1.0)
    node.material.shininess = shininess
}

function add_lighting(scene) {
    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "key")
    key.set_rotation_xyz(-0.8, -0.45, 0.0)
    key.set_color_rgb255(255, 242, 218, 1.0)
    key.intensity = 1.25
    scene.root.add_child(key)

    local fill = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "fill")
    fill.set_position_xyz(-3.5, 2.5, 4.0)
    fill.set_color_rgb255(120, 170, 255, 1.0)
    fill.intensity = 2.0
    fill.range = 9.0
    scene.root.add_child(fill)
}

function add_joint_marker(parent, name, radius, r, g, b) {
    local joint = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(radius, 18, 24), name)
    joint.material.set_albedo_rgb255(r, g, b, 1.0)
    joint.material.set_specular_rgb255(255, 255, 255, 1.0)
    joint.material.shininess = 64.0
    parent.add_child(joint)
    return joint
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.articulated_arm", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(13, 15, 20, 1.0)
    scene.set_ambient_light_rgba(0.09, 0.10, 0.13, 1.0)
    scene.camera.set_position_xyz(0.0, 2.8, 8.5)
    scene.camera.set_rotation_xyz(-0.28, 0.0, 0.0)
    add_lighting(scene)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(10.0, 10.0), "floor")
    floor.set_position_xyz(0.0, -1.35, 0.0)
    floor.material.set_albedo_rgb255(35, 39, 48, 1.0)
    floor.material.set_specular_rgba(0.04, 0.04, 0.05, 1.0)
    scene.root.add_child(floor)

    local rig = GSceneGraph.GroupNode.new("whole-arm-rig")
    rig.set_position_xyz(0.0, 0.15, 0.0)
    scene.root.add_child(rig)

    local base_node = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.75, 0.35, 48), "base")
    base_node.set_position_xyz(0.0, -1.15, 0.0)
    material_rgb(base_node, 54, 62, 75, 18.0)
    rig.add_child(base_node)

    local shoulder = GSceneGraph.GroupNode.new("shoulder-pivot")
    shoulder.set_position_xyz(0.0, -0.9, 0.0)
    rig.add_child(shoulder)
    add_joint_marker(shoulder, "shoulder-joint", 0.34, 232, 96, 82)

    local upper = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.20, 1.75, 32), "upper-arm")
    upper.set_position_xyz(0.0, 0.88, 0.0)
    upper.set_rotation_xyz(0.0, 0.0, 0.0)
    material_rgb(upper, 74, 145, 214, 48.0)
    shoulder.add_child(upper)

    local elbow = GSceneGraph.GroupNode.new("elbow-pivot")
    elbow.set_position_xyz(0.0, 1.75, 0.0)
    shoulder.add_child(elbow)
    add_joint_marker(elbow, "elbow-joint", 0.28, 236, 180, 72)

    local forearm = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cylinder(0.16, 1.35, 32), "forearm")
    forearm.set_position_xyz(0.0, 0.68, 0.0)
    material_rgb(forearm, 136, 205, 156, 44.0)
    elbow.add_child(forearm)

    local wrist = GSceneGraph.GroupNode.new("wrist-pivot")
    wrist.set_position_xyz(0.0, 1.35, 0.0)
    elbow.add_child(wrist)
    add_joint_marker(wrist, "wrist-joint", 0.20, 230, 230, 238)

    local gripper_left = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.30), "left-gripper")
    gripper_left.set_position_xyz(-0.22, 0.30, 0.0)
    gripper_left.set_scale_xyz(0.45, 1.20, 0.28)
    material_rgb(gripper_left, 230, 230, 238, 22.0)
    wrist.add_child(gripper_left)

    local gripper_right = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.30), "right-gripper")
    gripper_right.set_position_xyz(0.22, 0.30, 0.0)
    gripper_right.set_scale_xyz(0.45, 1.20, 0.28)
    material_rgb(gripper_right, 230, 230, 238, 22.0)
    wrist.add_child(gripper_right)

    scene.timeline.add(GSceneGraph.Tween.new(rig, GSceneGraph.TweenProperty.position_x, -1.1, 1.1, 3.2, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(rig, GSceneGraph.TweenProperty.rotation_y, -0.35, 0.35, 4.0, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(shoulder, GSceneGraph.TweenProperty.rotation_z, -0.95, 0.65, 2.4, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(elbow, GSceneGraph.TweenProperty.rotation_z, 0.25, 1.75, 1.8, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(wrist, GSceneGraph.TweenProperty.rotation_y, -1.2, 1.2, 1.2, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(gripper_left, GSceneGraph.TweenProperty.position_x, -0.34, -0.18, 0.7, true, true))
    scene.timeline.add(GSceneGraph.Tween.new(gripper_right, GSceneGraph.TweenProperty.position_x, 0.34, 0.18, 0.7, true, true))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Hierarchy: Articulated Arm"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
