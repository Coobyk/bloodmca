# Overview

## Problem

Minecraft Java saves store terrain in Anvil region files. Users need a fast, offline way to inspect a save as a map, select chunks, and perform batch edits without loading the game.

## Users

- Minecraft server operators repairing or pruning worlds.
- Map makers and players inspecting terrain or structure placement.
- Power users automating chunk selection, export, and deletion.

## Goals

1. Open a world directory and detect its dimensions.
2. Render every region as a pixel map with top-block colors, water depth, and north-west height shading.
3. Select chunks by region, rectangle, radius, CSV, or filter query.
4. Export selected chunks as a standalone world, an image, or a CSV selection.
5. Delete, defragment, import, relight, and edit chunk NBT with backups.
6. Preserve the MIT license and upstream attribution.

## Non-goals

- Writing a new Minecraft version or converting DataVersions.
- Networked or multiplayer editing.
- Changing the source repo while building the port.
- Publishing releases or making the destination public without explicit approval.
