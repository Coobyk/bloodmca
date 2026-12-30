# Feature Matrix

| ID | Feature | Inputs | Observable behavior | Errors / edge cases | Priority |
|---|---|---|---|---|---|
| F1 | Detect world dimensions | World directory | Finds `region/`, `DIM-1`, `DIM1`, `dimensions/*/*` with `.mca` files | Empty result reports no dimensions | Must |
| F2 | Read region files | `r.X.Z.mca` | Parses 8 KiB header, chunk payload, compression 0-4 and external `.mcc` | Out-of-range offsets, bad compression, corrupt chunk produce per-chunk errors | Must |
| F3 | NBT codec | Binary NBT | Reads/writes tags 0-12 and SNBT text | Truncated data fails cleanly | Must |
| F4 | Render region map | Region NBT | 512x512 ARGB image; top-block color, water blending, height shading | Missing block palette falls back to default color | Must |
| F5 | Map viewer | World + dimensions | Pan, zoom, grid, coordinate readout | Coordinates clamp to world bounds | Must |
| F6 | Selection | Clicks/drag/rectangle | Adds/removes/toggles chunks; selected count shown | Inverted selection has no finite count | Must |
| F7 | Selection CSV | `.csv` | `region_x;region_z[;chunk_x;chunk_z]`, optional leading `inverted` | Malformed line reports line number | Must |
| F8 | Export chunks | Selection + destination | Writes `region/*.mca` and `level.dat` for selected chunks | Existing destination is overwritten with confirmation | Must |
| F9 | Delete chunks | Selection | Removes chunks from region/poi/entities; all-selected region deletes files | Creates backup first | Must |
| F10 | Defragment | Selection | Rewrites region payloads contiguously, preserving timestamps | Region with no chunks keeps header | Should |
| F11 | Import chunks | Source world + selection | Copies chunks into matching region locations | Unsupported source DataVersion skips or reports | Should |
| F12 | Filter chunks | Query string | Parses field/operator/value expressions, selects matching chunks | Invalid syntax reports reason | Should |
| F13 | Change fields | Field assignments | Edits status, DataVersion, biome, heightmaps, light, structures | Unknown field rejected | Should |
| F14 | NBT editor | Chunk + path | Displays and edits a compound path; supports typed scalars and arrays | Invalid SNBT rejected | Should |
| F15 | Overlays | Overlay type + range | Color-grades per-chunk metrics into a map overlay | Invalid min/max disables overlay | Should |
| F16 | Backups | World | Creates timestamped backup copies under `mca-selector-backups` | No backup if source unreadable | Should |
| F17 | Sum selection | Selection | Prints aggregate chunk counts by status/biome | Inverted selection warns | Could |
| F18 | Screenshot/export image | Visible bounds or selection | Writes PNG of rendered region tiles | Fails if nothing is visible | Should |
| F19 | Updater | Startup | Checks a release feed and offers a restart | Offline is silently ignored | Could |
| F20 | Localization | Language code | Loads `lang/*.lang` keyed messages | Missing key falls back to English | Could |
