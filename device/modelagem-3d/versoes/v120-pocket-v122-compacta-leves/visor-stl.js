import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { STLLoader } from 'three/addons/loaders/STLLoader.js';

const el = (id) => document.getElementById(id);
const stage = el('viewport');
const renderer = new THREE.WebGLRenderer({antialias:true});
renderer.setPixelRatio(Math.min(devicePixelRatio,2));
renderer.setClearColor('#e7eeee');
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.domElement.setAttribute('aria-label','STL das peças na mesa');
stage.prepend(renderer.domElement);

const scene = new THREE.Scene();
const camera = new THREE.OrthographicCamera(-165,165,165,-165,.1,1200);
const ctl = new OrbitControls(camera,renderer.domElement);
ctl.enableDamping = true;
ctl.minZoom = .7;
ctl.maxZoom = 8;
const sun = new THREE.DirectionalLight(0xffffff,2.1);
sun.position.set(90,220,85);
const bounce = new THREE.DirectionalLight(0xe7f5ff,.9);
bounce.position.set(-110,48,-130);
scene.add(sun,bounce,new THREE.HemisphereLight(0xf5ffff,0x9babab,1.55));
const grid = new THREE.GridHelper(270,27,0x8ca6a9,0xc5d4d4);
grid.position.set(135,-.22,-135);
scene.add(grid);
const plate = new THREE.Mesh(new THREE.PlaneGeometry(270,270),new THREE.MeshBasicMaterial({color:'#d9e3e3'}));
plate.rotation.x=-Math.PI/2;
plate.position.set(135,-.29,-135);
scene.add(plate);
const material = new THREE.MeshStandardMaterial({color:'#226d71',roughness:.65,metalness:0});
const loader = new STLLoader();
const designs = new Map();
let view = 'orbit';
let serial = 0;
let mesh;
let meta;

function resize() {
  const w=stage.clientWidth;
  const h=stage.clientHeight;
  const ratio=w/h;
  const size=165/Math.min(1,ratio);
  camera.left=-size*ratio; camera.right=size*ratio;
  camera.top=size; camera.bottom=-size;
  camera.updateProjectionMatrix();
  renderer.setSize(w,h,false);
}
new ResizeObserver(resize).observe(stage);

function aim() {
  ctl.target.set(135,0,-135);
  camera.zoom=1;
  const direction=view==='top' ? new THREE.Vector3(0,1,.0001) : new THREE.Vector3(.54,1.37,1.22);
  camera.position.copy(ctl.target).addScaledVector(direction.normalize(),480);
  ctl.update();
  resize();
}

function address(name) {
  const asset=globalThis.australMeshes?.[name];
  if (!asset) return `./mesas/${name}.stl`;
  const bytes=Uint8Array.from(atob(asset),(character)=>character.charCodeAt(0));
  return URL.createObjectURL(new Blob([bytes],{type:'model/stl'}));
}
async function display() {
  const id=++serial;
  const key=el('plate').value;
  el('message').hidden=false;
  el('message').textContent='Carregando as malhas…';
  try {
    if (!designs.has(key)) {
      const url=address(key);
      const geometry=await loader.loadAsync(url);
      geometry.rotateX(-Math.PI/2);
      designs.set(key,{url,geometry});
    }
    if (id!==serial) return;
    const selected=designs.get(key);
    if (mesh) scene.remove(mesh);
    mesh=new THREE.Mesh(selected.geometry,material);
    scene.add(mesh);
    el('download').href=selected.url;
    el('download').download=`${key}.stl`;
    el('metrics').textContent=meta[key];
    el('message').hidden=true;
    document.documentElement.dataset.stl=key;
    aim();
  } catch (error) {
    console.error(error);
    el('message').textContent='Não foi possível carregar o STL.';
  }
}
for(const button of document.querySelectorAll('[data-view]')) button.addEventListener('click',()=>{
  view=button.dataset.view;
  for(const b of document.querySelectorAll('[data-view]')) b.setAttribute('aria-pressed', b===button);
  aim();
});
el('plate').addEventListener('change',display);
renderer.setAnimationLoop(()=>{
  ctl.update();
  renderer.render(scene,camera);
});
(async()=>{
  meta=globalThis.australMeshInfo ?? await fetch('./mesas/manifest.json').then(r=>r.json());
  await display();
})().catch(error=>{
  console.error(error);
  el('message').textContent='Não foi possível abrir os dados da bandeja.';
});
