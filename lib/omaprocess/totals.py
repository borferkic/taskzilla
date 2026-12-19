"""What the whole machine uses. CPU is raw ticks: the panel compares two snapshots."""
from __future__ import annotations

from pathlib import Path


def totals(proc: Path) -> dict:
    memory = {}
    for line in (proc / "meminfo").read_text().splitlines():
        key, _, value = line.partition(":")
        memory[key] = int(value.split()[0]) * 1024
    ticks = [int(t) for t in (proc / "stat").read_text().split("\n", 1)[0].split()[1:9]]
    return {"memTotal": memory["MemTotal"], "memUsed": memory["MemTotal"] - memory["MemAvailable"],
            "cpuTotal": sum(ticks), "cpuIdle": ticks[3] + ticks[4]}
