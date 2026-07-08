local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

function model_path(name) {
    local resolver = GSceneGraph.AssetResolver.with_default_roots()
    local path = resolver.resolve_model(name)
    if (path == null) {
        throw "model asset not found: " + name
    }
    return path
}

function fallback_grid() {
    local group = GSceneGraph.GroupNode.new("fallback-metal-roughness")
    for (local x = 0; x < 5; x = x + 1) {
        for (local y = 0; y < 5; y = y + 1) {
            local sphere = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.22, 20, 28), "fallback-sphere")
            sphere.set_position_xyz((x - 2) * 0.62, y * 0.5 + 0.25, 0.0)
            sphere.material.set_albedo_rgb255(180, 185, 192, 1.0)
            sphere.material.set_specular_rgb255(235, 238, 244, 1.0)
            sphere.material.metallic = x / 4.0
            sphere.material.roughness = y / 4.0
            sphere.material.shininess = 18.0 + (1.0 - sphere.material.roughness) * 72.0
            group.add_child(sphere)
        }
    }
    return group
}

function load_spheres() {
    if (!GSceneGraph.AssimpLoader.is_available()) {
        print("Assimp is not available; using fallback material grid\n")
        return fallback_grid()
    }

    try {
        local model = GSceneGraph.AssimpLoader.load(model_path("MetalRoughSpheresNoTextures/glTF/MetalRoughSpheresNoTextures.gltf"))
        model.name = "MetalRoughSpheresNoTextures"
        return model
    } catch (err) {
        print("failed to load MetalRoughSpheresNoTextures: " + err + "\n")
        return fallback_grid()
    }
}

function collect_meshes(node, out) {
    try {
        local material = node.material
        out.append(node)
    } catch (err) {
    }

    for (local i = 0; i < node.child_count; i = i + 1) {
        collect_meshes(node.get_child(i), out)
    }
}

function print_material(node) {
    local material = node.material
    print(
        node.name +
        " metallic=" + material.metallic +
        " roughness=" + material.roughness +
        " shininess=" + material.shininess +
        "\n"
    )
}

function place_node(node, x, y, z, scale) {
    node.set_scale_xyz(scale, scale, scale)
    node.set_position_xyz(x, y, z)
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.assimp_metal_roughness", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    view.show_selection_bounds = true

    scene.set_background_rgb255(10, 12, 17, 1.0)
    scene.set_ambient_light_rgba(0.055, 0.06, 0.075, 1.0)
    scene.camera.set_position_xyz(3.5, 2.7, 5.0)
    scene.camera.look_at_xyz(0.0, 1.0, 0.0)
    view.use_orbit_camera(0.0, 1.0, 0.0, 5.4)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "hard-key")
    key.set_rotation_xyz(-0.62, -0.34, 0.0)
    key.set_color_rgb255(255, 247, 230, 1.0)
    key.intensity = 1.75
    scene.root.add_child(key)

    local rim = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "rim")
    rim.set_position_xyz(2.6, 2.6, 2.7)
    rim.set_color_rgb255(110, 170, 255, 1.0)
    rim.intensity = 2.4
    rim.range = 7.5
    scene.root.add_child(rim)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(5.6, 4.6), "dark-floor")
    floor.set_position_xyz(0.0, -0.02, 0.0)
    floor.material.set_albedo_rgb255(28, 31, 38, 1.0)
    floor.material.set_specular_rgba(0.08, 0.08, 0.09, 1.0)
    floor.material.roughness = 0.82
    scene.root.add_child(floor)

    local model = load_spheres()
    place_node(model, 0.35, 0.28, 0.0, 760.0)
    scene.root.add_child(model)

    local meshes = []
    collect_meshes(model, meshes)
    print("metal/roughness mesh materials: " + meshes.len() + "\n")
    for (local i = 0; i < meshes.len(); i = i + 1) {
        print("  ")
        print_material(meshes[i])
    }

    view.connect("picked", function(hit) {
        print("picked material: ")
        print_material(hit.node)
    })

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Assimp Metal Roughness"
    win.set_default_size(1120, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
