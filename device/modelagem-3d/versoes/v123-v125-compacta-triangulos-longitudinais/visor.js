import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { STLLoader } from 'three/addons/loaders/STLLoader.js';

const el = (id) => document.getElementById(id);
const stage = el('scene');
const renderer = new THREE.WebGLRenderer({antialias: true});
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.setClearColor('#e7edef');
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.domElement.setAttribute('aria-label', 'Geometria real dos STLs da Compacta');
stage.prepend(renderer.domElement);
const scene = new THREE.Scene();
const group = new THREE.Group();
scene.add(group);
const camera = new THREE.OrthographicCamera(-125, 125, 85, -85, .1, 1200);
const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.minZoom = .7;
controls.maxZoom = 8;
for (const [position, power] of [[[75, 170, 120], 2.05], [[-100, 75, -95], .75]]) {
  const light = new THREE.DirectionalLight('#fffaf0', power);
  light.position.set(...position);
  scene.add(light);
}
scene.add(new THREE.HemisphereLight('#f1f9ff', '#9caeae', 1.65));

const pieces = [
  ['corpo', '#346775'],
  ['tampa-eletronica', '#bbc9d0'],
  ['tampa-pilhas', '#a58968']
];
const colors = pieces.map(([, color]) => new THREE.MeshStandardMaterial({color, roughness: .68}));
const loader = new STLLoader();
const objects = new Map();
const num = new Intl.NumberFormat('pt-BR', {maximumFractionDigits: 2});
let manifest;
let variant = '123';
let view = 'orbit';
let version = 0;

function fit() {
  const width = stage.clientWidth;
  const height = stage.clientHeight;
  const ratio = width / height;
  const span = Math.max(104, 210 / ratio) / 2;
  camera.left = -span * ratio; camera.right = span * ratio;
  camera.top = span; camera.bottom = -span;
  camera.updateProjectionMatrix();
  renderer.setSize(width, height, false);
}
new ResizeObserver(fit).observe(stage);

function aim() {
  controls.target.set(87, 22, 0);
  camera.zoom = 1;
  const direction = {
    orbit: new THREE.Vector3(.66,.78,-1.24),
    top: new THREE.Vector3(0,1,-.0001),
    side: new THREE.Vector3(0,.0001,-1)
  }[view];
  camera.position.copy(controls.target).addScaledVector(direction.normalize(), 365);
  controls.update();
  fit();
}

async function load(path) {
  if (!objects.has(path)) {
    const bytes = globalThis.australMeshes?.[path];
    const url = bytes
      ? URL.createObjectURL(new Blob([Uint8Array.from(atob(bytes), (ch) => ch.charCodeAt(0))], {type: 'model/stl'}))
      : path;
    objects.set(path, loader.loadAsync(url).then((mesh) => {
      mesh.rotateX(-Math.PI / 2);
      return {url, mesh};
    }).catch((error) => {
      objects.delete(path);
      throw error;
    }));
  }
  return objects.get(path);
}

async function show() {
  if (!manifest) return;
  const id = ++version;
  el('state').hidden = false;
  el('state').textContent = 'Carregando STLs…';
  try {
    const selected = variant;
    const meshes = await Promise.all(pieces.map(([name]) => load('stl/' + selected + '/' + name + '.stl')));
    if (id !== version) return;
    group.clear();
    meshes.forEach(({mesh, url}, i) => {
      group.add(new THREE.Mesh(mesh, colors[i]));
      const link = el(pieces[i][0]);
      link.href = url;
      link.download = 'compacta-v' + selected + '-' + pieces[i][0] + '.stl';
    });
    const info = manifest[selected];
    el('detail').textContent = 'V' + selected + ' · ' + info.desc;
    el('stats').textContent = Math.floor(info.seconds / 3600) + ' h ' + Math.floor(info.seconds % 3600 / 60) + ' min · ' + num.format(info.mass) + ' g de PETG estimados';
    el('state').hidden = true;
    document.documentElement.dataset.variante = selected;
    aim();
  } catch (error) {
    el('state').textContent = 'Não foi possível abrir os STLs.';
    console.error(error);
  }
}

function bind(selector, onChange) {
  for (const button of document.querySelectorAll(selector)) button.addEventListener('click', () => {
    for (const b of document.querySelectorAll(selector)) b.setAttribute('aria-pressed', b === button);
    onChange(button.dataset);
  });
}
bind('[data-variant]', ({variant: key}) => { variant = key; show(); });
bind('[data-view]', ({view: key}) => { view = key; aim(); });
renderer.setAnimationLoop(() => { controls.update(); renderer.render(scene, camera); });
(async () => {
  manifest = globalThis.australInfo ?? await fetch('./manifest.json').then((response) => response.json());
  await show();
})().catch(() => { el('state').textContent = 'Não foi possível carregar a comparação.'; });
