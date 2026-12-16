import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

const get = (id) => document.getElementById(id);
const stage = get('stage');
const message = get('message');
const number = new Intl.NumberFormat('pt-BR', {maximumFractionDigits: 1});
const models = new Map();
const loader = new GLTFLoader();
const annotationGroups = ['pilhas', 'circuito', 'contatos'];
const annotationNames = new Set(['pilhas', 'esp32', 'regulador', 'sondas', 'sondas-lateral', 'ponte', 'terminais', 'trava-rabicho', 'trava-terminais']);
const params = new URLSearchParams(window.location.search);
let layout = ['ao-lado','em-cima'].includes(params.get('layout')) ? params.get('layout') : 'detalhe';
let view = 'orbit';
let current;
let manifest;
let request = 0;
let frameWidth = 200;
let frameHeight = 155;
let renderer;

try {
  renderer = new THREE.WebGLRenderer({antialias: true, alpha: false});
} catch (error) {
  message.textContent = 'A visualização 3D requer um navegador com WebGL.';
  throw error;
}
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.outputColorSpace = THREE.SRGBColorSpace;
renderer.setClearColor('#e8eeee');
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 1.02;
renderer.domElement.setAttribute('aria-label', 'Modelo 3D da Austral');
stage.prepend(renderer.domElement);

const scene = new THREE.Scene();
const camera = new THREE.OrthographicCamera(-100, 100, 100, -100, .1, 2000);
const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.dampingFactor = .12;
controls.minZoom = .65;
controls.maxZoom = 6;
const light = new THREE.DirectionalLight(0xffffff, 1.95);
light.position.set(100, 160, 115);
const fill = new THREE.DirectionalLight(0xe5f3ff, .90);
fill.position.set(-140, 58, -65);
scene.add(new THREE.HemisphereLight(0xf9ffff, 0xaab0af, 1.60), light, fill);
const grid = new THREE.GridHelper(440, 44, 0xaebfbe, 0xcad6d5);
grid.position.set(85, -1.05, -26);
grid.material.transparent = true;
grid.material.opacity = .55;
scene.add(grid);

function resize() {
  const width = stage.clientWidth;
  const height = stage.clientHeight;
  const aspect = width / height;
  const heightWithMargin = Math.max(frameHeight, frameWidth / aspect) * 1.15;
  camera.left = -heightWithMargin * aspect / 2;
  camera.right = heightWithMargin * aspect / 2;
  camera.top = heightWithMargin / 2;
  camera.bottom = -heightWithMargin / 2;
  camera.updateProjectionMatrix();
  renderer.setSize(width, height, false);
}
new ResizeObserver(resize).observe(stage);

function sectionAmount() {
  return Number(get('explode').value);
}

function placePieces() {
  if (!current) return;
  const size = sectionAmount();
  get('spread').value = current.info.detail ? `${Math.round(size/65*100)}%` : `${size} mm`;
  for (const item of current.items) {
    const {group} = item.meta;
    const shell = get('shell').checked;
    item.mesh.visible = shell || !['base', 'corte'].includes(group);
    item.mesh.position.copy(item.start);
    if (group === 'circuito') {
      const travel = size / 1000;
      if (current.info.lateral) item.mesh.position.z -= travel;
      else item.mesh.position.y += travel;
    }
    if (current.info.detail && (item.name === 'trava-rabicho' || item.name === 'trava-terminais')) item.mesh.position.y -= size/2800;
    if (current.info.detail && group === 'lacre') item.mesh.position.y += size/3500;
    if (!current.info.detail && group === 'lacre' && current.info.lateral) item.mesh.position.y += size/1800;
    if (group === 'fios' && size > 1) item.mesh.visible = false;
  }
  current.scene.updateMatrixWorld(true);
}

function aim(resetZoom = true) {
  if (!current) return;
  const bounds = new THREE.Box3();
  for (const {mesh} of current.items) {
    if (mesh.visible) bounds.union(new THREE.Box3().setFromObject(mesh));
  }
  const center = bounds.getCenter(new THREE.Vector3());

  if (resetZoom) camera.zoom = 1;
  const direction = {
    orbit: current.info.detail ? new THREE.Vector3(.26, -.82, 1.32) : new THREE.Vector3(1.01, .95, 1.27),
    top: new THREE.Vector3(0, 1, .0001),
    front: new THREE.Vector3(1, .0001, 0)
  }[view];
  controls.target.copy(center);
  camera.position.copy(center).addScaledVector(direction.normalize(), 355);
  controls.update();
  camera.updateMatrixWorld(true);
  const right = new THREE.Vector3().setFromMatrixColumn(camera.matrixWorld, 0);
  const up = new THREE.Vector3().setFromMatrixColumn(camera.matrixWorld, 1);
  const size = bounds.getSize(new THREE.Vector3());
  const projection = (axis) => Math.abs(axis.x)*size.x + Math.abs(axis.y)*size.y + Math.abs(axis.z)*size.z;
  frameWidth = Math.max(64, projection(right));
  frameHeight = Math.max(64, projection(up));
  resize();
}

function updateControls() {
  for (const b of document.querySelectorAll('[data-layout]')) b.setAttribute('aria-pressed', b.dataset.layout === layout);
  for (const b of document.querySelectorAll('[data-view]')) b.setAttribute('aria-pressed', b.dataset.view === view);
}

