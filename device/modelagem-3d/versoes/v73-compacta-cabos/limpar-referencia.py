from collections import Counter
from pathlib import Path
from struct import Struct, pack, unpack_from

source = Path(__file__).parent.parent / 'v70-compacta-eletronica' / 'carcaca-estudo.stl'
target = Path(__file__).parent / 'base-v70.stl'
data = source.read_bytes()
tri = Struct('<12fH')
count = unpack_from('<I', data, 80)[0]
parents = {}
def root(point):
    parents.setdefault(point, point)
    while parents[point] != point:
        parents[point] = parents[parents[point]]
        point = parents[point]
    return point

faces = []
for i in range(count):
    raw = data[84+i*50:134+i*50]
    coords = tri.unpack(raw)[3:12]
    vertices = [tuple(round(c, 4) for c in coords[j:j+3]) for j in (0,3,6)]
    first = root(vertices[0])
    for v in vertices[1:]:
        parents[root(v)] = first
    faces.append((vertices[0], raw))
components = Counter(root(v) for v in parents)
main = components.most_common(1)[0][0]
selected = [raw for v, raw in faces if root(v) == main]
target.write_bytes(bytes(80) + pack('<I', len(selected)) + b''.join(selected))
print(f'{len(components)} components; retained {len(selected)} of {count} faces')
