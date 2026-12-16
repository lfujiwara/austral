from pathlib import Path
import sys

import trimesh

for filename in sys.argv[1:]:
    path = Path(filename)
    mesh = trimesh.load_mesh(path)
    mesh.update_faces(mesh.nondegenerate_faces(height=0))
    mesh.update_faces(mesh.unique_faces())
    mesh.remove_unreferenced_vertices()
    if not mesh.is_volume:
        raise ValueError(f"Invalid STL volume: {path}")
    mesh.export(path)
