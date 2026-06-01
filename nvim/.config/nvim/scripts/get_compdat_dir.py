#!/usr/bin/python3

from pathlib import Path
from sys import argv

cwd = Path(argv[1]).resolve()

with open(cwd / '.clangd', 'r') as fobj:
    for line in fobj.readlines():
        p = line.strip().split()
        if p[0] == 'CompilationDatabase:':
            print(cwd / p[1])

