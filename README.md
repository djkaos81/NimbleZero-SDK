# NimbleZero SDK

For writing native apps for **NimbleZero**, a Linux system for the M5Stack Cardputer Zero
(320x170 screen, keyboard, no pointer):

- **[STYLE.md](STYLE.md)**: the style guide. How an app looks and which keys do what.
- **`nzui/`**: the kit that implements the guide. Header-only C, no dependencies beyond
  libc. The same source builds for the device (framebuffer and evdev) and, with
  `-DNZUI_SDL`, for a desktop window.
  - `nzui.h`: screen, keys and UTF-8 text.
  - `nzui_kit.h`: title bar, tabs, lists, footer and the standard screens.
  - `nzui_app.h`: modifier keys, raw keys, a file chooser and test hooks, for apps with
    typed text.
  - `nz_keymap.h`: the Cardputer's Sym layer.
- **`examples/`**: `kit-demo.c` shows every standard screen; `snake.c` is a small game.
- **`template/`**: a minimal app with a Makefile (`make sim`, `make`, `make deb`).
- **`tools/nz-mkdeb`**: packages an app as an ordinary `.deb` with a launcher entry.
  `--title` is the name in the launcher and the Store (`NZ-Title`), `--description` the
  Store's one-line summary, `--section` the Debian section (default `misc`).
- **`fonts/`**: the system font. Its sources, the generator, and a script that builds
  `nz-8.nzf`.

## Quick start (desktop simulator)

Needs a C compiler, SDL2 (`libsdl2-dev`), Python 3 and curl.

```sh
fonts/build-system-font.sh                 # once: fonts/nz-8.nzf (downloads Fusion Pixel, 15 MB)
cd template && make sim
NZUI_FONT=../fonts/nz-8.nzf ./hello-sim    # a window, 3x scaled; PC keys
```

Without `NZUI_FONT` (and outside a NimbleZero device, which has the font in
`/usr/share/nz/fonts`) only ASCII is drawn.

Headless runs, for tests: `SDL_VIDEODRIVER=dummy NZUI_KEYS="down,down,enter,q"
NZUI_SCREENSHOT=out.ppm ./hello-sim`. The screenshot is written when the program ends.

## Building for the device

NimbleZero is AArch64 with glibc 2.41. Use any AArch64 glibc cross compiler whose glibc
is not newer, for example Debian 13's `gcc-aarch64-linux-gnu` or Ubuntu 24.04's:

```sh
cd template && make CROSS_COMPILE=aarch64-linux-gnu-
make deb                                   # hello_1.0_arm64.deb
scp hello_1.0_arm64.deb zero@<address>:/tmp/ && ssh -t zero@<address> sudo dpkg -i /tmp/hello_1.0_arm64.deb
```

The device's user is `zero` (root cannot log in); its address is in Options > About and
Services. An app is installed to `/opt/<name>/` and gets a
`/usr/share/applications/<name>.desktop`. The launcher shows it.

Screenshots on the device: Print Screen (Fn+J) in any app, or `nz-screenshot` over SSH;
the PNG files are in `/home/zero/Screenshots/` (from image dev23).

## Using the kit in your app

Copy `nzui/` into your project. Or keep the whole SDK in your repository with
`git subtree`, update it with `git subtree pull`, and compile with
`-I nimblezero-sdk/nzui`:

```sh
git subtree add --prefix nimblezero-sdk https://github.com/djkaos81/NimbleZero-SDK main --squash
```

In exactly one `.c` file:

```c
#define NZUI_IMPLEMENTATION
#define NZUI_KIT_IMPLEMENTATION
#include "nzui.h"
#include "nzui_kit.h"
```

Rules the kit can't enforce:
- Lay out with the kit's measures (`NZK_ROW_H`, `NZK_COLS`, `nzui_cw`, ...), never with
  literal 8s. The font may become larger later.
- Never cut UTF-8 text by bytes.

STYLE.md, section Text, has the details.

## Versions

The SDK is tagged with the NimbleZero version it matches. The kit's text handling and
measures (UTF-8, the system font, sizes from the font) need images from **dev18** on.
Older systems draw ASCII only.

## Licences

- Code and the style guide: **MIT** ([LICENSE](LICENSE)).
- Fonts: the font file and `nzui/nzui_font_ascii.h` are built from fonts under the
  **SIL Open Font License 1.1**. These are *NimbleZero Sans 8* (converted from Press
  Start 2P, `fonts/src/OFL-nimblezero-sans.txt`) and *Fusion Pixel Font* by TakWolf
  (downloaded by the build script, licences inside its archive).
- The key symbols in `fonts/src/nimblezero-keys-8.txt` are MIT or OFL 1.1, at your choice.

## For AI assistants

[CLAUDE.md](CLAUDE.md) summarises how to build an app that follows the guide.
