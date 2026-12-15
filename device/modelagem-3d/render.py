import json
import math
import sys
from pathlib import Path

import bpy
from mathutils import Matrix, Vector


def aim(obj, target):
    obj.rotation_euler = (Vector(target) - obj.location).to_track_quat("-Z", "Y").to_euler()


def transform(values):
    if "matrix" in values:
        return Matrix(values["matrix"])
    location = Matrix.Translation(Vector(values.get("position", (0, 0, 0))))
    rotation = Matrix.Identity(4)
    for angle, axis in zip(values.get("rotation", (0, 0, 0)), "XYZ"):
        rotation = Matrix.Rotation(math.radians(angle), 4, axis) @ rotation
    return location @ rotation


def material(color, roughness):
    def linear(channel):
        return channel / 12.92 if channel < 0.04045 else ((channel + 0.055) / 1.055) ** 2.4

    color = color.removeprefix("#")
    rgb = tuple(linear(int(color[i:i + 2], 16) / 255) for i in (0, 2, 4))
    mat = bpy.data.materials.new(color)
    mat.use_nodes = True
    shader = mat.node_tree.nodes.get("Principled BSDF")
    shader.inputs["Base Color"].default_value = (*rgb, 1)
    shader.inputs["Roughness"].default_value = roughness
    return mat


def render_labels(camera, resolution, labels):
    """Place annotation geometry in the camera plane, using image pixels."""
    if not labels:
        return []

    width, height = resolution
    corners = camera.data.view_frame(scene=bpy.context.scene)
    unit = (max(corner.x for corner in corners) - min(corner.x for corner in corners)) / width
    frame = camera.matrix_world.copy()
    created = []
    ink = bpy.data.materials.new("Label ink")
    card = bpy.data.materials.new("Label background")
    for item, color in ((ink, (1, 1, 1)), (card, (.016, .031, .052))):
        item.use_nodes = True
        nodes = item.node_tree.nodes
        emission = nodes.new("ShaderNodeEmission")
        emission.inputs["Color"].default_value = (*color, 1)
        item.node_tree.links.new(emission.outputs[0], nodes.get("Material Output").inputs[0])

    def pixel(x, y, depth):
        return Vector(((x - width / 2) * unit, (height / 2 - y) * unit, -depth))

    def place(obj, mat):
        bpy.context.scene.collection.objects.link(obj)
        obj.data.materials.append(mat)
        obj.visible_shadow = False
        obj.visible_diffuse = False
        obj.visible_glossy = False
        created.append(obj)

    def surface(name, points, depth, mat):
        mesh = bpy.data.meshes.new(name)
        mesh.from_pydata([pixel(x, y, depth) for x, y in points], [], [list(range(len(points)))])
        mesh.update()
        obj = bpy.data.objects.new(name, mesh)
        obj.matrix_world = frame
        place(obj, mat)

    def leader(points, radius, depth, mat):
        curve = bpy.data.curves.new("Label leader", "CURVE")
        curve.dimensions = "3D"
        curve.bevel_depth = radius * unit
        curve.bevel_resolution = 2
        poly = curve.splines.new("POLY")
        poly.points.add(len(points) - 1)
        for point, (x, y) in zip(poly.points, points):
            point.co = (*pixel(x, y, depth), 1)
        obj = bpy.data.objects.new("Label leader", curve)
        obj.matrix_world = frame
        place(obj, mat)

    for label in labels:
        x, y = label["at"]
        size = label.get("size", 25)
        w, h = label["width"], size + 21
        r = 7
        if "leader" in label:
            points = label["leader"]
            leader(points, 2.5, 6, ink)
            leader(points, 1.1, 5.35, card)
            ax, ay = points[-1]
            dot = [(ax + 4 * math.cos(i * math.tau / 24),
                    ay + 4 * math.sin(i * math.tau / 24)) for i in range(24)]
            surface("Label anchor", dot, 5.25, card)
        surface("Label card", [(x + r, y), (x + w - r, y), (x + w, y + r), (x + w, y + h - r),
                               (x + w - r, y + h), (x + r, y + h), (x, y + h - r), (x, y + r)], 5, card)
        font = bpy.data.curves.new("Label text", "FONT")
        font.body = label["text"]
        font.size = size * unit
        font.align_y = "CENTER"
        obj = bpy.data.objects.new("Label text", font)
        obj.matrix_world = frame @ Matrix.Translation(pixel(x + 12, y + h / 2, 4.8))
        place(obj, ink)

    return created


def main(config_path, output):
    config = json.loads(config_path.read_text(encoding="utf-8"))
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    scene.cycles.samples = config.get("samples", 16)
    scene.cycles.use_denoising = True
    scene.render.resolution_x, scene.render.resolution_y = config.get("resolution", [1080, 720])
    scene.render.image_settings.file_format = "PNG"
    scene.view_settings.view_transform = "AgX"
    scene.world = bpy.data.worlds.new("Studio")
    scene.world.use_nodes = True
    scene.world.node_tree.nodes.get("Background").inputs["Strength"].default_value = 0.4

    bpy.ops.mesh.primitive_plane_add(size=config.get("floor_size", 1500), location=(0, 0, -0.16))
    bpy.context.object.data.materials.append(material(config.get("floor_color", "#d3dbe5"), 0.7))

    objects = {}
    for part in config["parts"]:
        bpy.ops.wm.stl_import(filepath=str(config_path.parent / part["file"]))
        obj = bpy.context.object
        obj.name = part["name"]
        base = transform(part)
        obj.matrix_world = base
        obj.data.materials.append(material(part.get("color", "#5275a2"), part.get("roughness", 0.38)))
        objects[obj.name] = (obj, base)
        if "engraving" in part:
            groove = part["engraving"]
            obj.data.materials.append(material(groove.get("color", "#1a2635"), 0.6))
            for face in obj.data.polygons:
                if groove["x"][0] < face.center.x < groove["x"][1] and groove["z"][0] < face.center.z < groove["z"][1]:
                    face.material_index = 1

    for lamp in config["lights"]:
        bpy.ops.object.light_add(type="AREA", location=lamp["position"])
        light = bpy.context.object
        light.data.energy = lamp["power"]
        light.data.size = lamp["size"]
        aim(light, lamp.get("target", (0, 0, 0)))

    bpy.ops.object.camera_add()
    camera = bpy.context.object
    camera.data.type = "ORTHO"
    camera.data.clip_end = 5000
    scene.camera = camera
    for view in config["views"]:
        overrides = view.get("poses", {})
        for name, (obj, base) in objects.items():
            obj.hide_render = name in view.get("hidden", [])
            obj.matrix_world = transform(overrides[name]) @ base if name in overrides else base
        camera.location = view["position"]
        camera.data.ortho_scale = view["scale"]
        aim(camera, view["target"])
        bpy.context.view_layer.update()
        annotations = render_labels(camera, config.get("resolution", [1080, 720]), view.get("labels", []))
        scene.render.filepath = str(output / (view["name"] + ".png"))
        bpy.ops.render.render(write_still=True)
        for obj in annotations:
            bpy.data.objects.remove(obj, do_unlink=True)


if __name__ == "__main__":
    setting, destination = map(lambda path: Path(path).resolve(), sys.argv[sys.argv.index("--") + 1:])
    main(setting, destination)
