import * as THREE from 'three';

export function createLighting(scene: THREE.Scene): void {
  scene.add(new THREE.AmbientLight(0xfff0d5, 1.7));
  scene.add(new THREE.HemisphereLight(0xd9edff, 0x5f4933, 2.1));

  const keyLight = new THREE.DirectionalLight(0xffdfb0, 2.6);
  keyLight.position.set(5, 9, 6);
  scene.add(keyLight);

  const fillLight = new THREE.DirectionalLight(0xc4dcff, 1.1);
  fillLight.position.set(-6, 4, -5);
  scene.add(fillLight);
}
