#!/usr/bin/python3

import sys
from pathlib import Path

conf_path = Path.cwd() / '.clang-tidy'
checks = sys.argv[1:]

with open(conf_path, 'r+') as fobj:
    checks_present = False
    in_checks = False
    new_lines: list[str] = []

    for i, line in enumerate(fobj.readlines()):
        if in_checks:
            if line[0].isalpha():  # Exitting the checks block, inserting here
                for check in checks:
                    new_lines.append(f"  - -{check}\n")
                    print(f"Excluded {check} from clang-tidy")
                in_checks = False
        elif line == "Checks:\n":
            in_checks = True
            checks_present = True
        new_lines.append(line)

    if checks_present == False:
        print("Could not find the checks key in .clang-tidy", file=sys.stderr)
        exit(1)

    fobj.seek(0)
    fobj.truncate()
    fobj.writelines(new_lines)

