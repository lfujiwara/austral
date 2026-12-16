import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { STLLoader } from 'three/addons/loaders/STLLoader.js';

const el = (id) => document.getElementById(id);
const stage = el('viewport');
const renderer = new THREE.WebGLRenderer({antialias: true});
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.setClearColor('#e7eeee');
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.domElement.setAttribute('aria-label', 'Visualização interativa dos STLs');
stage.prepend(renderer.domElement);

const scene = new THREE.Scene();
const group = new THREE.Group();
scene.add(group);
const camera = new THREE.OrthographicCamera(-165, 165, 165, -165, .1, 1200);
const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.minZoom = .65;
controls.maxZoom = 8;
for (const [color, strength, position] of [[0xffffff, 2.1, [90, 220, 85]], [0xe7f5ff, .9, [-110, 48, -130]]]) {
  const light = new THREE.DirectionalLight(color, strength);
  light.position.set(...position);
  scene.add(light);
}
scene.add(new THREE.HemisphereLight(0xf5ffff, 0x9babab, 1.55));

const grid = new THREE.GridHelper(270, 27, 0x8ca6a9, 0xc5d4d4);
grid.position.set(135, -.22, -135);
scene.add(grid);
const material = (color) => new THREE.MeshStandardMaterial({color, roughness: .63});
const paints = {
  base: material('#327b81'),
  cart: material('#76a4a2'),
  board: material('#5279a4'),
  lid: material('#73868c'),
  battery: material('#c1a65c'),
  device: material('#447c55'),
  lock: material('#bb8c62')
};
const translucent = new THREE.MeshStandardMaterial({
  color: '#327b81', roughness: .63, transparent: true, opacity: .26, depthWrite: false, side: THREE.DoubleSide
});
const loader = new STLLoader();
const storage = new Map();
let serial = 0;
let view = 'orbit';
let mode = 'assembly';
let ready = false;
let framing = [200, 130];
const tags = [
  [el('tag-cells'), new THREE.Vector3(87, 13, 13)],
  [el('tag-board'), new THREE.Vector3(87, 24, -10)]
];

function resize() {
  const width = stage.clientWidth;
  const height = stage.clientHeight;
  const aspect = width / height;
  const size = Math.max(framing[1], framing[0] / aspect) * .58;
  camera.left = -size * aspect;
  camera.right = size * aspect;
  camera.top = size;
  camera.bottom = -size;
  camera.updateProjectionMatrix();
  renderer.setSize(width, height, false);
}
new ResizeObserver(resize).observe(stage);

function aim() {
  if (!ready) return;
  const bounds = new THREE.Box3();
  for (const mesh of group.children) if (mesh.visible) bounds.union(new THREE.Box3().setFromObject(mesh));
  const center = bounds.getCenter(new THREE.Vector3());
  const extent = bounds.getSize(new THREE.Vector3());
  const direction = view === 'top' ? new THREE.Vector3(0, 1, .0001) : new THREE.Vector3(.52, .75, 1.27);
  controls.target.copy(center);
  camera.zoom = 1;
  camera.position.copy(center).addScaledVector(direction.normalize(), 475);
  controls.update();
  camera.updateMatrixWorld(true);
  const span = (axis) => Math.abs(axis.x) * extent.x + Math.abs(axis.y) * extent.y + Math.abs(axis.z) * extent.z;
  framing = [
    Math.max(85, span(new THREE.Vector3().setFromMatrixColumn(camera.matrixWorld, 0))),
    Math.max(75, span(new THREE.Vector3().setFromMatrixColumn(camera.matrixWorld, 1)))
  ];
  resize();
}

function address(path) {
  const asset = globalThis.australMeshes?.[path];
  if (!asset) return path;
  const bytes = Uint8Array.from(atob(asset), (character) => character.charCodeAt(0));
  return URL.createObjectURL(new Blob([bytes], {type: 'model/stl'}));
}

async function load(path) {
  if (!storage.has(path)) {
    const url = address(path);
    storage.set(path, loader.loadAsync(url).then((geometry) => {
      geometry.rotateX(-Math.PI / 2);
      return {url, geometry};
    }).catch((error) => {
      storage.delete(path);
      throw error;
    }));
  }
  return storage.get(path);
}

