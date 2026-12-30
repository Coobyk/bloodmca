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
./bloodmca import spec/assets/fixtures/demo /tmp/dst /tmp/sel.csv --overwrite
./bloodmca delete /tmp/demo-copy /tmp/sel.csv --yes
./bloodmca defrag /tmp/demo-copy
./bloodmca set /tmp/demo-set /tmp/sel-set.csv InhabitedTime long 999999
./bloodmca overlay /tmp/demo-set /tmp/overlay.png InhabitedTime 0 1000000
./bloodmca languages
./bloodmca update-check /tmp/release.json
```

Results: 45 Blood tests passed; the build succeeded; the CLI smoke workflow exited 0;
the rendered PNG is 512x512; the overlay PNG is 32x32; export/import/delete/defrag all
worked; border filters resolved against real region headers; languages listed all eight
translation files; and the updater recognized a newer release JSON.

## Feature checklist

| Feature | Status | Evidence / note |
|---|---|---|
| Dimension detection | Ported | `files.detect_dimensions`; tested with fixture |
| Anvil region read/write | Ported | NBT/region round-trip tests; CLI fixture |
| Compression 0-4 + external `.mcc` | Ported | gzip/zlib/uncompressed/LZ4 decode + LZ4 write; sidecar reading; tests |
| NBT binary codec | Ported | Round-trip test covers all tag kinds |
| SNBT text codec | Ported | Writer/parser tests; usable through `set <path> snbt <value>` |
| Region rendering | Ported | Block palette decoding, tinting, water blending, height shading |
| Version-specific color/heightmap configs | Ported | `src/colors.blood`; mapping resources for 1.9 through 26.x |
| Selection model and CSV | Ported | Unit tests; CLI export/import |
| Inverted selection | Ported | Set algebra unit tests |
| Filter queries | Ported | Border, SelectionFile, PlayerLocation, Circle, custom NBT paths; AND/OR/NOT/parens |
| Export selected chunks + level.dat | Ported | CLI export re-opened with expected chunks |
| Import chunks between worlds | Ported | Regions/poi/entities imported with backup and overwrite option |
| Delete chunks + backups | Ported | Region/poi/entities deletion; date-stamped backups |
| Defragment | Ported | CLI defrag test |
| Change fields / NBT editor | Partial | Generic `set` with typed/SNBT values; no interactive editor panel |
| Overlays | Partial | Metric model, grading, and static PNG overlay; not live in TUI |
| Structure data | Partial | Registry, starts, and bounding boxes loaded; no icon drawing layer |
| Native GUI | Not ported | Native GUI work was stopped; CLI/TUI remains |
| Screenshot export | Ported | `render` command writes PNG |
| Updater | Partial | Release JSON check + version comparison; no download/self-replace |
| Localization | Partial | Eight `.lang` assets and loader; CLI/TUI strings not fully wired |
| Web bindings | Out of scope | |
| Original Rust source removed | Yes | `scan_legacy_sources.py` reports no `.rs` files |

## Known gaps

- Native Blood GUI is not included; the port remains CLI/TUI-first.
- Structure starts/boxes are parsed, but no icon renderer uses them.
- Overlays are exported as PNG, not shown live in the TUI.
- The updater does not download or replace the running binary.
- Localization resources load, but the CLI/TUI do not route every message through them.
- The generic NBT editor is command-line only.

No upstream feature is claimed as fully ported unless it is marked Ported above.
