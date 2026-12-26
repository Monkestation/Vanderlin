# Navigation maps

Run `python tools/build_navmaps.py` from the repository root to regenerate all 50 current TGM map bakes. The Navmap bakes workflow runs the baker on pull requests and merge groups. A change to the maps or baker on main triggers a fresh bake and commits the generated files. The update job needs permission to push to main.

Each JSON level contains columns ordered from west to east. Each character encodes the open cardinal directions at one tile, starting at the south edge. Closed terrain blocks incoming edges. The loader checks the source map digest and version before using these columns. Missing or stale bakes fall back to lazy baking from the live world.

Vanderlin uses the [navmap-pathfinder v1.0.14 source and release](https://github.com/CabinetOnFire/navmap-pathfinder/tree/v1.0.14) under AGPL-3.0. The checked-in 32-bit BYOND libraries come from the [upstream release](https://github.com/CabinetOnFire/navmap-pathfinder/releases/tag/v1.0.14).

| File | SHA-256 |
| --- | --- |
| navmap_pathfinder.dll | 64f456ddd3815e9f7a18524503376879f9ab8373714217d94eef4060caca85f1 |
| libnavmap_pathfinder.so | 49a1182a09e9f6bb09b6a698ce5b90937552677eb366af2026fb06956df41a5e |

The native solver handles same-level cardinal paths. The DM solver uses the same terrain masks for virtual z-levels, stairs, custom heuristics, closest approach, and installations without a compatible library. Both consult live movement rules for access, hazards and occupants. Native costs approximate terrain weights using a few cost classes. DM applies the full movement heuristic.

When changing terrain, use ChangeTurf or set_density to refresh incoming edges. Use adjust_nav_weight to notify the native cache of cost changes. Run /datum/unit_test/navmap to exercise dynamic terrain and path consumption.
