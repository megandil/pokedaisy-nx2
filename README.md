# pokedaisy-nx2

**An unofficial port of [PokeDaisy](https://pokedaisy.com) to the Nintendo Switch 2, for consoles that run homebrew through
[kaiHEN](https://github.com/ouncebrew/kaihen).** One `.nro` that plays Game Boy, Game Boy Color, GBA, DS **and 3DS** games, with
PokeDaisy's companion.

> **Based on PokeDaisy by Lidor Itzhari - https://pokedaisy.com**

[Español](#español) · [Download](../../releases)

This is a fan-made, modified version. It isn't made or supported by PokeDaisy's author or by the authors of the projects below:
please report its problems **here**, not to them.

## State: early (0.1.1)

Tried on one console, with a couple of games:

| | |
|---|---|
| 3DS (Azahar + Kaizhar) | Runs smoothly, up to 4x resolution, in the game tried |
| DS (melonDS) | Smooth at 2x resolution. 3x is improved in this version but not confirmed on a console yet |
| DS (DSperate) | Fast, but its widescreen picture can look stretched and show artifacts: use melonDS |
| Game Boy, GBC, GBA | Included, not tried on a console yet |

Keep a copy of your saves.

## Installing

1. Copy `pokedaisy.nro` to `switch/pokedaisy/` on the SD card.
2. Put your games in `switch/pokedaisy/DATA/roms/`.
3. Open it from the Homebrew Menu **started over a game** (full memory), not from the album: 3DS games need it.

No games, BIOS, firmware or keys are included, and there is no help here to get them: use your own legally dumped cartridges.

## Supported formats

| Console | Formats | Inside a `.zip` | Emulator |
|---|---|:---:|---|
| Game Boy | `.gb` | ✅ | mGBA |
| Game Boy Color | `.gbc` | ✅ | mGBA |
| Game Boy Advance | `.gba` | ✅ | mGBA |
| Nintendo DS | `.nds` | ✅ | melonDS (default) or DSperate |
| Nintendo 3DS | `.3ds`, `.cci`, `.cxi` (**decrypted**) | ❌ | Azahar + Kaizhar |

- One game per `.zip`. `.7z` and `.rar` files have to be unpacked first.
- Not supported: `.cia`, `.3dsx`, compressed 3DS files (`.zcci`, `.zcxi`) and encrypted 3DS dumps.

If something goes wrong, open an issue with `switch/pokedaisy/DATA/host-previous.log`.

## What this port adds

- The Switch 2 build itself (`switch2/`): code memory for the recompilers through kaiHEN, threads, and what the console lacks.
- 3DS games in the same `.nro`: Azahar merged with Kaizhar, drawing with Vulkan.
- melonDS: main memory read and written straight from the recompiled code, and its OpenGL work on a core of its own, so that
  DS games run at 2x and more.
- DSperate: the wider map (EXPAND).

## Source and building

The whole port is one patch over PokeDaisy `v1.7.3-beta.4`: [`patches/pokedaisy-switch2.patch`](patches/pokedaisy-switch2.patch)
(29 files changed and the new ones, with the Azahar + Kaizhar patches inside). The original source is at
[gitlab.com/pokedaisy/pokedaisy](https://gitlab.com/pokedaisy/pokedaisy/-/tree/v1.7.3-beta.4).

    scripts/prepare.sh

downloads the originals at the exact versions used and applies everything. The steps to build are in `switch2/README.md` there; you
need devkitA64 and the [Switch 2 devkit](https://github.com/ouncebrew/ounce-devkit).

## Credits

This port only joins other people's work. All the thanks go to them:

- **[PokeDaisy](https://pokedaisy.com)** by **Lidor Itzhari**: the program, the companion, everything you see. GPL v3. If you like
  it, [support its author](https://buymeacoffee.com/lidor30g).
- **[Kaizhar](https://github.com/wowilookgood/kaizhar)** by **wowilookgood**: Azahar's port to the Switch 2, behind the speed of the
  3DS games. GPL v2 or later.
- **[Azahar](https://github.com/azahar-emu/azahar)**, by the Azahar and Citra teams: the 3DS emulator. GPL v2 or later.
- **[melonDS](https://github.com/melonDS-emu/melonDS)**, by the melonDS team: the DS emulator. GPL v3.
- **[kaiHEN](https://github.com/ouncebrew/kaihen)**, **[libounce](https://github.com/ouncebrew/libounce)**, libkaihen and OunceVK,
  by **ouncebrew** and contributors: what makes homebrew possible on this console.
- **[DSperate](https://github.com/beebono/DSperate)** and [dsperate-lr](https://github.com/thwonp/dsperate-lr),
  **[mGBA](https://github.com/mgba-emu/mgba)** by Jeffrey Pfau, [armGBA](https://github.com/MagnominusGit/armGBA),
  [Mesa](https://mesa3d.org) (NVK and Zink), [SDL](https://libsdl.org), [devkitPro](https://devkitpro.org), and all the others
  listed in [NOTICE](NOTICE).

The port was written with the help of Claude, Anthropic's AI model.

## License

[GNU GPL v3](LICENSE), with PokeDaisy's additional term: keep the credit "Based on PokeDaisy by Lidor Itzhari -
https://pokedaisy.com". Each part keeps its own license: see [NOTICE](NOTICE). Changed from the original in December 2026.

Not affiliated with or endorsed by Nintendo, Game Freak, Creatures Inc. or The Pokemon Company, nor by any project above. All
trademarks belong to their owners.

---

## Español

**Versión no oficial de [PokeDaisy](https://pokedaisy.com) para Nintendo Switch 2 con [kaiHEN](https://github.com/ouncebrew/kaihen).**
Un solo `.nro` para juegos de Game Boy, Game Boy Color, GBA, DS **y 3DS**, con el acompañante de PokeDaisy.

> **Basado en PokeDaisy, de Lidor Itzhari - https://pokedaisy.com**

**Estado:** es una versión temprana, probada en una sola consola y con un par de juegos. 3DS va fluido hasta 4x en el juego probado, y
DS con melonDS va fluido a 2x. El 3x de DS está mejorado, pero falta confirmarlo en consola. DSperate puede verse estirado. Game Boy y
GBA no se han probado aún. Guarda una copia de tus partidas.

**Instalar:**

1. Copia `pokedaisy.nro` en `switch/pokedaisy/` de la tarjeta SD.
2. Pon tus juegos en `switch/pokedaisy/DATA/roms/`.
3. Ábrelo desde el Homebrew Menu **iniciado sobre un juego** (memoria completa), no desde el álbum.

No se incluyen juegos, BIOS, firmware ni claves: usa copias de tus propios cartuchos.

**Formatos compatibles:**

| Consola | Formatos | Dentro de un `.zip` | Emulador |
|---|---|:---:|---|
| Game Boy | `.gb` | ✅ | mGBA |
| Game Boy Color | `.gbc` | ✅ | mGBA |
| Game Boy Advance | `.gba` | ✅ | mGBA |
| Nintendo DS | `.nds` | ✅ | melonDS (por defecto) o DSperate |
| Nintendo 3DS | `.3ds`, `.cci`, `.cxi` (**descifrados**) | ❌ | Azahar + Kaizhar |

- Un juego por `.zip`. Los `.7z` y `.rar` hay que descomprimirlos antes.
- No compatibles: `.cia`, `.3dsx`, los 3DS comprimidos (`.zcci`, `.zcxi`) y los 3DS cifrados.

**Fallos:** abre un issue **aquí** con `DATA/host-previous.log`; no se los mandes a los autores originales.

**Créditos:** PokeDaisy (Lidor Itzhari), Kaizhar (wowilookgood), Azahar, melonDS, kaiHEN y libounce (ouncebrew), DSperate, mGBA y todos
los proyectos de la [lista de arriba](#credits). El mérito es suyo.
