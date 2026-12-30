# Parity Report

Source: `Coobyk/mca-selector-rs` (MIT), commit `52550db4d9`.
Target: `bloodmca`, a Blood rewrite.

## Verification

Commands run in the development sandbox:

```text
blood check
blood test
blood build bloodmca.main -o ./bloodmca
./bloodmca info spec/assets/fixtures/demo
./bloodmca render spec/assets/fixtures/demo /tmp/demo.png
./bloodmca selection spec/assets/fixtures/demo /tmp/sel.csv --chunk 0,0 --chunk 1,1
./bloodmca filter spec/assets/fixtures/demo 'Palette contains minecraft:stone' --out /tmp/filter.csv
./bloodmca export-world spec/assets/fixtures/demo /tmp/demo-out /tmp/sel.csv
./bloodmca delete /tmp/demo-copy /tmp/sel.csv --yes
./bloodmca defrag /tmp/demo-copy
./bloodmca set /tmp/demo-set /tmp/sel-set.csv InhabitedTime long 999999
./bloodmca overlay /tmp/demo-set /tmp/overlay.png InhabitedTime 0 1000000
```

Results: build succeeded; all Blood tests passed; every CLI command exited 0 on the
synthetic fixture; the rendered PNG is 512x512; the overlay PNG is 32x32; export output
re-opened with the expected chunk count; delete created a backup; and an edited
`InhabitedTime` value was visible to a subsequent filter.

## Feature checklist

| Feature | Status | Evidence / note |
|---|---|---|
| Dimension detection | Ported | `files.detect_dimensions`; tested with fixture |
| Anvil region read/write | Ported | NBT/region round-trip tests; CLI fixture |
| Compression 0-4 + external flag | Partial | zlib/gzip/uncompressed/LZ4 decode; saving rewrites to zlib |
| NBT binary codec | Ported | Round-trip test covers all tag kinds |
| SNBT text codec | Not ported | Binary NBT and typed CLI edits are available |
| Region rendering | Ported (simplified) | Block palette decoding, tinting, water blending, height shading |
| Version-specific heightmap/color configs | Partial | Uses the Xaero palette; does not load per-version overrides |
| Selection model and CSV | Ported | Unit tests; CLI export/import |
| Inverted selection | Ported | Set algebra unit tests |
| Filter queries | Partial | Core fields and AND/OR/NOT/parentheses; filesystem-dependent filters missing |
| Export selected chunks + level.dat | Ported | CLI export re-opened with expected chunks |
| Delete chunks + backups | Ported | CLI delete test; backup observed |
| Defragment | Ported | CLI defrag test |
| Import chunks between worlds | Not ported | |
| Change fields / NBT editor | Partial | Generic `set` path command; not the full change-fields panel |
| Overlays | Partial | Metric model, color grading, and PNG overlay command |
| Structure icons | Not ported | No GUI icon layer |
| Native GUI | Replaced | Terminal map + CLI instead of GPUI |
| Screenshot export | Ported | `render` command writes PNG |
| Updater | Not ported | |
| Localization | Not ported | English-only CLI/TUI strings |
| Web bindings | Out of scope | |
| Original Rust source removed | Yes | `scan_legacy_sources.py` reports no `.rs` files |

## Known gaps

- The original GPUI desktop UI is replaced by a terminal-first interface.
- Per-version Chinese heightmap and state-specific color overrides are reduced to the
  shared Xaero palette.
- The filter language omits Border, SelectionFile, PlayerLocation, Circle, and custom NBT
  path filters.
- Importing chunks from another world, structure icon rendering, the auto-updater, and
  localization are not implemented.
- LZ4 is decoded, but new writes use zlib.
- Backups use a monotonic stamp, not a wall-clock date.

No upstream feature is claimed as fully ported unless it is marked Ported above.
