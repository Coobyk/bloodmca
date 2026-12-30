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
./bloodmca update-install file:///tmp/dummy --target /tmp/updated
xvfb-run -a ./bloodmca gui spec/assets/fixtures/demo
```

Results: 46 Blood tests passed; the build succeeded; the CLI smoke workflow exited 0;
the rendered PNG is 512x512; the overlay PNG is 32x32; export/import/delete/defrag all
worked; border filters resolved against real region headers; languages listed all eight
translation files; the updater recognized and replaced from a release URL; the native
GUI window ran for the full Xvfb smoke window; and the interactive TUI NBT editor saved
a changed `DataVersion` (verified by the follow-up filter). The Xaero surface renderer
was also compared against the original Rust renderer on the same 32x32 demo region.

## Feature checklist

| Feature | Status | Evidence / note |
|---|---|---|
| Dimension detection | Ported | `files.detect_dimensions`; tested with fixture |
| Anvil region read/write | Ported | NBT/region round-trip tests; CLI fixture |
| Compression 0-4 + external `.mcc` | Ported | gzip/zlib/uncompressed/LZ4 decode + LZ4 write; sidecar reading; tests |
| NBT binary codec | Ported | Round-trip test covers all tag kinds |
| SNBT text codec | Ported | Writer/parser tests; usable through `set <path> snbt <value>` |
| Region rendering | Ported | Xaero overlay/stacking, terrain heights, glow, water depth, and north-west slope shading |
| Version-specific color/heightmap configs | Ported | `src/colors.blood`; mapping resources for 1.9 through 26.x |
| Selection model and CSV | Ported | Unit tests; CLI export/import |
| Inverted selection | Ported | Set algebra unit tests |
| Filter queries | Ported | Border, SelectionFile, PlayerLocation, Circle, custom NBT paths; AND/OR/NOT/parens |
| Export selected chunks + level.dat | Ported | CLI export re-opened with expected chunks |
| Import chunks between worlds | Ported | Regions/poi/entities imported with backup and overwrite option |
| Delete chunks + backups | Ported | Region/poi/entities deletion; date-stamped backups |
| Defragment | Ported | CLI defrag test |
| Change fields / NBT editor | Ported | Interactive TUI NBT tree editor (edit + save with backup); CLI `set` with typed/SNBT values |
| Overlays | Ported | Metric grading, PNG overlay export, live TUI overlay cycling |
| Structure data | Ported | Registry, starts, boxes, TUI/GUI structure markers |
| Native GUI | Ported | Blood UI window with the full rendered map image, menu/toolbar chrome, and status bar |
| Screenshot export | Ported | `render` command writes PNG |
| Updater | Ported | Release check, version comparison, download and atomic replace |
| Localization | Ported | Eight `.lang` assets, English fallback, localized CLI help/usage/TUI labels |
| Web bindings | Out of scope | |
| Original Rust source removed | Yes | `scan_legacy_sources.py` reports no `.rs` files |

## Known gaps

- The native GUI requires WGPU-native v29 and the standard Linux desktop libraries.
- Deep module-level error details are still English; the CLI prefix and command messages are localized.

No upstream feature is claimed as fully ported unless it is marked Ported above.
