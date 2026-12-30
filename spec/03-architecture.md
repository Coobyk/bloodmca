# Architecture

## Source layout

- `mc-core`: NBT, Anvil IO, chunk format dispatch, colors/rendering, selection,
  filters, field changes, overlays, backups, jobs. No GUI dependencies.
- `mca-selector`: GPUI application, map canvas, chrome, dialogs, configuration.
- `mca-selector-web`: experimental wasm bindings (out of scope for the Blood port).

## Blood layout

- `src/core/point.blood`: coordinate types and region/chunk conversions.
- `src/core/nbt.blood`: NBT tags, binary codec, SNBT parser and path helpers.
- `src/core/mca.blood`: region header, compression, chunk load/save/delete/defrag.
- `src/core/selection.blood`: 1024-bit ChunkSet and Selection with CSV IO.
- `src/core/files.blood`: dimension detection, cache paths, backups.
- `src/core/render.blood`: color table and region-to-ARGB renderer.
- `src/core/filter.blood`: query parser and chunk matching.
- `src/core/overlay.blood`: overlay model and color grading.
- `src/core/world.blood`: world state, configuration, batch operations.
- `src/cli.blood`: command-line entrypoint and TUI map browser.

## Data flow

1. CLI opens a world path and detects dimensions via `files.detect_dimensions`.
2. `world.open` loads region metadata and the active dimension.
3. `render.render_region` reads a region, extracts palette/block states and biome
   data, and produces a 512x512 tile.
4. The TUI maps tile pixels to terminal cells or writes a PNG.
5. Selection mutations are held in memory and serialized to CSV.
6. Mutating commands take a backup, reload the affected region, apply the
   change, and save atomically via a temp file.

## Constraints

- Chunk reading must be lazy where practical: headers are read first, payloads
  only for loaded chunks.
- All integer coordinates are signed 32-bit; chunk/region long keys use
  32-bit packing.
- The core must compile with `caps: []`; filesystem access is confined to the
  CLI layer.
- Compression uses the Blood standard library for gzip/zlib; LZ4 is handled by
  a small block decoder or the `lz4` package.
