#!/usr/bin/env python3
"""Reserve a unique Austral revision number on the shared remote."""
import re
import subprocess
from pathlib import Path

def git(*args):
    return subprocess.run(['git', *args], check=True, text=True, capture_output=True).stdout

root = Path(git('rev-parse', '--show-toplevel').strip())
git('fetch', '--all', '--tags')
used = set()
refs = git('for-each-ref', '--format=%(refname)', 'refs/heads', 'refs/remotes').splitlines()
for ref in refs:
    paths = git('ls-tree', '-d', '--name-only', ref, 'device/modelagem-3d/versoes/')
    used.update(int(n) for n in re.findall(r'/v(\d+)', paths))
for path in re.findall(r'^worktree (.+)$', git('worktree', 'list', '--porcelain'), re.MULTILINE):
    versions = Path(path) / 'device/modelagem-3d/versoes'
    if versions.is_dir():
        for entry in versions.iterdir():
            match = re.match(r'v(\d+)', entry.name)
            if match:
                used.add(int(match.group(1)))
reservations = git('ls-remote', '--tags', 'origin', 'refs/tags/austral-revisao-*')
used.update(int(n) for n in re.findall(r'austral-revisao-(\d+)', reservations))
base = git('rev-parse', 'HEAD').strip()
while True:
    number = max(used, default=0) + 1
    ref = f'refs/tags/austral-revisao-{number}'
    result = subprocess.run(['git', 'push', f'--force-with-lease={ref}:', 'origin', f'{base}:{ref}'], cwd=root, text=True, capture_output=True)
    if result.returncode == 0:
        print(f'V{number} reservada em {ref}, base {base}')
        break
    if not git('ls-remote', 'origin', ref).strip():
        raise SystemExit(f'Não foi possível reservar {ref}. {result.stderr.strip()}')
    used.add(number)
