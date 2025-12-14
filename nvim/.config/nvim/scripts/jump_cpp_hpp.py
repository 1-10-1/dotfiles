#!/usr/bin/python3

import sys
from pathlib import Path

cwd = Path.cwd()
cur_file = Path(sys.argv[1]).relative_to(cwd)

if (cwd / 'src').exists():
    if cur_file.suffix == '.cpp':
        parents = [p.name for p in cur_file.parents[:-2]][::-1]
        include_root = list((cwd / 'include').glob('*/'))[0]  # Usually, the include dir should have a single root folder
        print(cwd / 'include' / include_root / '/'.join(parents) / f'{cur_file.stem}.hpp')
    elif cur_file.suffix == '.hpp':
        parents = [p.name for p in cur_file.parents[:-3]][::-1]
        print(cwd / 'src' / '/'.join(parents) / f'{cur_file.stem}.cpp')
else:
    # TODO: What if source file aren't organised this way?
    print(cwd / cur_file)