function modelUrl(key) {
  if (globalThis.australGlb?.[key]) {
    const bytes = Uint8Array.from(atob(globalThis.australGlb[key]), (character) => character.charCodeAt(0));
    return URL.createObjectURL(new Blob([bytes], {type: 'model/gltf-binary'}));
  }
  return `./modelos/${key}.glb`;
}

async function load(key) {
  if (models.has(key)) return models.get(key);
  const url = modelUrl(key);
  const model = await loader.loadAsync(url);
  model.scene.scale.setScalar(1000);
  const items = [];
  model.scene.traverse((mesh) => {
    if (!mesh.isMesh || !manifest.parts[mesh.name]) return;
    items.push({name: mesh.name, mesh, start: mesh.position.clone(), meta: manifest.parts[mesh.name]});
  });
  if (!items.length) throw new Error('O GLB não contém as peças da configuração.');
  const result = {scene: model.scene, items, info: manifest.models[key], url, key};
  models.set(key, result);
  return result;
}

async function change(resetCamera = true) {
  if (!manifest) return;
  const sequence = ++request;
  const key = `${get('variant').value}-${layout}`;
  updateControls();
  message.hidden = false;
  message.textContent = 'Carregando o modelo…';
  try {
    const result = await load(key);
    if (sequence !== request) return;
    if (current) scene.remove(current.scene);
    current = result;
    grid.visible = !result.info.detail;
    scene.add(result.scene);
    get('explode').value = result.info.detail ? 31 : result.info.lateral ? 0 : 32;
    get('zoom-label').textContent = result.info.detail ? 'Separar fechamento' : 'Separar eletrônica';
    get('description').textContent = result.info.detail
      ? 'Ponta interna à esquerda e frente à direita. Em cada ponta, o rasgo recebe só o fio. A mola e a espiral se apoiam na face da base.'
      : result.info.lateral
      ? 'Espaço dedicado ao lado do pack, com as quatro saídas de sonda na parede externa.'
      : 'O suporte da eletrônica fica sobre o pack. Afaste o suporte para inspecionar as pilhas e os contatos.';
    get('dimensions').textContent = (result.info.detail ? manifest.models[`${get('variant').value}-em-cima`].dimensions : result.info.dimensions).map(number.format).join(' × ');
    const alternate = manifest.models[`${get('variant').value}-${result.info.lateral ? 'em-cima' : 'ao-lado'}`].dimensions;
    const delta = result.info.dimensions.map((v, i) => v - alternate[i]);
    get('delta').textContent = result.info.detail ? 'As duas pontas aparecem aproximadas nesta vista em corte.' : result.info.lateral
      ? `Reduz a altura em ${number.format(Math.abs(delta[2]))} mm e ocupa ${number.format(delta[1])} mm a mais de largura.`
      : `Ocupa ${number.format(Math.abs(delta[1]))} mm a menos de largura e acrescenta ${number.format(delta[2])} mm de altura.`;
    get('download').href = result.url;
    get('download').download = `${key}.glb`;
    placePieces();
    if (resetCamera) aim();
    message.hidden = true;
    document.documentElement.dataset.model = key;
  } catch (error) {
    if (sequence === request) message.textContent = 'Não foi possível abrir o modelo. Abra o arquivo interativo completo ou baixe o GLB.';
    console.error(error);
  }
}

const labels = get('labels');
const tagPool = Array.from({length: 8}, () => {
  const label = document.createElement('span');
  label.className = 'tag';
  label.hidden = true;
  labels.append(label);
  return label;
});

function positionLabels() {
  const active = get('tags').checked && current;
  let index = 0;
  if (active) for (const item of current.items) {
    if (!item.mesh.visible || !annotationGroups.includes(item.meta.group) || !annotationNames.has(item.name)) continue;
    const center = new THREE.Box3().setFromObject(item.mesh).getCenter(new THREE.Vector3());
    center.y += item.meta.group === 'contatos' ? 4 : 7;
    center.project(camera);
    if ([center.x, center.y, center.z].some((v) => Math.abs(v) > .98)) continue;
    const label = tagPool[index++];
    label.textContent = item.meta.label;
    label.style.left = `${(1 + center.x) * 50}%`;
    label.style.top = `${(1 - center.y) * 50}%`;
    label.hidden = false;
  }
  for (let i = index; i < tagPool.length; i++) tagPool[i].hidden = true;
}

for (const button of document.querySelectorAll('[data-layout]')) button.addEventListener('click', () => {
  if (layout === button.dataset.layout) return;
  layout = button.dataset.layout;
  change();
});
for (const button of document.querySelectorAll('[data-view]')) button.addEventListener('click', () => {
  view = button.dataset.view;
  updateControls();
  aim();
});
get('variant').value = params.get('carcaca') === 'pocket' ? 'pocket' : 'compacta';
get('variant').addEventListener('change', () => change());
for (const id of ['explode', 'shell']) get(id).addEventListener('input', () => {
  placePieces();
  aim(false);
});

renderer.setAnimationLoop(() => {
  controls.update();
  renderer.render(scene, camera);
  positionLabels();
});
(async () => {
  manifest = globalThis.australManifest ?? await fetch('./manifest.json').then((r) => {
    if (!r.ok) throw new Error('Arquivo de modelos indisponível');
    return r.json();
  });
  await change();
})().catch((error) => {
  message.textContent = 'Não foi possível carregar os dados dos modelos.';
  console.error(error);
});
