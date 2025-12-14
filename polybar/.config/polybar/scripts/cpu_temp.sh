#!/usr/bin/env bash
set -euo pipefail

cpu=$(LANG=C top -bn1 | awk '/^%Cpu/ {print 100-$8}' | awk '{printf "%d", $1}')

temp=$(
  sensors 2>/dev/null |
  awk '/Package id 0:|Tctl:|CPU Temperature:/ {
    gsub(/[+°C]/,"",$4);
    print int($4);
    exit
  }'
)

[ -z "${temp:-}" ] && temp="?"
printf '󰻠 %s%% %sC\n' "$cpu" "$temp"
