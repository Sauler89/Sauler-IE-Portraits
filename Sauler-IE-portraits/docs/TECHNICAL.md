# Sauler IE Portraits — Technical notes

- Component `0` installs the collection. Component `10` is optional and requires Infinity UI++.
- Supported games: `bgee`, `bg2ee`, `eet`, `iwdee`.
- Custom portraits: **372 pairs / 744 BMPs**.
- Gender registration: **212 male / 160 female**.
- Clean custom resrefs: `SIPM###` / `SIPF###`.
- IWDEE vanilla replacements: **59 M-only BMPs** whose original resource names are preserved.
- Vanilla UI fallback registration: `M_SIP.lua`.
- Infinity UI++ portrait-list anchor:
  - IWDEE: `2MPAL1_`
  - BG:EE / BG2:EE / EET: `MANLEYX`
- `L` resources are the large/non-zoomed portraits used for character creation and Character Record.
- `M` resources are the zoomed portraits used for the in-game sidebar.
- [portrait-map.csv](portrait-map.csv) records the old-to-new resref mapping and source collection for every selected custom portrait.

## Infinity UI++ grid

Component 10 targets the character creation grid in [v1.41](https://github.com/Renegade0/InfinityUI/tree/6dc5c2d8a5d0bfe15402181fbfa7635d7e6fd5bd). That tag still reports v1.4 in the TP2. The patch checks the installed menu layout, including all ten columns of each gender, before replacing the bitmap expressions. The Lua lookup uses only the bundled L names. Other resources and empty cells pass through unchanged.

The T files are uncompressed 24-bit BMPs sized to the 82 × 126 grid cells. To regenerate one with ImageMagick 7, run this from the data directory and substitute the corresponding L and T names.

```sh
magick portraits/SIPF001L.bmp -strip -alpha off -filter Lanczos -resize '82x126!' -type TrueColor -depth 8 -compress none BMP3:thumbnails/SIPF001T.bmp
```

## Verification

With both components installed on a clean Infinity UI++ v1.41 setup, run the following from the repository root with LuaJIT. Replace the menu path and use the appropriate game ID (`iwdee`, `bgee`, `bg2ee` or `eet`).

```sh
luajit tests/check_grid.lua /path/to/override/UI.MENU iwdee
```

The test exercises the actual installed Lua lookup, both portrait lists and all grid bitmap expressions. It simulates scrolling and switching genders without rendering the game.

For a live check, launch IWDEE, scroll through the first gender, switch genders and scroll to the end again without restarting. Repeat in reverse order from a fresh launch. Verify the selected preview, character record and sidebar. For comparison, remove only component 10 and repeat under the same conditions.
