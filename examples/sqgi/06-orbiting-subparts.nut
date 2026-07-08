local Gtk = import("Gtk", "4.0")
local GSceneGraph = import("GSceneGraph", "0.1")

local app = Gtk.Application.new("dev.gscenegraph.sqgi.orbiting_subparts", 0)

app.connect("activate", function() {
    local view = GSceneGraph.GLSceneView.new()
    local scene = view.scene

    scene.set_background_rgb255(9, 11, 18, 1.0)
    scene.set_ambient_light_rgba(0.08, 0.09, 0.13, 1.0)
    scene.camera.set_position_xyz(0.0, 4.0, 9.5)
    scene.camera.set_rotation_xyz(-0.42, 0.0, 0.0)

    local sun_light = GSceneGraph.LightNode.new(GSceneGraph.LightKind.point, "sun-light")
    sun_light.set_position_xyz(0.0, 0.0, 0.0)
    sun_light.set_color_rgb255(255, 230, 170, 1.0)
    sun_light.intensity = 5.0
    sun_light.range = 12.0
    scene.root.add_child(sun_light)

    local sun = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.75, 24, 36), "sun")
    sun.material.set_albedo_rgb255(244, 186, 72, 1.0)
    sun.material.set_emission_rgba(0.45, 0.25, 0.04, 1.0)
    scene.root.add_child(sun)

    local orbit = GSceneGraph.GroupNode.new("planet-orbit-parent")
    scene.root.add_child(orbit)

    local planet = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.36, 20, 28), "planet-child")
    planet.set_position_xyz(2.6, 0.0, 0.0)
    planet.material.set_albedo_rgb255(74, 145, 214, 1.0)
    planet.material.set_specular_rgb255(200, 225, 255, 1.0)
    planet.material.shininess = 48.0
    orbit.add_child(planet)

    local moon_orbit = GSceneGraph.GroupNode.new("moon-orbit-parent")
    moon_orbit.set_position_xyz(2.6, 0.0, 0.0)
    orbit.add_child(moon_orbit)

    local moon = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.sphere(0.16, 14, 20), "moon-grandchild")
    moon.set_position_xyz(0.75, 0.0, 0.0)
    moon.material.set_albedo_rgb255(210, 214, 222, 1.0)
    moon_orbit.add_child(moon)

    local satellite_orbit = GSceneGraph.GroupNode.new("satellite-orbit-parent")
    satellite_orbit.set_position_xyz(0.75, 0.0, 0.0)
    moon_orbit.add_child(satellite_orbit)

    local satellite = GSceneGraph.MeshNode.new(GSceneGraph.MeshPrimitives.cube(0.16), "satellite-great-grandchild")
    satellite.set_position_xyz(0.35, 0.0, 0.0)
    satellite.material.set_albedo_rgb255(236, 92, 82, 1.0)
    satellite_orbit.add_child(satellite)

    scene.timeline.add(GSceneGraph.Tween.new(sun, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 8.0, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(orbit, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 7.0, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(planet, GSceneGraph.TweenProperty.rotation_y, 0.0, 12.56636, 2.0, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(moon_orbit, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 1.8, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(satellite_orbit, GSceneGraph.TweenProperty.rotation_y, 0.0, 6.28318, 0.8, true, false))
    scene.timeline.add(GSceneGraph.Tween.new(satellite, GSceneGraph.TweenProperty.rotation_x, 0.0, 6.28318, 0.5, true, false))

    local win = Gtk.ApplicationWindow.new(app)
    win.title = "SQGI Hierarchy: Orbiting Sub-parts"
    win.set_default_size(1100, 760)
    win.set_child(view)
    win.present()
})

app.run(0, null)
