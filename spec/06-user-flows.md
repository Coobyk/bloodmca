# User Flows

## Flow 1: Open and view a world

1. Run `bloodmca open worlds/demo`.
2. The tool scans for dimensions. If one exists, it opens it; if several exist,
   it lists them and asks for a choice.
3. The TUI shows the map centered on the mean region coordinate.
4. Moving the cursor updates the status bar with region, chunk, and block
   coordinates.

Observable result: a colored 16x16 map cell per chunk, with chunk and region
grids toggled by keyboard.

## Flow 2: Select and export chunks

1. Move to a chunk and press space to toggle it, or drag a rectangle.
2. The selection count updates in the header.
3. Press `e` and enter an output directory.
4. The tool writes a standalone world: `region/*.mca` with only selected chunks
   plus a generated `level.dat`.

Expected: the output re-opens in bloodmca and shows only the selected chunks.

## Flow 3: Delete selected chunks

1. Select a rectangle.
2. Press `d`; a confirmation dialog shows the selected count.
3. Confirm. A backup is created under `mca-selector-backups/<stamp>/`.
4. Selected chunks are removed from region, poi, and entities files.

## Flow 4: Filter selection

1. Press `/` and enter `Status=full AND Palette contains minecraft:diamond_ore`.
2. Matching chunks become selected.
3. Invalid syntax displays the parser error and leaves the selection unchanged.

## Flow 5: Render an image

1. Run `bloodmca render worlds/demo out.png`.
2. A PNG is written containing all regions in region order, 512 pixels per
   region, with the configured shading.
