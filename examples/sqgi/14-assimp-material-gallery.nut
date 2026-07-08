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

function fallback_model(name, r, g, b) {
    local group = GSceneGraph.GroupNode.new(name + "-fallback")
    local cube = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(1.0), name + "-fallback-cube")
    cube.material.set_albedo_rgb255(r, g, b, 1.0)
    cube.material.set_specular_rgb255(230, 235, 245, 1.0)
    cube.material.shininess = 44.0
    group.add_child(cube)
    return group
}

function load_model(label, path, r, g, b) {
    if (!GSceneGraph.AssimpLoader.is_available()) {
        print("Assimp is not available; using fallback for " + label + "\n")
        return fallback_model(label, r, g, b)
    }

    try {
        local model = GSceneGraph.AssimpLoader.load(model_path(path))
        model.name = label
        return model
    } catch (err) {
        print("failed to load " + label + ": " + err + "\n")
        return fallback_model(label, r, g, b)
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

function texture_text(material) {
    if (material.imported_texture_path != null) {
        return material.imported_texture_path
    }
    return "(none)"
}

function print_material(node) {
    local material = node.material
    print(
        node.name +
        " shininess=" + material.shininess +
        " metallic=" + material.metallic +
        " roughness=" + material.roughness +
        " texture=" + texture_text(material) +
        "\n"
    )
}

function describe_model(label, model) {
    local meshes = []
    collect_meshes(model, meshes)
    print(label + " mesh materials: " + meshes.len() + "\n")
    for (local i = 0; i < meshes.len(); i = i + 1) {
        print("  ")
        print_material(meshes[i])
    }
}

function place_node(node, x, y, z, scale) {
    node.set_scale_xyz(scale, scale, scale)
    node.set_position_xyz(x, y, z)
}

local app = Gtk.Application.new("dev.gscenegraph.sqgi.assimp_material_gallery", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    view.show_selection_bounds = true
    view.show_debug_bounds = true

    scene.set_background_rgb255(12, 14, 20, 1.0)
    scene.set_ambient_light_rgba(0.09, 0.10, 0.13, 1.0)
    scene.camera.set_position_xyz(4.8, 2.7, 7.0)
    scene.camera.look_at_xyz(0.0, 0.85, 0.0)
    view.use_orbit_camera(0.0, 0.8, 0.0, 7.5)

    local key = GSceneGraph.LightNode.new(GSceneGraph.LightKind.directional, "warm-key")
    key.set_rotation_xyz(-0.72, -0.45, 0.0)
    key.set_color_rgb255(255, 238, 214, 1.0)
    key.intensity = 1.35
    scene.root.add_child(key)

    local fill = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "cool-fill")
    fill.set_position_xyz(-3.2, 2.1, 3.0)
    fill.set_color_rgb255(105, 158, 255, 1.0)
    fill.intensity = 1.8
    fill.range = 8.0
    scene.root.add_child(fill)

    local floor = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.plane(8.0, 4.0), "gallery-floor")
    floor.set_position_xyz(0.0, -0.01, 0.0)
    floor.material.set_albedo_rgb255(35, 39, 48, 1.0)
    floor.material.set_specular_rgba(0.035, 0.035, 0.04, 1.0)
    scene.root.add_child(floor)

    local avocado = load_model("Avocado", "Avocado/glTF/Avocado.gltf", 98, 160, 74)
    place_node(avocado, -2.4, 0.02, 0.0, 20.0)
    scene.root.add_child(avocado)
    describe_model("Avocado", avocado)

    local boombox = load_model("BoomBox", "BoomBox/glTF/BoomBox.gltf", 66, 130, 210)
    place_node(boombox, 0.0, 0.79, 0.0, 80.0)
    scene.root.add_child(boombox)
    describe_model("BoomBox", boombox)

    local bottle = load_model("WaterBottle", "WaterBottle/glTF/WaterBottle.gltf", 92, 190, 210)
    place_node(bottle, 2.4, 0.92, 0.0, 7.0)
    scene.root.add_child(bottle)
    describe_model("WaterBottle", bottle)

    view.connect("picked", function(hit) {
        print("picked imported mesh: ")
        print_material(hit.node)
    })

    view.connect("pick-missed", function(ray, x, y) {
        print("pick miss at " + x + ", " + y + "\n")
    })

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Assimp Material Gallery"
    win.set_default_size(1180, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
