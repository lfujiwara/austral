import * as THREE from 'three';
import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

import { createNavigation } from './navigation';

const characterNames = new Set(['Character#1', 'Character#2', 'Character#3', 'Character#4', 'Character#5']);
type Navigation = ReturnType<typeof createNavigation>;

function createBody(source: THREE.Mesh, height: number) {
  const geometry = source.geometry.clone();
  geometry.applyMatrix4(new THREE.Matrix4().makeRotationFromEuler(source.rotation));
  geometry.computeBoundingBox();
  const bounds = geometry.boundingBox!;
  const center = bounds.getCenter(new THREE.Vector3());
  const scale = height / bounds.getSize(new THREE.Vector3()).y;
  geometry.translate(-center.x, -bounds.min.y, -center.z);
  geometry.scale(scale, scale, scale);
  const position = geometry.getAttribute('position');
  const rest = Array.from({ length: position.count }, (_, i) => new THREE.Vector3().fromBufferAttribute(position, i));
  const sourceMaterial = Array.isArray(source.material) ? source.material[0] : source.material;
  const mesh = new THREE.Mesh(geometry, new THREE.MeshBasicMaterial({
    map: (sourceMaterial as THREE.MeshPhongMaterial).map,
    side: THREE.DoubleSide,
  }));
  mesh.frustumCulled = false;
  const factors = rest.map((v) => ({
    arm: THREE.MathUtils.smoothstep(Math.abs(v.x), height * 0.125, height * 0.25)
      * THREE.MathUtils.smoothstep(v.y, height * 0.53, height * 0.68),
    leg: 1 - THREE.MathUtils.smoothstep(v.y, height * 0.37, height * 0.57),
    neck: THREE.MathUtils.smoothstep(v.y, height * 0.82, height * 0.92),
    side: Math.sign(v.x),
  }));
  const xAxis = new THREE.Vector3(1, 0, 0);
  const yAxis = new THREE.Vector3(0, 1, 0);
  const zAxis = new THREE.Vector3(0, 0, 1);
  const armBend = new THREE.Quaternion();
  const armSwing = new THREE.Quaternion();
  const legSwing = new THREE.Quaternion();
  const headTurn = new THREE.Quaternion();
  const pivot = new THREE.Vector3();
  const point = new THREE.Vector3();
  const moved = new THREE.Vector3();

  return {
    mesh,
    pose(stride: number, glance: number) {
      headTurn.setFromAxisAngle(yAxis, glance);
      for (let i = 0; i < rest.length; i++) {
        const v = rest[i];
        const { arm, leg, neck, side } = factors[i];
        point.copy(v);
        if (arm > 0) {
          pivot.set(side * height * 0.135, height * 0.77, 0);
          armBend.setFromAxisAngle(zAxis, -side * 1.43);
          armSwing.setFromAxisAngle(xAxis, side * stride * 0.26);
          moved.copy(v).sub(pivot).applyQuaternion(armBend).applyQuaternion(armSwing).add(pivot);
          point.lerp(moved, arm);
        }
        if (leg > 0) {
          pivot.set(side * height * 0.064, height * 0.52, 0);
          legSwing.setFromAxisAngle(xAxis, -side * stride * 0.32);
          moved.copy(v).sub(pivot).applyQuaternion(legSwing).add(pivot);
          moved.y += Math.max(0, side * stride) * leg * 0.06;
          point.lerp(moved, leg);
        }
        if (neck > 0) {
          pivot.set(0, height * 0.84, 0);
          moved.copy(v).sub(pivot).applyQuaternion(headTurn).add(pivot);
          point.lerp(moved, neck);
        }
        position.setXYZ(i, point.x, point.y, point.z);
      }
      position.needsUpdate = true;
    },
  };
}

export class WalkingCharacter {
  private blockedTime = 0;
  private retryAfter = 0.4 + Math.random();
  private lastCell: number;
  private readonly body: ReturnType<typeof createBody>;
  private speed = 0.7;
  private pace = 0;
  private gait = Math.random() * Math.PI * 2;
  private pause = Math.random() * 2;
  private glance = 0;
  private glanceDirection = 1;
  private path: THREE.Vector3[] = [];

  constructor(
    readonly root: THREE.Group,
    model: THREE.Mesh,
    private readonly navigation: Navigation,
    private destination: number,
    index: number,
  ) {
    this.lastCell = destination;
    this.body = createBody(model, [1.62, 1.72, 1.58, 1.68, 1.66][index]);
    root.add(this.body.mesh);
    root.position.copy(navigation.point(destination));
    root.rotation.y = Math.random() * Math.PI * 2;
    this.body.pose(0, 0);
  }

  dispose(): void {
    this.root.removeFromParent();
    this.body.mesh.geometry.dispose();
    this.body.mesh.material.dispose();
  }

