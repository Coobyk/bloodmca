# Parity Test Plan

| Check | Fixture | Expected |
|---|---|---|
| NBT round-trip | `fixtures/tiny-nbt` | All tags 0-12 decode and re-encode identically |
| SNBT parse | `{a:1b,b:[I;2,3],c:"x"}` | Typed values match |
| Region header parse | `fixtures/demo/region/r.0.0.mca` | Chunk 0 offset and timestamp read |
| Region render | same fixture | 512x512 tile; non-background pixels at expected chunk |
| Selection CSV | region and chunk lines | Round-trips exactly, including `inverted` |
| Selection merge/invert | unit cases | Matches upstream set algebra |
| Compress/decompress | gzip, zlib, uncompressed, lz4 | Byte-identical payloads |
| Delete chunks | copy of demo | Chunk removed, header zeroed, backup exists |
| Defragment | fragmented region | Offsets contiguous, payload bytes unchanged |
| Export world | selection of chunk 0 | Output contains `level.dat` and one chunk |
| Filter | `Status=full` | Matches only full-status chunks |
| Filter errors | `Status=` | Error mentions missing value; selection unchanged |
| Field edit | `DataVersion=3465` | Root DataVersion updated in saved chunk |
| Overlay | InhabitedTime 0..100 | Valid gradient image of 1024 pixels |
| Clean install | built binary | `--help` exits 0; `info demo` exits 0 |

## Acceptance

Core features F1-F9 and selected F12/F16 pass automated tests. Any remaining
feature gaps are recorded in `PARITY.md` with a reason and next step.
