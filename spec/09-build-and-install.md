# Build and Install

## Original

Requires Rust 1.75+ and Linux GUI libraries (`libxcb`, `libxkbcommon`,
`wayland`, `fontconfig`, `freetype`, Mesa Vulkan drivers):

```sh
cargo build --release
./target/release/mca-selector <world>
```

## Blood port

Requires Blood 0.0.24 or newer and Clang 16+.

```sh
blood check
blood test
blood build bloodmca.main -o ./bloodmca
./bloodmca info <world-dir>
```

Run without installing from the repository:

```sh
blood run bloodmca.main -- info <world-dir>
```

Install locally:

```sh
install -Dm755 bloodmca ~/.local/bin/bloodmca
```

## Packaging expectations

- A single self-contained binary.
- No runtime dependency on the original Rust project.
- `README.md` documents CLI examples and the TUI key map.