  update(deltaSeconds: number, clear: (x: number, z: number) => boolean): void {
    const dt = Math.min(deltaSeconds, 0.05);
    this.pause = Math.max(0, this.pause - dt);
    if (this.path.length === 0 && this.pause === 0) {
      const next = this.navigation.pick([this.destination]);
      this.path = this.navigation.route(this.destination, next);
      this.destination = next;
      this.speed = 0.64 + Math.random() * 0.31;
    }

    const target = this.path[0];
    this.pace = THREE.MathUtils.damp(this.pace, target ? this.speed : 0, 7, dt);
    let traveled = 0;
    if (target) {
      const dx = target.x - this.root.position.x, dz = target.z - this.root.position.z;
      const distance = Math.hypot(dx, dz);
      const angle = Math.atan2(dx, dz) - this.root.rotation.y;
      this.root.rotation.y += Math.atan2(Math.sin(angle), Math.cos(angle)) * (1 - Math.exp(-12 * dt));
      traveled = Math.min(distance, this.pace * dt * (this.path.length === 1 ? Math.max(0.25, distance / 0.16) : 1));
      const fraction = distance ? traveled / distance : 1;
      if (!clear(this.root.position.x + dx * fraction, this.root.position.z + dz * fraction)) {
        traveled = 0;
        this.blockedTime += dt;
        if (this.blockedTime >= this.retryAfter) {
          this.destination = this.navigation.pick([this.lastCell]);
          this.path = [this.navigation.point(this.lastCell), ...this.navigation.route(this.lastCell, this.destination)];
          this.blockedTime = 0;
          this.retryAfter = 0.4 + Math.random();
        }
      } else if (traveled >= distance) {
        this.blockedTime = 0;
        this.lastCell = this.navigation.cellAt(target);
        this.root.position.copy(target);
        this.path.shift();
        if (!this.path.length) {
          this.pause = 0.8 + Math.random() * 3.8;
          this.glanceDirection = Math.random() < 0.5 ? -1 : 1;
        }
      } else {
        this.blockedTime = 0;
        this.root.position.x += dx * traveled / distance;
        this.root.position.z += dz * traveled / distance;
      }
    }

    this.gait = (this.gait + traveled * 10) % (Math.PI * 2);
    const weight = traveled > 0 ? this.pace / this.speed : 0;
    const stride = Math.sin(this.gait) * weight;
    this.glance = THREE.MathUtils.damp(this.glance, this.pause > 0 ? this.glanceDirection * 0.44 : 0, 4, dt);
    this.body.mesh.position.y = (1 - Math.cos(2 * this.gait)) * 0.009 * weight;
    this.body.mesh.rotation.z = stride * 0.016;
    this.body.pose(stride, this.glance);
  }
}

// Check the entire step, including the space between its endpoints.
function clearsBody(from: THREE.Vector3, x: number, z: number, body: THREE.Vector3) {
  const dx = x - from.x, dz = z - from.z;
  const bx = body.x - from.x, bz = body.z - from.z;
  const t = THREE.MathUtils.clamp((bx * dx + bz * dz) / (dx * dx + dz * dz || 1), 0, 1);
  if (bx * bx + bz * bz < 0.62 ** 2) return bx * dx + bz * dz < 0;
  return (bx - t * dx) ** 2 + (bz - t * dz) ** 2 >= 0.62 ** 2;
}

export async function createCrowd(scene: THREE.Scene, navigation: Navigation, player: THREE.Vector3) {
  const fbx = await new FBXLoader().loadAsync(`${import.meta.env.BASE_URL}models/psx-characters/characters.fbx`);
  const models: THREE.Mesh[] = [];
  fbx.traverse((object) => {
    if (object instanceof THREE.Mesh && characterNames.has(object.name)) models.push(object);
  });
  if (models.length < 4) throw new Error('O FBX não contém quatro personagens.');
  for (let i = models.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [models[i], models[j]] = [models[j], models[i]];
  }

  const active: { modelIndex: number; start: number; character: WalkingCharacter }[] = [];
  function clear(from: THREE.Vector3, x: number, z: number, self?: WalkingCharacter) {
    return active.every(({ character }) => character === self || clearsBody(from, x, z, character.root.position));
  }
  function add() {
    const modelIndex = models.findIndex((_, index) => active.every((entry) => entry.modelIndex !== index));
    if (modelIndex < 0) return;
    const start = navigation.spawn(p => clear(p, p.x, p.z) && clearsBody(p, p.x, p.z, player));
    if (start === undefined) return;
    const root = new THREE.Group();
    const character = new WalkingCharacter(root, models[modelIndex], navigation, start, modelIndex);
    active.push({ modelIndex, start, character });
    scene.add(root);
  }

  for (let i = 0; i < 4; i++) add();
  return {
    get count() { return active.length; },
    capacity: models.length,
    clear,
    add,
    remove() { active.pop()?.character.dispose(); },
    update(delta: number) {
      for (const { character } of active) {
        const from = character.root.position;
        character.update(delta, (x, z) => clear(from, x, z, character) && clearsBody(from, x, z, player));
      }
    },
  };
}

export type Crowd = Awaited<ReturnType<typeof createCrowd>>;
