import { readFile, readdir, mkdir, writeFile } from 'node:fs/promises';
import { dirname, extname, relative, resolve, sep } from 'node:path';
import { createOpenSCAD } from 'openscad-wasm';

const [sourceRoot, library, input, mode, output] = process.argv.slice(2);
const entry = relative(resolve(sourceRoot), resolve(input));
if (entry === '..' || entry.startsWith('..' + sep) || extname(entry) !== '.scad') {
  throw new Error('O arquivo .scad precisa estar dentro de CAD_ROOT.');
}
if (!/^\d+$/.test(mode) || extname(output).toLowerCase() !== '.stl') {
  throw new Error('Informe um modo numérico e uma saída .stl.');
}

const app = (await createOpenSCAD({
  noInitialRun: true,
  print: console.log,
  printErr: console.error,
})).getInstance();
const fs = app.FS;
const modelExtensions = new Set(['.scad', '.stl', '.svg', '.dxf', '.off', '.3mf']);
const ignored = new Set(['BOSL2', 'node_modules', 'outputs']);
const visited = [];

async function copyTree(source, target, libraryFiles = false) {
  fs.mkdir(target);
  if (!libraryFiles) visited.push(target);
  for (const item of await readdir(source, { withFileTypes: true })) {
    if (item.name.startsWith('.') || ignored.has(item.name)) continue;
    const disk = resolve(source, item.name);
    const virtual = target + '/' + item.name;
    if (item.isDirectory()) {
      if (!libraryFiles) await copyTree(disk, virtual);
    } else if (item.isFile() && (libraryFiles ? extname(item.name) === '.scad' : modelExtensions.has(extname(item.name)))) {
      fs.writeFile(virtual, await readFile(disk));
    }
  }
}

await copyTree(library, '/BOSL2', true);
await copyTree(sourceRoot, '/models');
for (const folder of visited) fs.symlink('/BOSL2', folder + '/BOSL2');
const status = app.callMain([
  '--backend', 'Manifold', '--export-format', 'binstl',
  '-D', 'modo=' + mode, '-o', '/result.stl', '/models/' + entry.split(sep).join('/'),
]);
if (status) process.exit(status);
const result = fs.readFile('/result.stl', { encoding: 'binary' });
const header = new DataView(result.buffer, result.byteOffset, result.byteLength);
if (result.length < 134 || 84 + header.getUint32(80, true) * 50 !== result.length) {
  throw new Error('O OpenSCAD não gerou um STL binário válido.');
}
await mkdir(dirname(resolve(output)), { recursive: true });
await writeFile(output, result);
console.log('STL binário salvo em', resolve(output));
