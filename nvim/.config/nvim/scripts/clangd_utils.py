#!/usr/bin/python3

import sys
from pathlib import Path

cwd = Path.cwd()
clangd = cwd / '.clangd'
current_conf = cwd

if not clangd.exists():
    exit(0)

with open(clangd, 'r') as fobj:
    clangd_contents = fobj.readlines()
    for line in clangd_contents:
        if line.strip().startswith('CompilationDatabase'):
            current_conf = (cwd / line.strip().split(' ')[1]).resolve()
            break
    else:
        print('Missing compilation database key in .clangd', file=sys.stderr)
        exit(1)

if not current_conf.exists():
    print(f'{current_conf} does not exist', file=sys.stderr)
    exit(1)

if 'query' in sys.argv:
    print(current_conf.name)
    exit(0)

available_confs = list(current_conf.parent.glob('*/'))

next_conf = available_confs[(available_confs.index(current_conf) + 1) % len(available_confs)]

for i, line in enumerate(clangd_contents):
    if line.strip().split(' ')[0] == 'CompilationDatabase:':
        clangd_contents[i] = line.split(': ')[0] + ': ' + str(next_conf.relative_to(cwd)) + '\n'

with open(clangd, 'w') as fobj:
    fobj.writelines(clangd_contents)

print(next_conf.name)

