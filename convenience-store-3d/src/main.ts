import './style.css';
import { createScene } from './scene';
import { createLighting } from './lighting';
import { createCamera } from './camera';
import { loadStoreModel } from './model';
import type { Crowd } from './character';

const canvas = document.querySelector<HTMLCanvasElement>('#scene')!;
const status = document.querySelector<HTMLElement>('#status')!;
const cameraPosition = document.querySelector<HTMLElement>('#camera-position')!;
const { scene, renderer } = createScene(canvas);
const cameraRig = createCamera(canvas);
const { camera, update, resetCamera } = cameraRig;
const fov = document.querySelector<HTMLInputElement>('#camera-fov')!;
const fovValue = document.querySelector<HTMLOutputElement>('#fov-value')!;
fov.addEventListener('input', () => {
  camera.fov = Number(fov.value);
  camera.updateProjectionMatrix();
  fovValue.value = `${fov.value}°`;
});
let crowd: Crowd | undefined;
const count = document.querySelector<HTMLOutputElement>('#npc-count')!;
const add = document.querySelector<HTMLButtonElement>('#add-npc')!;
const remove = document.querySelector<HTMLButtonElement>('#remove-npc')!;

function updateSidebar(): void {
  if (!crowd) return;
  count.value = String(crowd.count);
  add.disabled = crowd.count >= crowd.capacity;
  remove.disabled = crowd.count === 0;
}

add.addEventListener('click', () => { crowd?.add(); updateSidebar(); });
remove.addEventListener('click', () => { crowd?.remove(); updateSidebar(); });
createLighting(scene);

document.querySelector<HTMLButtonElement>('#reset-camera')!.addEventListener('click', resetCamera);

function resize(): void {
  const width = window.innerWidth;
  const height = window.innerHeight;
  camera.aspect = width / height;
  camera.updateProjectionMatrix();
  renderer.setSize(width, height);
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
}

window.addEventListener('resize', resize);
resize();

loadStoreModel(scene, cameraRig, (state, message) => {
  status.classList.toggle('error', state === 'error');
  status.hidden = state === 'ready';
  status.textContent = message;
}, (loadedCrowd) => { crowd = loadedCrowd; updateSidebar(); });

let lastFrame = performance.now();
renderer.setAnimationLoop((time) => {
  const delta = Math.max(0, (time - lastFrame) / 1000);
  lastFrame = time;
  update(delta);
  crowd?.update(delta);
  cameraPosition.textContent = `X ${camera.position.x.toFixed(2)} · Y ${camera.position.y.toFixed(2)} · Z ${camera.position.z.toFixed(2)}`;
  renderer.render(scene, camera);
});
