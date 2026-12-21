# Sauler IE Portraits

**Version 0.1.2** · [Changelog](CHANGELOG.md)

A curated portrait collection for **Baldur's Gate: Enhanced Edition**, **Baldur's Gate II: Enhanced Edition**, **Enhanced Edition Trilogy (EET)**, and **Icewind Dale: Enhanced Edition**.

Component **0** installs the collection. Optional component **10** adds lightweight thumbnails to the Infinity UI++ character creation grid.

## Included portraits

- Main Ineth Collection: **250** selected portraits
- Icewind Dale II: **23** selected portraits
- Garion's Portrait Pack: **89** selected portraits
- Photoshopped Variations: **10** selected portraits
- IWDEE only: **59 zoomed vanilla sidebar replacements**

Total custom portraits: **372** — **212 male** and **160 female**.


## Portrait examples

A few examples from the portrait sets included in **Sauler IE Portraits**.

### Icewind Dale II

![Icewind Dale II portrait examples](Sauler-IE-portraits/docs/screenshots/iwd2-examples.png)

### Garion's Portrait Pack

![Garion's Portrait Pack examples](Sauler-IE-portraits/docs/screenshots/garion-examples.png)


## Portrait behavior

Male and female portraits remain separated correctly in the character portrait selector.

Each custom portrait has two full game resources:

- **L** — large, non-zoomed portrait used in character creation and the Character Record
- **M** — zoomed portrait used in the in-game party sidebar

Custom portrait resource names are clean and Infinity Engine-safe:

- male: `SIPM001` … `SIPM212`
- female: `SIPF001` … `SIPF160`

The 59 IWDEE vanilla sidebar replacements keep their original game resource names because they must replace those exact resources.

## Compatibility

Supported games:

- BG:EE
- BG2:EE
- EET
- IWDEE

The mod supports both the **vanilla Enhanced Edition UI** and **Infinity UI++**. Infinity UI++ should be installed before Sauler IE Portraits.

The custom portrait collection installs on all supported games. The 59 vanilla sidebar replacements are installed only on IWDEE.

## Installation

Copy the `Sauler-IE-portraits` folder and `setup-Sauler-IE-portraits.exe` into the game directory beside `chitin.key`, then run the installer.

### Optional Infinity UI++ thumbnails

Install Infinity UI++ first, then component **0**, then **10** (Lightweight character creation thumbnails). The grid patch targets the layout in [Infinity UI++ v1.41](https://github.com/Renegade0/InfinityUI/releases/tag/v1.41). Vanilla UI users only need component **0**.

Component **10** uses 82 × 126 copies of the large portraits in the selection grid to reduce the amount of image data loaded when scrolling and switching genders. The selected preview, saved portrait names, record screen and party sidebar keep using the originals. The patch leaves other portrait packs alone. It aims to prevent black thumbnails, which still need confirmation in a live game.

**Upgrading from 0.1.1** — Close the game and merge the new mod files into the existing folder, keeping its `backup` directory. If component 0 is already installed after Infinity UI++, leave it installed and add only component 10. To restore the original grid, uninstall component 10 alone.

## Credits

The collection includes portraits and adaptations originating from Ineth's portrait projects and Garion's Portrait Pack, together with original Icewind Dale / Icewind Dale II artwork and other credited source artists.

See [CREDITS.md](Sauler-IE-portraits/CREDITS.md) for full attribution, permissions, and source links. The complete old-to-new resource mapping is available in [docs/portrait-map.csv](Sauler-IE-portraits/docs/portrait-map.csv).
