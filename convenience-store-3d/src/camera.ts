import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';

export function createCamera(canvas: HTMLCanvasElement) {
  const camera = new THREE.PerspectiveCamera(42, 1, 0.01, 2000);
  camera.position.set(8, 6, 10);

  const controls = new OrbitControls(camera, canvas);
  controls.enableDamping = true;
  controls.dampingFactor = 0.06;
  controls.minDistance = 0.1;
  controls.maxDistance = 1000;
  controls.target.set(0, 1, 0);
  controls.update();

  let initialPosition = camera.position.clone();
  let initialTarget = controls.target.clone();

  const keys = new Set<string>();
  const movementKeys = new Set(['KeyW', 'KeyA', 'KeyS', 'KeyD', 'Space', 'ShiftLeft', 'ShiftRight']);
  const look = new THREE.Euler(0, 0, 0, 'YXZ');
  const forward = new THREE.Vector3();
  const movement = new THREE.Vector3();
  const isWalking = () => document.pointerLockElement === canvas;

  canvas.addEventListener('click', () => {
    if (!isWalking()) {
      void Promise.resolve(canvas.requestPointerLock()).catch(console.warn);
    }
  });
  document.addEventListener('pointerlockchange', () => {
    keys.clear();
    controls.enabled = !isWalking();
    if (isWalking()) look.setFromQuaternion(camera.quaternion);
    else controls.update();
  });
  document.addEventListener('keydown', (event) => {
    if (!isWalking() || !movementKeys.has(event.code)) return;
    event.preventDefault();
    keys.add(event.code);
  });
  document.addEventListener('keyup', (event) => keys.delete(event.code));
  window.addEventListener('blur', () => keys.clear());
  document.addEventListener('mousemove', (event) => {
    if (!isWalking()) return;
    look.y -= event.movementX * 0.002;
    look.x = THREE.MathUtils.clamp(look.x - event.movementY * 0.002, -1.52, 1.52);
    camera.quaternion.setFromEuler(look);
  });

  let navigation: ReturnType<typeof import('./navigation').createNavigation> | undefined;
  function setNavigation(value: NonNullable<typeof navigation>) { navigation = value; }

  function update(delta: number): void {
    if (!isWalking()) {
      controls.update();
      return;
    }
    const longitudinal = Number(keys.has('KeyW')) - Number(keys.has('KeyS'));
    const lateral = Number(keys.has('KeyD')) - Number(keys.has('KeyA'));
    movement.set(lateral, 0, -longitudinal).normalize().applyAxisAngle(camera.up, look.y);
    const vertical = Number(keys.has('Space')) - Number(keys.has('ShiftLeft') || keys.has('ShiftRight'));
    movement.y = vertical;
    if (movement.lengthSq() > 1) movement.normalize();
    camera.position.addScaledVector(movement, 2.3 * Math.min(delta, 0.05));
    camera.getWorldDirection(forward);
    controls.target.copy(camera.position).addScaledVector(forward, 2);
  }

  function setInitialView(position: THREE.Vector3, target: THREE.Vector3, size: THREE.Vector3): void {
    const maxDimension = Math.max(size.x, size.y, size.z, 0.1);
    // Keep the camera at eye height and face along the main aisle.
    initialTarget = target.clone();
    initialPosition = position.clone();
    camera.position.copy(initialPosition);
    camera.near = Math.max(maxDimension / 1000, 0.001);
    camera.far = maxDimension * 100;
    camera.updateProjectionMatrix();
    controls.target.copy(initialTarget);
    controls.minDistance = maxDimension * 0.01;
    controls.maxDistance = maxDimension * 8;
    controls.update();
    look.setFromQuaternion(camera.quaternion);
  }

  function resetCamera(): void {
    camera.position.copy(initialPosition);
    controls.target.copy(initialTarget);
    controls.update();
    look.setFromQuaternion(camera.quaternion);
  }

  return { camera, setNavigation, update, setInitialView, resetCamera };
}
