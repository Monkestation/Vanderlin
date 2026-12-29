"""Bake cardinal terrain masks for Vanderlin's TGM maps. Run from the repo root."""
import hashlib
import json
from pathlib import Path
import re

ROOT = Path("_maps/map_files")
OUTPUT = Path("_maps/navmaps")
HEX = "0123456789abcdef"


def bake(source):
    raw = source.read_bytes()
    text = raw.decode("utf-8-sig").replace("\r\n", "\n")
    models = dict(re.findall(r'^"(\w+)" = \(\n(.*?)\)\n(?="|\n|\()', text, re.M | re.S))
    if not models or len(models) != len(re.findall(r'^"\w+" = ', text, re.M)):
        raise ValueError(f"Missing, duplicate or malformed map models in {source}")
    size = len(next(iter(models)))
    if any(len(key) != size for key in models):
        raise ValueError(f"Inconsistent map key widths in {source}")
    # Only bake permanent terrain. Objects and dangerous floors depend on the mover.
    walls = {key for key, model in models.items() if re.search(r"^/turf/closed\b", model, re.M)}
    levels = {}
    blocks = re.findall(r'^\((\d+),(\d+),(\d+)\) = \{"\n(.*?)\n"\}', text, re.M | re.S)
    if len(blocks) != len(re.findall(r'^\(', text, re.M)):
        raise ValueError(f"Malformed map block in {source}")
    for x, y, z, data in blocks:
        x, y, z = int(x), int(y), int(z)
        if min(x, y, z) < 1 or not data:
            raise ValueError(f"Invalid map coordinates or empty block in {source}")
        grid = levels.setdefault(z, {})
        for row, line in enumerate(reversed(data.splitlines()), y):
            if not line or len(line) % size:
                raise ValueError(f"Invalid row in {source}")
            for offset in range(0, len(line), size):
                key = line[offset:offset + size]
                if key not in models:
                    raise ValueError(f"Unknown key {key} in {source}")
                position = x + offset // size, row
                if position in grid:
                    raise ValueError(f"Overlapping map blocks at {position}, z={z} in {source}")
                grid[position] = key in walls
    if not levels or len(levels) != max(levels):
        raise ValueError(f"Invalid levels in {source}")
    result = []
    for z in range(1, len(levels) + 1):
        grid = levels[z]
        width = max(x for x, y in grid)
        height = max(y for x, y in grid)
        if len(grid) != width * height:
            raise ValueError(f"Incomplete level {z} in {source}")
        # Leave boundary edges open for runtime map expansion.
        def mask(x, y):
            return HEX[15 ^ (int(grid.get((x, y+1), False))
                             | int(grid.get((x, y-1), False)) << 1
                             | int(grid.get((x+1, y), False)) << 2
                             | int(grid.get((x-1, y), False)) << 3)]
        result.append(["".join(mask(x, y) for y in range(1, height+1)) for x in range(1, width+1)])
    return {"version": 1, "source": hashlib.md5(raw).hexdigest(), "levels": result}


if __name__ == "__main__":
    expected = set()
    sources = sorted(ROOT.rglob("*.dmm"))
    if not sources:
        raise SystemExit(f"No maps found under {ROOT}. Run from the repository root.")
    for source in sources:
        target = OUTPUT / source.relative_to(ROOT).with_suffix(".dmm.json")
        expected.add(target)
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((json.dumps(bake(source), indent=1) + "\n").encode())
    for stale in OUTPUT.rglob("*.dmm.json"):
        if stale not in expected:
            stale.unlink()
