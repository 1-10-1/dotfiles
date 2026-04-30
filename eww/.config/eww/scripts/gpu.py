#!/usr/bin/python

import subprocess

cmd = [
    "nvidia-smi",
    "--query-gpu=utilization.gpu,memory.used,memory.total,power.draw,power.limit",
    "--format=csv,noheader,nounits"
]

out = subprocess.check_output(cmd, text=True).strip()
util, mem_used, mem_total, p_draw, p_limit = map(float, out.split(", "))

p_pct = int((p_draw / p_limit) * 100)

print(
    f"RTX 3070 ( {int(util)}%  "
    f" {int(mem_used)}/{int(mem_total)}MB  "
    f"󰐧 {p_pct}%)"
)

