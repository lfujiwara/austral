import * as THREE from 'three';

const step = 0.16;
const clearance = 0.34;

export function createNavigation(store: THREE.Object3D) {
  const floor = store.getObjectByName('buildingfloor') ?? store.getObjectByName('building.floor');
  if (!floor) throw new Error('Piso da loja não encontrado.');
  const bounds = new THREE.Box3().setFromObject(floor);
  const y = bounds.max.y;
  const originX = bounds.min.x + clearance;
  const originZ = bounds.min.z + clearance;
  const width = Math.floor((bounds.max.x - clearance - originX) / step) + 1;
  const depth = Math.floor((bounds.max.z - clearance - originZ) / step) + 1;
  const blocked = new Uint8Array(width * depth);
  const box = new THREE.Box3();
  const a = new THREE.Vector3(), b = a.clone(), c = a.clone();

  store.traverse((object) => {
    if (!(object instanceof THREE.Mesh) || /outline/i.test(object.name)) return;
    box.setFromObject(object);
    if (box.max.y < y + 0.065 || box.min.y > y + 1.78) return;
    const position = object.geometry.getAttribute('position');
    const index = object.geometry.index;
    for (let i = 0; i + 2 < (index?.count ?? position.count); i += 3) {
      a.fromBufferAttribute(position, index?.getX(i) ?? i).applyMatrix4(object.matrixWorld);
      b.fromBufferAttribute(position, index?.getX(i + 1) ?? i + 1).applyMatrix4(object.matrixWorld);
      c.fromBufferAttribute(position, index?.getX(i + 2) ?? i + 2).applyMatrix4(object.matrixWorld);
      if (Math.max(a.y, b.y, c.y) < y + 0.065 || Math.min(a.y, b.y, c.y) > y + 1.78) continue;
      const minX = Math.max(0, Math.ceil((Math.min(a.x, b.x, c.x) - clearance - originX) / step));
      const maxX = Math.min(width - 1, Math.floor((Math.max(a.x, b.x, c.x) + clearance - originX) / step));
      const minZ = Math.max(0, Math.ceil((Math.min(a.z, b.z, c.z) - clearance - originZ) / step));
      const maxZ = Math.min(depth - 1, Math.floor((Math.max(a.z, b.z, c.z) + clearance - originZ) / step));
      for (let z = minZ; z <= maxZ; z++) {
        for (let x = minX; x <= maxX; x++) blocked[z * width + x] = 1;
      }
    }
  });

  const point = (cell: number) => new THREE.Vector3(originX + cell % width * step, y, originZ + Math.floor(cell / width) * step);
  function search(start: number, goal = -1) {
    const previous = new Int32Array(blocked.length).fill(-1);
    const queue = [start];
    previous[start] = start;
    for (let i = 0; i < queue.length; i++) {
      const cell = queue[i];
      if (cell === goal) break;
      const x = cell % width, z = Math.floor(cell / width);
      for (let dz = -1; dz <= 1; dz++) {
        for (let dx = -1; dx <= 1; dx++) {
          if (x + dx < 0 || x + dx >= width || z + dz < 0 || z + dz >= depth) continue;
          const next = cell + dz * width + dx;
          if (blocked[next] || previous[next] !== -1 || blocked[cell + dx] || blocked[cell + dz * width]) continue;
          previous[next] = cell;
          queue.push(next);
        }
      }
    }
    return { previous, queue };
  }

  const interior = new THREE.Vector3(-4.5, y, 1.84);
  let seed = -1;
  let nearest = Infinity;
  for (let cell = 0; cell < blocked.length; cell++) {
    if (blocked[cell]) continue;
    const distance = point(cell).distanceToSquared(interior);
    if (distance < nearest) { nearest = distance; seed = cell; }
  }
  if (seed < 0) throw new Error('Não há espaço livre no piso.');
  const cells = search(seed).queue;
  if (cells.length < 4) throw new Error('Área de circulação insuficiente.');

  function pick(excluded: number[]) {
    const options = cells.filter((cell) => excluded.every((other) => point(cell).distanceToSquared(point(other)) > 2.25));
    const pool = options.length ? options : cells.filter((cell) => !excluded.includes(cell));
    return pool[Math.floor(Math.random() * pool.length)] ?? seed;
  }

  return {
    point,
    cellAt(p: THREE.Vector3) {
      return Math.round((p.z - originZ) / step) * width + Math.round((p.x - originX) / step);
    },
    spawn(clear: (p: THREE.Vector3) => boolean) {
      const free = cells.filter(cell => clear(point(cell)));
      return free.length ? free[Math.floor(Math.random() * free.length)] : undefined;
    },
    canStand(x: number, z: number) {
      const col = Math.round((x - originX) / step);
      const row = Math.round((z - originZ) / step);
      return col >= 0 && row >= 0 && col < width && row < depth && !blocked[row * width + col];
    },
    nearestFloor(x: number, z: number) {
      const from = new THREE.Vector3(x, y, z);
      return point(cells.reduce((best, cell) =>
        point(cell).distanceToSquared(from) < point(best).distanceToSquared(from) ? cell : best));
    },
    pick,
    route(start: number, goal: number) {
      const { previous } = search(start, goal);
      const path = [];
      for (let cell = goal; cell !== start; cell = previous[cell]) path.push(point(cell));
      return path.reverse();
    },
  };
}
