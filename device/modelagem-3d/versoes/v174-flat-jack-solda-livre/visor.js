import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { STLLoader } from 'three/addons/loaders/STLLoader.js';

const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.setClearColor(0xedf1f0);
document.querySelector('#view').append(renderer.domElement);

const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(38, 1, 0.1, 3000);
camera.position.set(245, -250, 210);
camera.up.set(0, 0, 1);
const controls = new OrbitControls(camera, renderer.domElement);
controls.target.set(87, 0, 15);
controls.enableDamping = true;
scene.add(new THREE.HemisphereLight(0xffffff, 0x82938f, 2));
const light = new THREE.DirectionalLight(0xffffff, 2);
light.position.set(100, -100, 200);
scene.add(light);

const parts = {};
const loader = new STLLoader();
const probeXs = [15, 54, 120, 159];
const probeColors = [0x267b79, 0x387f9b, 0xc17b32, 0x8d6397];
const cableColors = [0x252b29, 0x3a4440, 0x252b29, 0x3a4440];

Promise.all(['base.stl', 'tampa.stl', 'jack-referencia.stl'].map(file => loader.loadAsync(file))).then(geometries => {
  const names = ['base', 'lid', 'jack'];
  const colors = [0x294f4d, 0x65a29c, 0x252c2b];
  geometries.forEach((geometry, index) => {
    geometry.computeVertexNormals();
    const mesh = new THREE.Mesh(geometry, new THREE.MeshStandardMaterial({ color: colors[index], roughness: 0.55, side: THREE.DoubleSide }));
    scene.add(mesh);
    parts[names[index]] = mesh;
  });

  probeXs.forEach((x, index) => {
    const probe = new THREE.Mesh(new THREE.CylinderGeometry(1.75, 1.75, 8, 16), new THREE.MeshStandardMaterial({ color: probeColors[index] }));
    probe.rotation.x = Math.PI / 2;
    probe.position.set(x, -30.4, 10.6);
    scene.add(probe);
    parts[`probe-${index + 1}`] = probe;

    const points = [
      new THREE.Vector3(x, -34.4, 10.6),
      new THREE.Vector3(x, -44, 12.6),
      new THREE.Vector3(x + (index - 1.5) * 7, -58, 14.6),
      new THREE.Vector3(x + (index - 1.5) * 7, -73, 6 + index * 2)
    ];
    const cable = new THREE.Mesh(
      new THREE.TubeGeometry(new THREE.CatmullRomCurve3(points), 24, 1.05, 8, false),
      new THREE.MeshStandardMaterial({ color: cableColors[index], roughness: 0.65 })
    );
    scene.add(cable);
    parts[`cable-${index + 1}`] = cable;
  });

  document.querySelector('#status').textContent = 'Arraste para girar. A tampa retém o jack já soldado fora da carcaça.';
  document.querySelectorAll('[data-part]').forEach(control => {
    parts[control.dataset.part].visible = control.checked;
    control.addEventListener('change', () => { parts[control.dataset.part].visible = control.checked; });
  });
  document.querySelector('#explode').addEventListener('input', updateExplode);
  updateExplode();
}).catch(error => {
  document.querySelector('#status').textContent = `Falha ao carregar as malhas: ${error.message}`;
});

function updateExplode() {
  if (!parts.lid) return;
  const amount = Number(document.querySelector('#explode').value) / 100;
  document.querySelector('#explode-value').value = `${Math.round(amount * 100)}%`;
  parts.lid.position.z = amount * 46;
  parts.jack.position.z = amount * 30;
  for (let index = 1; index <= 4; index++) {
    parts[`probe-${index}`].position.z = 10.6 - amount * 20;
    parts[`cable-${index}`].position.z = -amount * 20;
  }
}

function resize() {
  const view = document.querySelector('#view');
  const height = innerHeight - view.getBoundingClientRect().top;
  renderer.setSize(innerWidth, height);
  camera.aspect = innerWidth / height;
  camera.updateProjectionMatrix();
}
addEventListener('resize', resize);
resize();
renderer.setAnimationLoop(() => { controls.update(); renderer.render(scene, camera); });
