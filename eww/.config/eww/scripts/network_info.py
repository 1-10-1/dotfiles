#!/usr/bin/python3

import subprocess
import time

from pathlib import Path

while True:
    s = subprocess.Popen('iftop -t -s 1 -n',
                         shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    lines = s.stdout.read().splitlines()

    send, recv = '', ''

    for i, line in enumerate(lines):
        if line.startswith(b"Total "):
            output = [x.strip() for x in str(line).split(
                ':')][1].replace(' ', '').split('b')[:-1][0]
            if send == '':
                send = output.zfill(2)
            elif recv == '':
                recv = output.zfill(2)
            else:
                break

    with open(Path(__file__).parent / 'network_info.txt', 'w') as fobj:
        s = f' {send}b  {recv}b\n'
        if len(s.split(' ')) == 4:
            fobj.write(
                f'<span color="#45c4b5"> {float(send[:-1]):.2f}{send[-1]}b</span> <span color="#45c44d"> {float(recv[:-1]):.2f}{send[-1]}b</span>\n')

    time.sleep(1)
