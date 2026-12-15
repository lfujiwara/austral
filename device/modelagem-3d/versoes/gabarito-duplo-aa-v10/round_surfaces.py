import argparse
from pathlib import Path
from struct import pack

import igl
import numpy as np
from scipy.ndimage import gaussian_filter, maximum_filter, minimum_filter
from skimage.measure import marching_cubes

STL_FACET = np.dtype([("normal", "<f4", 3), ("points", "<f4", (3, 3)), ("attribute", "<u2")])
GRID_STEP = .075
SMOOTHING = .20
DISTANCE_BAND = .53


def load_mesh(path):
    facets = np.fromfile(path, dtype=STL_FACET, offset=84)
    vertices, indices = np.unique(facets["points"].reshape(-1, 3), axis=0, return_inverse=True)
    return vertices.astype(np.float64), indices.reshape(-1, 3).astype(np.int64)


def inside_grid(triangles, grid):
    crossings = np.zeros(tuple(map(len, grid)), dtype=bool)
    x_axis, y_axis, z_axis = grid
    for a, b, c in triangles:
        u, v = b - a, c - a
        determinant = u[0] * v[1] - u[1] * v[0]
        if abs(determinant) < 1e-12:
            continue
        x_start, x_stop = x_axis.searchsorted([min(a[0], b[0], c[0]), max(a[0], b[0], c[0])])
        y_start, y_stop = y_axis.searchsorted([min(a[1], b[1], c[1]), max(a[1], b[1], c[1])])
        x = x_axis[x_start:x_stop, None] - a[0]
        y = y_axis[None, y_start:y_stop] - a[1]
        s = (v[1] * x - v[0] * y) / determinant
        t = (u[0] * y - u[1] * x) / determinant
        ix, iy = np.nonzero((s >= 0) & (t >= 0) & (s + t < 1))
        height = a[2] + s[ix, iy] * u[2] + t[ix, iy] * v[2]
        iz = z_axis.searchsorted(height)
        np.logical_xor.at(crossings, (ix + x_start, iy + y_start, iz), True)
    return np.logical_xor.accumulate(crossings, axis=2)


def smooth_mesh(vertices, facets):
    origin = vertices.min(axis=0) - 1.117 + np.array([.000017, .000023, .000031])
    upper = vertices.max(axis=0) + 1.13
    grid = [np.arange(a, b, GRID_STEP) for a, b in zip(origin, upper)]
    inside = inside_grid(vertices[facets], grid)
    span = 2 * int(np.ceil(DISTANCE_BAND / GRID_STEP)) + 1
    band = maximum_filter(inside, size=span) & ~minimum_filter(inside, size=span)
    field = np.where(inside, -DISTANCE_BAND, DISTANCE_BAND).astype(np.float32)

    for start in range(0, len(grid[0]), 30):
        i, j, k = np.nonzero(band[start:start + 30])
        i += start
        samples = np.column_stack((grid[0][i], grid[1][j], grid[2][k]))
        if len(samples):
            distance, *_ = igl.signed_distance(samples, vertices, facets, igl.SIGNED_DISTANCE_TYPE_PSEUDONORMAL)
            field[i, j, k] = np.clip(distance, -DISTANCE_BAND, DISTANCE_BAND)

    # Convolution blends sharp edges on every face. The triangulated zero isosurface
    # approximates the smooth field used to define the transitions.
    field = gaussian_filter(field, sigma=SMOOTHING / GRID_STEP)
    vertices, facets, _, _ = marching_cubes(field, level=0, spacing=(GRID_STEP,) * 3, allow_degenerate=False)
    vertices += origin
    vertices, facets, *_ = igl.qslim(
        np.asfortranarray(vertices, dtype=np.float64), np.asfortranarray(facets, dtype=np.int32),
        max_m=75_000, block_intersections=True,
    )
    triangles = vertices[facets]
    signed_volume = np.einsum("ij,ij->", triangles[:, 0], np.cross(triangles[:, 1], triangles[:, 2])) / 6
    if signed_volume < 0:
        facets = facets[:, ::-1]
    vertices[:, 2] -= vertices[:, 2].min()
    return vertices, facets


def write_mesh(path, vertices, facets):
    triangles = vertices[facets]
    normals = np.cross(triangles[:, 1] - triangles[:, 0], triangles[:, 2] - triangles[:, 0])
    normals /= np.linalg.norm(normals, axis=1, keepdims=True)
    output = np.zeros(len(facets), dtype=STL_FACET)
    output["normal"] = normals
    output["points"] = triangles
    with path.open("wb") as stl:
        stl.write(pack("<80sI", b"Austral - rounded gabarito", len(output)))
        output.tofile(stl)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    vertices, facets = smooth_mesh(*load_mesh(args.source))
    write_mesh(args.destination, vertices, facets)
    print(f"{len(facets)} triangles -> {args.destination}")
