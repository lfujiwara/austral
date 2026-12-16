import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { STLLoader } from 'three/addons/loaders/STLLoader.js';
const stage = document.querySelector('#scene');
const renderer = new THREE.WebGLRenderer({antialias:true});
renderer.setPixelRatio(Math.min(devicePixelRatio,2));
renderer.setClearColor('#e7edef');
stage.append(renderer.domElement);
const scene = new THREE.Scene();
scene.add(new THREE.HemisphereLight(0xffffff,0x778d91,2.1));
const light = new THREE.DirectionalLight(0xffffff,2.2);
light.position.set(80,180,160);scene.add(light);
const camera = new THREE.PerspectiveCamera(38,1,.1,2000);
const controls = new OrbitControls(camera,renderer.domElement);
controls.target.set(87,18,-23);camera.position.set(260,225,340);controls.update();
const group=new THREE.Group();scene.add(group);
const loader=new STLLoader();
const pieces=[
 ['stl/corpo.stl',0x346775,0],['stl/tampa.stl',0xc4d0d4,1],
 ['referencias/pilhas.stl',0x5c9c78,0],['referencias/eletronica.stl',0x466967,0],
 ['referencias/fios.stl',0xcd7642,0],['referencias/sondas.stl',0xc49b73,0],
 ['referencias/contatos.stl',0x929ba0,0]
];
const levels=[new THREE.Group(),new THREE.Group()];group.add(...levels);
async function load(path) {
 const data=globalThis.flatData?.[path];
 if(!data) return loader.loadAsync(path);
 const bytes=Uint8Array.from(atob(data),c=>c.charCodeAt(0));
 const raw=await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))).arrayBuffer();
 if(path==='stl/corpo.stl'||path==='stl/tampa.stl') {
  const link=document.querySelector(path.includes('corpo')?'#corpo':'#tampa');
  link.href=URL.createObjectURL(new Blob([raw],{type:'model/stl'}));
 }
 return loader.parse(raw);
}
Promise.all(pieces.map(async ([path,color,layer])=>{
 const g=await load(path);g.rotateX(-Math.PI/2);
 const m=new THREE.Mesh(g,new THREE.MeshStandardMaterial({color,roughness:.7}));
 levels[layer].add(m);
})).then(()=>{document.querySelector('#state').hidden=true}).catch(()=>{document.querySelector('#state').textContent='Não foi possível carregar os STLs.'});
function resize(){const w=stage.clientWidth,h=stage.clientHeight;camera.aspect=w/h;camera.updateProjectionMatrix();renderer.setSize(w,h)}
new ResizeObserver(resize).observe(stage);
document.querySelector('#explodir').addEventListener('click',()=>{const b=document.querySelector('#explodir');const active=b.getAttribute('aria-pressed')==='true';b.setAttribute('aria-pressed',String(!active));levels[1].position.y=active?0:35});
renderer.setAnimationLoop(()=>{controls.update();renderer.render(scene,camera)});
