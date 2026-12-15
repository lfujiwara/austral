# Modelagem 3D do Austral

Abra o checkout do Austral como projeto local. Trabalhe em `device/modelagem-3d`. O [estado do fluxo](STATUS.md) registra a revisão de referência e as verificações.

## Gerar o case atual

```sh
cd device/modelagem-3d
./dev case-v23
```

O comando exporta o corpo, a tampa das pilhas, a tampa da eletrônica e as buchas em STL binário. O Blender gera as vistas fechada, aberta e dos encaixes em `outputs/case-v23/`. O [arquivo da cena](case-v23.json) define as peças, os materiais, as luzes e as câmeras.

O projeto mecânico fica em `case-termometro/`. Nesse checkout local estão o histórico Git, `INSTRUCOES.md`, `STATUS.md` e as revisões de `versoes/`. O Git do Austral guarda os comandos, as cenas e as novas revisões numeradas em `versoes/`. Para preparar outra máquina, clone uma cópia do repositório mecânico dentro de `device/modelagem-3d/case-termometro`.

## Revisões no Austral

- [v42 base e v43 compacta com malha orgânica](versoes/v42-v43-malha-ossea/README.md)

## Ferramentas

```sh
./dev setup
./dev cad case-termometro/versoes/v23-tampa-pilhas-com-trava/case_v23.scad 0 outputs/corpo.stl
./dev render case-v23.json
./dev slice
```

- `setup` instala o OpenSCAD WASM e a revisão fixada do BOSL2. Use Node 20 ou mais recente, npm e Git. O Blender e o QIDI Studio são aplicativos locais. [OpenSCAD WASM](https://www.npmjs.com/package/openscad-wasm/v/0.0.4) · [BOSL2](https://github.com/BelfrySCAD/BOSL2/tree/556023bf7e540aae9f44b29bf00dd2ce3b8af02e)
- `cad` recebe o caminho do SCAD, o valor de `modo` e o STL de saída. Use `CAD_ROOT` se o modelo referenciar arquivos acima da própria pasta.
- `render` recebe uma cena JSON e uma pasta de saída opcional. Os caminhos dos STL são relativos ao JSON. As posições usam milímetros e as rotações usam graus. Cada vista pode mover ou ocultar peças. O limite padrão é de quatro threads.
- `slice` usa o QIDI Studio com três perfis locais em `.work/qidi/`, chamados `machine.json`, `process.json` e `filament.json`. Sem argumentos, fatia a mesa geométrica de referência da v23. Para outra peça ou bandeja, passe um STL binário ou um 3MF geométrico. O resultado fica em `outputs/fatiamento/`. Os 3MF já fatiados do histórico estão disponíveis para abrir diretamente no QIDI Studio.

Use `BLENDER`, `QIDI_STUDIO`, `BOSL2_DIR`, `QIDI_PROFILES_DIR` ou `RENDER_THREADS` para adaptar os caminhos e o uso de CPU. Os logs ficam em `.work/logs/`. O fatiamento gera arquivos locais para conferência.
