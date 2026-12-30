# Data and Formats

## Anvil `.mca`

- Header: 8192 bytes. Bytes 0..4096 are 1024 big-endian 32-bit location entries:
  bits 8..31 are the sector offset (the 3-byte value shifted left 8), bits 0..7
  are the sector count. Bytes 4096..8192 are 1024 big-endian 32-bit timestamps.
- Chunk payload at `offset * 4096`: 4-byte big-endian length (including the
  compression byte), 1-byte compression type, then compressed NBT bytes.
- Compression types: 0 none, 1 gzip, 2 zlib, 3 uncompressed, 4 LZ4; 0x80-0x84
  mean the payload is stored in a sidecar `c.X.Z.mcc` file.
- A chunk index is `(x & 31) + (z & 31) * 32`; region coordinates are
  `floor_div(x, 32)` and `floor_div(z, 32)`.
- Saving writes chunks in ascending index order, pads to whole 4096-byte
  sectors, and preserves timestamps where unchanged.

## NBT

- Big-endian binary tags: 0 End, 1 Byte, 2 Short, 3 Int, 4 Long, 5 Float,
  6 Double, 7 ByteArray, 8 String, 9 List, 10 Compound, 11 IntArray,
  12 LongArray.
- Root is a named compound. Compound entries preserve insertion order.
- String lengths are unsigned 16-bit big-endian byte counts.
- SNBT syntax: `{key:value, ...}`, `[a,b]`, `[I;a,b]`, `[L;a,b]`, `[B;a,b]`,
  quoted strings, `true`/`false`, numeric suffixes `b/s/l/f/d`.

## Chunk layout

- DataVersion is a root `DataVersion` int. Below 2844 the chunk payload is under
  `Level`; from 2844 it is the root compound.
- Sections: root `sections` for >= 2844; otherwise `Level.Sections` (or
  `Level.sections`). A section has `Y`, a palette (`Palette`,
  `block_states.palette`, or `palette`), and packed block states
  (`BlockStates` or `block_states.data`).
- Packed block states use 64-bit longs; spanning packing (entries crossing long
  boundaries) is used before 2529, non-spanning after.
- Biomes: `Level.Biomes` int array (1024 entries) or per-section
  `biomes.palette` / `biomes.data`.

## Selection CSV

```text
inverted
<region_x>;<region_z>
<region_x>;<region_z>;<chunk_x>;<chunk_z>
```

A two-column line selects a whole region; a four-column line selects one chunk.
Lines are newline-terminated. Invalid line numbers are reported.

## Configuration

- Global: `$XDG_CONFIG_HOME/mcaselector/settings.json` or
  `~/.mcaselector/mcaselector/settings.json`. Defaults:
  selection color `(1.0, 0.45, 0.0, 0.8)`, process threads `max(4, ncpu-2)`,
  grids on, coordinates off, coordinate style `DYNAMIC`, language `en`.
- World: `<cache>/<world-uuid>/world_settings.json`. Defaults: render height
  319, shading on, water shading on, altitude shading on, structure icons off,
  icon size 32, header-only zoom 16.

## Backups

`<dimension-root>/mca-selector-backups/<YYYYMMDD-HHMMSS>/` contains copies of
the affected `.mca` files, preserving relative filenames.
