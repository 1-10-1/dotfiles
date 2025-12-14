#!/usr/bin/python3

from subprocess import Popen, PIPE
from pathlib import Path

statePath = Path(__file__).parent.parent / '.cache/timecache'
statePath.parent.mkdir(exist_ok=True)
statePath.touch(exist_ok=True)


def get_process_id(name):
    child = Popen(['pgrep', '-f', name], stdout=PIPE, shell=False)
    response = child.communicate()[0]
    try:
        return [int(pid) for pid in response.split()][0]
    except IndexError:
        print('Eww is not open')
        exit(0)


pid = get_process_id('eww')

with open(statePath, 'r') as fobj:
    if fobj.readlines[0] == str(pid):
        print('Same pid as last time!')
    else:
        print('Different pid :/')
