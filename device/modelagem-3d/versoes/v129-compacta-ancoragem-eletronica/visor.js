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
const levels = Array.from({length: 3}, () => new THREE.Group());
group.add(...levels);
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
  ['base-pilhas', '#346775', 0],
  ['carcaca', '#7e9da5', 1],
  ['tampa-eletronica', '#bbc9d0', 2],
  ['pilhas', '#4e8a73', 0, true],
  ['esp', '#34575a', 1, true],
  ['regulador', '#3b7174', 1, true],
  ['sensores', '#b69c75', 1, true],
  ['alimentacao', '#bd5b4a', 1, true]
];
const colors = pieces.map(([, color]) => new THREE.MeshStandardMaterial({color, roughness: .68}));
const loader = new STLLoader();
const objects = new Map();
const num = new Intl.NumberFormat('pt-BR', {maximumFractionDigits: 2});
let manifest;
const variant = '129';
let span = 104;
let spanWidth = 210;
let view = 'exploded';
let version = 0;
const supportMarkers = new THREE.Group();
supportMarkers.visible = false;
const markerGeometry = new THREE.RingGeometry(2.35, 2.75, 32).rotateX(Math.PI / 2);
const markerMaterial = new THREE.MeshBasicMaterial({color: '#05a48b', side: THREE.DoubleSide});
for (const x of [7.35, 166.65]) for (const z of [-17, 17]) {
  const marker = new THREE.Mesh(markerGeometry, markerMaterial);
  marker.position.set(x, 0, z);
  supportMarkers.add(marker);
}
scene.add(supportMarkers);
const anchorMarkers = new THREE.Group();
anchorMarkers.visible = false;
const anchorMarker = new THREE.EdgesGeometry(new THREE.PlaneGeometry(5.7, 2.85)).rotateX(-Math.PI/2);
const anchorMaterial = new THREE.LineBasicMaterial({color: '#00745e'});
for (const [x, y] of [[13.4,17.6], [45,17.6], [78,13.4], [93.5,13.4]]) {
  for (const side of [-1,1]) {
    const marker = new THREE.LineSegments(anchorMarker, anchorMaterial);
    marker.position.set(x, 24.28, y * side);
    anchorMarkers.add(marker);
  }
}
scene.add(anchorMarkers);

function fit() {
  const width = stage.clientWidth;
  const height = stage.clientHeight;
  const ratio = width / height;
  const size = Math.max(span, spanWidth / ratio) / 2;
  camera.left = -size * ratio; camera.right = size * ratio;
  camera.top = size; camera.bottom = -size;
  camera.updateProjectionMatrix();
  renderer.setSize(width, height, false);
}
new ResizeObserver(fit).observe(stage);

function aim() {
  const detail = view === 'sensor';
  const exploded = view === 'exploded';
  const anchors = view === 'anchors';
  const supportLevel = {lidSupports: 2, caseSupports: 1, anchors: 1}[view];
  anchorMarkers.visible = anchors;
  supportMarkers.visible = !anchors && supportLevel !== undefined;
  supportMarkers.position.y = supportLevel === 2 ? 40.95 : 18.95;
  levels[0].position.y = exploded ? -25 : 0;
  levels[2].position.y = exploded ? 35 : 0;
  levels.forEach((level, index) => {
    level.visible = supportLevel === undefined || index === supportLevel;
    for (const item of level.children) item.visible = !item.userData.reference || exploded || (anchors && ['esp', 'regulador'].includes(item.name));
  });
  const centerHeight = supportLevel === 2 ? 40 : supportLevel === 1 ? 20 : 24;
  controls.target.set(detail ? 137 : 87, detail ? 32.2 : centerHeight, detail ? -24 : 0);
  span = detail ? 36 : exploded ? 155 : 104;
  spanWidth = detail ? 58 : 210;
  camera.zoom = 1;
  const direction = {
    exploded: new THREE.Vector3(.42,.76,-1.24),
    orbit: new THREE.Vector3(.66,.78,-1.24),
    top: new THREE.Vector3(0,1,-.0001),
    side: new THREE.Vector3(0,.0001,-1),
    sensor: new THREE.Vector3(0,.03,-1),
    anchors: new THREE.Vector3(.02,1,-.18),
    lidSupports: new THREE.Vector3(.015,-1,-.14),
    caseSupports: new THREE.Vector3(.015,-1,-.14)
  }[view];
  camera.position.copy(controls.target).addScaledVector(direction.normalize(), 365);
  controls.update();
  fit();
}

async function load(path) {
  if (!objects.has(path)) {
    objects.set(path, (async () => {
      const encoded = globalThis.australMeshes?.[path];
      const archive = encoded
        ? new Blob([Uint8Array.from(atob(encoded), ch => ch.charCodeAt(0))])
        : null;
      const meshFile = archive
        ? await new Response(archive.stream().pipeThrough(new DecompressionStream('gzip'))).blob()
        : null;
      const url = meshFile ? URL.createObjectURL(meshFile) : path;
      const mesh = await loader.loadAsync(url);
      mesh.rotateX(-Math.PI / 2);
      return {url, mesh};
    })().catch((error) => {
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
    const meshes = await Promise.all(pieces.map(([name,,, reference]) => load((reference ? 'referencias/' : 'stl/') + name + '.stl')));
    if (id !== version) return;
    levels.forEach((level) => level.clear());
    meshes.forEach(({mesh, url}, i) => {
      const [name,, level, reference] = pieces[i];
      const object = new THREE.Mesh(mesh, colors[i]);
      object.name = name;
      object.userData.reference = reference;
      levels[level].add(object);
      if (!reference) {
        const link = el(name);
        link.href = url;
        link.download = 'compacta-v' + selected + '-' + name + '.stl';
      }
    });
    const info = manifest[selected];
    el('detail').textContent = 'V' + selected + ' · ' + info.desc;
    el('stats').textContent = Math.floor(info.seconds / 3600) + ' h ' + Math.floor(info.seconds % 3600 / 60) + ' min · ' + num.format(info.mass) + ' g de PETG estimados';
    el('state').hidden = true;
    el('fallback').hidden = true;
    el('orbit-hint').hidden = false;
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
bind('[data-view]', ({view: key}) => { view = key; aim(); });
renderer.setAnimationLoop(() => { controls.update(); renderer.render(scene, camera); });
(async () => {
  manifest = globalThis.australInfo ?? await fetch('./manifest.json').then((response) => response.json());
  await show();
})().catch(() => { el('state').textContent = 'Não foi possível carregar a comparação.'; });
