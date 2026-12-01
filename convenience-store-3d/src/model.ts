import * as THREE from "three";
import { GLTFLoader } from "three/addons/loaders/GLTFLoader.js";
import { DRACOLoader } from "three/addons/loaders/DRACOLoader.js";
import type { createCamera } from "./camera";
import { createNavigation } from "./navigation";
import { createCrowd, type Crowd } from "./character";

type CameraRig = ReturnType<typeof createCamera>;
type StatusCallback = (
  state: "loading" | "ready" | "error",
  message: string,
) => void;

export function loadStoreModel(
  scene: THREE.Scene,
  cameraRig: CameraRig,
  setStatus: StatusCallback,
  setCharacters: (crowd: Crowd) => void,
): void {
  const { setInitialView } = cameraRig;
  const loader = new GLTFLoader();
  const dracoLoader = new DRACOLoader();
  dracoLoader.setDecoderPath(
    "https://www.gstatic.com/draco/versioned/decoders/1.5.7/",
  );
  loader.setDRACOLoader(dracoLoader);

  setStatus("loading", "Carregando modelo…");
  loader.load(
    `${import.meta.env.BASE_URL}models/convenience-store.glb`,
    (gltf) => {
      const model = gltf.scene;
      const bounds = new THREE.Box3().setFromObject(model);
      const center = bounds.getCenter(new THREE.Vector3());
      const size = bounds.getSize(new THREE.Vector3());
      model.position.sub(center);
      scene.add(model);
      model.updateMatrixWorld(true);

      model.traverse((object) => {
        if (object instanceof THREE.Mesh)
          console.info("[Modelo 3D] Mesh:", object.name || "(sem nome)");
      });

      // Use the requested inspection position and face toward the store interior.
      const cameraPosition = new THREE.Vector3(-5.86, -0, 1.84);
      const cameraTarget = new THREE.Vector3(-3.86, -0.6, 1.84);
      setInitialView(cameraPosition, cameraTarget, size);
      setStatus("ready", "Modelo carregado.");

      setStatus("loading", "Preparando personagens…");
      Promise.resolve().then(() => {
        const navigation = createNavigation(model);
        cameraRig.setNavigation(navigation);
        return createCrowd(scene, navigation, cameraRig.camera.position);
      })
        .then((crowd) => {
          setCharacters(crowd);
          setStatus("ready", "");
        })
        .catch((error: unknown) => {
          console.error("Não foi possível carregar os personagens:", error);
          setStatus("error", "Não foi possível carregar os NPCs.");
        });
    },
    undefined,
    (error) => {
      console.error(
        "Não foi possível carregar /models/convenience-store.glb:",
        error,
      );
      setStatus(
        "error",
        "Modelo não encontrado. Coloque convenience-store.glb em public/models/.",
      );
    },
  );
}
