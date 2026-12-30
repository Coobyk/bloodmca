# Interfaces

## CLI

The Blood port exposes a scriptable CLI and an interactive TUI.

```text
bloodmca open <world-dir> [--dimension <path>]
bloodmca info <world-dir>
bloodmca select <world-dir> --region <x,z>...
bloodmca select <world-dir> --chunk <x,z>...
bloodmca select <world-dir> --filter <query>
bloodmca export-selection <world-dir> <out.csv>
bloodmca import-selection <world-dir> <in.csv>
bloodmca export-world <world-dir> <out-dir>
bloodmca delete <world-dir>
bloodmca defrag <world-dir>
bloodmca render <world-dir> <out.png> [--scale N]
bloodmca tui <world-dir>
```

Exit codes: `0` success, `1` user error, `2` I/O or format error.

## TUI

- Header: world path, active dimension, selected chunk count, zoom level.
- Map pane: 16x16 chunk cells rendered as half-block/ASCII colored cells.
- Keys: arrows/hjkl pan, +/- zoom, `g` grid, `c` clear selection, `a` select
  all, `i` invert, `e` export, `d` delete (confirmation), `?` help, `q` quit.
- Status bar: cursor region/chunk/block coordinates and current mode.

## Core library API

- `nbt.read(bytes) -> Tag fails { ... }`, `nbt.write(tag) -> Vec<u8>`.
- `mca.load_region(path, raw) -> Region`.
- `render.render_region(region, settings) -> Vec<u32>` (512x512 ARGB).
- `selection.Selection` with `add_chunk`, `remove_chunk`, `add_region`,
  `invert_all`, `save_csv`, `read_csv`, `count`, `bounds`.
- `files.detect_dimensions(world_dir) -> Vec<str>`.
- `overlay.Overlay` with `is_valid`, `color_grade`, `image`.
