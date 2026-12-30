# Assets

## Mapping data

The original bundles JSON color and heightmap mappings under
`crates/mc-core/resources/mapping/`:

- `color_properties.json`: shared block property/tint flags.
- `java_xaero/colors.json`: Xaero-style block color palette.
- `java_1_9` through `java_26`: versioned color and heightmap configs.
- `registry/*.json`: biome, block, entity, status, and structure registries.

These files are data, not code. They are part of the MIT-licensed source repo.
The Blood port carries forward the minimal mapping set needed for rendering and
the registry set needed for validation. Full attribution is kept in
`NOTICE.md` and this file.

## Fonts and images

The source GUI bundles Noto Sans fonts and structure/UI PNGs for GPUI. The
terminal-first Blood port does not redistribute those GUI images or fonts; its
TUI uses terminal colors and Unicode block characters. If a native GUI is added
later, those assets must be re-inventoried and their licenses checked.

## Fixtures

Synthetic fixtures live in `spec/assets/fixtures/`. No real player data or
private screenshots are included.
