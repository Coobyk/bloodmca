# Behavior and Edge Cases

## Coordinates

- Chunk coordinates are absolute chunk coordinates. A region at `(rx, rz)`
  covers chunks `[rx*32, rx*32+31] x [rz*32, rz*32+31]`.
- Negative coordinates require floor division, not truncating division
  (`-1 / 32 == -1`).
- Block coordinates are chunk coordinates * 16.

## Selection

- An empty selection is represented by `inverted=false` and no region entries.
- A whole selected region is the `None` sentinel per region.
- An inverted selection counts as unbounded; displaying a finite count is
  misleading and should show `inverted`.
- Adding a chunk to an inverted selection removes it from the exclusion set;
  removing a chunk adds it to the exclusion set.

## Region IO

- Uncompressed chunks (type 3) are copied verbatim.
- Unknown compression types report `invalid compression type N`.
- Corrupt or truncated chunks are skipped with a per-chunk error; they do not
  abort a whole-region scan.
- Saving must use a temp file in the same directory then rename to avoid
  partial writes.

## Rendering

- Missing block colors use a neutral gray rather than transparent.
- Air and non-rendered blocks reveal the block below in the same column.
- If no section contains a non-air block, the tile is the background color.
- Water surfaces blend toward the configured water tint according to depth.
- Shading is applied only when enabled and never modifies alpha.

## Filters

- Operators are case-insensitive: `=`, `==`, `!=`, `<`, `>`, `<=`, `>=`,
  `contains`, `!contains`, `intersects`, `!intersects`.
- `AND`, `OR`, `NOT`, and parentheses are supported, with `AND` binding
  tighter than `OR`.
- An empty query clears the selection rather than selecting everything.
- An invalid query returns a human-readable error and leaves selection state
  unchanged.

## NBT and field edits

- Unknown paths report `path not found`.
- Editing a read-only or unsupported DataVersion skips that chunk and reports
  it; it must not delete or truncate data.
- Backups are created before any mutating batch.
