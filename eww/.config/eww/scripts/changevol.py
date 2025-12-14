#!/usr/bin/python3

from os import system
from sys import argv

system(f'pactl -- set-sink-volume 0 {"+" if argv[1] == "up" else "-"}5%')
