# Nonfunctional Requirements

- **Offline**: all reading, editing, rendering, and export work without network.
- **Safety**: all mutating operations create a backup first and write via a
  temporary file. Never modify a world during `open`, `info`, or `render`.
- **Performance**: open a world with 100 regions within 2 seconds; render a
  single region within 100 milliseconds on a typical desktop.
- **Platforms**: Linux first, then macOS and Windows via Blood's host support.
- **Accessibility**: terminal output uses readable symbols and never relies on
  color alone for selection state.
- **Memory**: chunk payloads are loaded per region, not all at once.
- **Determinism**: tile rendering and selection CSV output for the same input
  must be byte-for-byte stable.
- **License**: MIT; preserve the upstream notice and map palette attribution.
