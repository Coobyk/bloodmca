# bloodmca

A Minecraft region/chunk map editor rewritten in [Blood](https://blood-lang.org). It is a port of
[mca-selector-rs](https://github.com/Coobyk/mca-selector-rs), which itself follows
[MCA Selector](https://github.com/Querz/mca-selector). The project website is
[bloodmca.coobyk.com](https://bloodmca.coobyk.com).

## Features

- Detect modern and legacy Minecraft dimensions from a save folder.
- Read Anvil `.mca` files (uncompressed, gzip, zlib, and LZ4 payloads).
- Read and write binary NBT, and edit values by compound path.
- Render region tiles with Xaero-style block colors, biome tints, water blending, and
  north-west height shading.
- Select chunks by region, chunk coordinate, CSV, or filter query.
- Filter chunks by DataVersion, coordinates, status, palette, biome, structures, entities,
  tile entities, timestamps, and more.
- Export selected chunks as a standalone world (`region/*.mca` + `level.dat`).
- Delete chunks and defragment regions, creating backups first.
- Render a whole world to PNG, or render a metric overlay.
- Interactive terminal map with selection, export, and delete flow.
- Native Blood GUI showing the full Xaero-style rendered map, with menu/status chrome.

## Build

Requires Blood 0.0.28 or newer and Clang 16+.

```sh
blood check
blood test
blood build bloodmca.main -o ./bloodmca
```

## Usage

```sh
./bloodmca info worlds/demo
./bloodmca render worlds/demo map.png
./bloodmca tui worlds/demo
./bloodmca gui worlds/demo

# Build a selection CSV
./bloodmca selection worlds/demo sel.csv --chunk 0,0 --chunk 1,1
./bloodmca selection worlds/demo sel.csv --region 0,0
./bloodmca filter worlds/demo 'Status=full AND DataVersion >= 3000' --out filtered.csv

# Export/delete/defragment
./bloodmca export-world worlds/demo export/ sel.csv
./bloodmca import source-world worlds/demo sel.csv --overwrite
./bloodmca delete worlds/demo sel.csv --yes
./bloodmca defrag worlds/demo

# Edit NBT in selected chunks (typed or SNBT)
./bloodmca set worlds/demo sel.csv InhabitedTime long 0
./bloodmca set worlds/demo sel.csv Level.Status string full
./bloodmca set worlds/demo sel.csv DataVersion snbt "3465"

# Overlay, localization, updater
./bloodmca overlay worlds/demo overlay.png InhabitedTime 0 1000000
./bloodmca languages
./bloodmca update-check release.json
```

Every world command accepts `--dimension NAME` when a save contains more than one
dimension. Run `./bloodmca --help` for the command list.

### TUI keys

`arrows`/`h j k l` move, `space` selects, `a` selects everything, `i` inverts,
`c` clears, `e` exports the selection to `bloodmca-selection.csv`, `d` deletes
after confirmation, `g` toggles the region grid, `o` cycles live overlays,
`n` opens the interactive NBT tree editor (`enter` edits, `s` saves), `+`/`-`
changes movement step, `?` shows help, and `q` quits.

## Website

The red-themed project site lives in `web/` and builds into `dist/`:

```sh
bash web/build.sh
python3 -m http.server 8000 --directory dist
```

Production is [bloodmca.coobyk.com](https://bloodmca.coobyk.com/). Pushes to `main`
deploy `dist/` with the `Website` workflow when the `CLOUDFLARE_API_TOKEN` repository
secret is configured.

## Differences from the original

The original Rust application is a GPUI desktop GUI. This port provides both a native
Blood GUI and a terminal-first CLI/TUI, sharing the same Anvil/NBT/render/selection/export
domain model. The native GUI needs optional WGPU-native v29/Linux desktop libraries; the
CLI and TUI have no such runtime requirement. See [PARITY.md](PARITY.md) for the full
checklist and known gaps.

## License

MIT, same as the original. The Xaero-style block palette under
`resources/mapping/` is carried forward from the upstream MIT repository.