function place() {
  const separation = Number(el('spread').value);
  el('spread-value').value = separation + ' mm';
  for (const mesh of group.children) {
    const {layer, reference, shell} = mesh.userData;
    if (shell) mesh.material = el('clear').checked ? translucent : paints[layer];
    mesh.visible = (!reference || el('refs').checked) && (layer !== 'lid' || el('lid').checked);
    mesh.position.y = layer === 'board' ? separation : layer === 'lid' ? separation * 1.75 : 0;
  }
  aim();
}

function tagPositions() {
  for (const [i, [label, anchor]] of tags.entries()) {
    label.hidden = !ready || mode !== 'assembly' || !el('tags').checked;
    if (label.hidden) continue;
    const point = anchor.clone();
    if (i === 1) point.y += Number(el('spread').value);
    point.project(camera);
    if (Math.abs(point.x) > .94 || Math.abs(point.y) > .94) {
      label.hidden = true;
      continue;
    }
    label.style.left = (1 + point.x) * 50 + '%';
    label.style.top = (1 - point.y) * 50 + '%';
  }
}

async function display() {
  const id = ++serial;
  const variant = el('variant').value;
  const assembled = mode === 'assembly';
  const plate = 'mesas/' + variant + '-em-cima-unica.stl';
  const layers = [
    ['corpo', 'base'], ['tampa-pilhas', 'base'], ['suporte-eletronica', 'board'],
    ['tampa-eletronica', 'lid'], ['trava-rabicho', 'lock'], ['trava-terminais', 'lock']
  ];
  if (variant === 'pocket') layers.push(['cartucho', 'cart'], ['tampa-cartucho', 'cart']);
  const pieces = layers.map(([name, layer]) => ({path: 'stl/' + variant + '/' + name + '.stl', layer, shell: name === 'corpo' || name === 'cartucho'}));
  for (const name of ['pilhas', 'esp32', 'regulador', 'sondas']) {
    const battery = name === 'pilhas';
    pieces.push({path: 'referencias-cad/' + variant + '-' + name + '.stl', layer: battery ? 'base' : 'board', paint: battery ? 'battery' : 'device', reference: true});
  }

  el('assembly-options').hidden = !assembled;
  el('message').hidden = false;
  el('message').textContent = 'Carregando os STLs…';
  ready = false;
  try {
    const entries = assembled ? pieces : [{path: plate, layer: 'base'}];
    const [download, ...meshes] = await Promise.all([load(plate), ...entries.map((part) => load(part.path))]);
    if (id !== serial) return;
    group.clear();
    entries.forEach((entry, index) => {
      const mesh = new THREE.Mesh(meshes[index].geometry, paints[entry.paint ?? entry.layer]);
      mesh.userData = entry;
      group.add(mesh);
    });
    grid.visible = !assembled;
    el('download').href = download.url;
    el('download').download = variant + '-em-cima.stl';
    el('metrics').textContent = assembled
      ? 'STLs da montagem e volumes de referência do CAD'
      : (variant === 'pocket' ? '8 STL · 3 h 41 min · 130,25 g' : '6 STL · 3 h 05 min · 108,26 g');
    el('message').hidden = true;
    document.documentElement.dataset.montagem = variant + '-' + mode;
    ready = true;
    place();
  } catch (error) {
    if (id !== serial) return;
    console.error(error);
    el('message').textContent = 'Não foi possível carregar os STLs.';
  }
}

function toggles(selector, action) {
  for (const button of document.querySelectorAll(selector)) button.addEventListener('click', () => {
    for (const item of document.querySelectorAll(selector)) item.setAttribute('aria-pressed', item === button);
    action(button);
  });
}
toggles('[data-view]', (button) => { view = button.dataset.view; aim(); });
toggles('[data-mode]', (button) => { mode = button.dataset.mode; display(); });
el('variant').addEventListener('change', display);
for (const id of ['spread', 'lid', 'refs', 'clear']) el(id).addEventListener('input', place);
renderer.setAnimationLoop(() => {
  controls.update();
  renderer.render(scene, camera);
  tagPositions();
});
display();
