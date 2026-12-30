# BloodMCA Specification

Source: `Coobyk/mca-selector-rs` at commit `52550db4d9` ("Embed version codes in release asset file names"), branch `versioned-release-names`.
License: MIT (Copyright 2026 Coobyk). The source is open source with compatible terms; this port preserves the license and notices.

Scope: a full rewrite of MCA Selector in Blood, named **bloodmca**. The observable product is a world/chunk map editor: open a Minecraft Java save, render Anvil regions as a map, select chunks, inspect and modify chunk data, and export worlds, images, and selections.

## Files

- [01-overview.md](01-overview.md)
- [02-features.md](02-features.md)
- [03-architecture.md](03-architecture.md)
- [04-data-and-formats.md](04-data-and-formats.md)
- [05-interfaces.md](05-interfaces.md)
- [06-user-flows.md](06-user-flows.md)
- [07-behavior-and-edge-cases.md](07-behavior-and-edge-cases.md)
- [08-nonfunctional.md](08-nonfunctional.md)
- [09-build-and-install.md](09-build-and-install.md)
- [10-parity-test-plan.md](10-parity-test-plan.md)
- [11-assets.md](11-assets.md)

## Glossary

- **Anvil region**: an `r.X.Z.mca` file containing up to 1024 chunks in a 32x32 grid.
- **Chunk**: a 16x16 column, stored as NBT in a region file.
- **DataVersion**: the integer that identifies the Minecraft chunk format.
- **Selection**: a set of chunks, optionally inverted, persisted as CSV.
- **Overlay**: a color-graded per-chunk metric layer.
- **Filter**: a query expression over chunk properties.

## Open questions

- Blood's native UI package is still evolving; the first implementation uses a terminal UI and a scriptable CLI, with the core library kept UI-independent so a native UI can be added without rewriting the domain model.
