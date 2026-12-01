# Working on NimbleZero apps

This SDK is for native apps on NimbleZero (M5Stack Cardputer Zero: 320x170 RGB565 screen,
keyboard, no pointer, AArch64 Linux with glibc 2.41).

- **STYLE.md is the authority** on how an app looks and behaves. Read it before designing
  a screen; when a request conflicts with it, say so and ask.
- **Build screens with `nzui/nzui_kit.h`** (title bar, tab row, lists, footer, message,
  confirm, pick, input, options, progress, help). Do not draw your own versions of these.
  `examples/kit-demo.c` shows each one.
- **No literal sizes.** Use `nzui_cw`, `nzui_ch`, `NZK_COLS`, `NZK_ROW_H`, `NZK_TITLE_H`,
  `NZK_TABS_H`, `NZK_FOOT_H`, `NZK_LIST_Y`, `NZK_FOOT_Y`; the system font may get larger.
- **Text is UTF-8.** Measure and cut in cells (`nzui_cells`, `nzui_skip_cells`,
  `nzui_textn`), never in bytes.
- Keys: F/X up/down, Z/C page, Enter open, Backspace up a level, Tab next section, Esc
  back (twice at the top level leaves), Q leave, O options, H keys. Use `nzk_nav` and
  `nzk_leave`. In footers write keys with their symbols: `↵:open  ⇥:next  ⎋:back`.
- The title bar's right end (Bluetooth, Wi-Fi, battery, clock) comes from `nzk_title`;
  test values: `NZK_CLOCK=12:10 NZK_BATTERY=78 NZK_WIFI=off|on|0..3 NZK_BT=off|on|conn|audio`.
- Test in the desktop simulator: build with `-DNZUI_SDL`, run headless with
  `SDL_VIDEODRIVER=dummy NZUI_KEYS=... NZUI_SCREENSHOT=out.ppm` and look at the picture.
  `NZUI_FONT=fonts/nz-8.nzf` (from `fonts/build-system-font.sh`) for non-ASCII text.
  A simulator run is not a test on the device; say which one you did.
- Changes to the kit or the guide: keep `nzui/` and STYLE.md in agreement, and note the
  change and its date in STYLE.md's status line.
