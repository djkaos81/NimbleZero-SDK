# NimbleZero app style guide

How apps for NimbleZero (the Linux system for the M5Stack Cardputer Zero) look and
behave: one screen of 320x170 pixels, a keyboard and no pointer. This file is part of the
[NimbleZero SDK](README.md); the kit in `nzui/` follows it, so an app built with the kit
follows the guide without further effort.

Status: first version, 2026-11-21; **changed 2026-11-25 (owner): tabs get a row of their
own; the title bar holds the app's name only, also on the page of one item; the help text
for the selected entry is the line above the footer. Changed 2026-11-27 (owner): one
sans-serif system font, all text is Unicode, measures follow the font's cell (section
Text); footers show keys as symbols (↵ ⇥ ⎋ ...); the title bar shows Bluetooth and Wi-Fi;
one cell between the battery and the clock. Kit fixes 2026-11-27: `nzui_poll` reopens the
keyboards only when the set of input devices changes (checked at most every 2 s); a path
line and a list under a tab row (`nzk_subline_at`, `NZK_TAB_SUB_Y`, `NZK_TAB_LIST_Y`,
`NZK_TAB_ROWS`); `tools/nz-mkdeb` writes the Store's name (`NZ-Title`), `Section` and
`Description`. Changed 2026-11-27 (owner): the Cardputer's keyboard repeats held keys
(from image dev20); `nzk_leave` ignores repeats. Added 2026-11-28 (owner): Print Screen
(Fn+J) saves a screenshot, system-wide; `nzui_cells(NULL)` returns 0; `nzk_secret` (input
shown as `*`, for passwords); Snake example on the kit. Changed 2026-11-30 (owner): the Wi-Fi and Bluetooth icons are
drawn by the kit as larger pixel icons (no longer font glyphs), dim when on but not
connected; the Bluetooth rune turns orange while an audio device is connected
(`NZK_ORANGE`, `NZK_BAR_DIM`, `NZK_BT=audio`).** It writes down what the launcher (v0.1.0)
and the Media Player (0.1.1) already do, with the owner's decisions where the two differed.
The same rules as code: `nzui/nzui_kit.h`. An app that uses the kit follows this guide
without further effort; `examples/kit-demo.c` shows every standard screen.

NimbleCommander is the first app built on the kit; Text Editor, Image Viewer and NimbleTerm
(2026-11-21) are built on it too, see the last section. Since 2026-11-25 (image dev14) the
list program of the system, `nz-pick`, is built on the kit as well, and with it the
Store, Options, Services and System update; since dev19 the launcher too. Not yet brought
in line: Media Player, Snake, Diagnostics, Wi-Fi setup, and the steps of Options that type or print text
on the console (password, erase all data, about, the download of a system update). The kit
has run in the desktop simulator and the emulator only.

This repository is the kit's and the guide's home. The system and the apps in
NimbleZero-apps carry copies of `nzui/`; on 2026-11-27 the apps' copies were older than
this one (no tab row, no Unicode) and are to be brought up to date.

## Screen

320x170 pixels, one system font with an 8x8 cell today: 40 columns (section Text). Black
background. Three zones, four in an app with sections (pixels for the 8x8 cell):

| Zone | Pixels | Content |
|---|---|---|
| Title bar | y 0-11 | blue; the app's name at the left, battery and clock at the right |
| Tab row | y 12-23 | only in an app with sections: dark grey; the sections as tabs |
| Body | from y 12 (24 under a tab row) to 158 | lists, text, the app's own picture |
| Footer | y 159-169 | dark; key hints in grey |

A game or a picture may take the whole screen while it is playing. Its menus follow the guide.

## Text

Decided 2026-11-27 (owner), in images from dev18:

- **One system font** for every screen, sans-serif, on a fixed grid of cells. Latin with
  its accents, Greek and Cyrillic: *NimbleZero Sans 8* (converted from Press Start 2P).
  Chinese, Japanese and Korean: *Fusion Pixel 8px*. No serif font beside it, no
  proportional text. File: `/usr/share/nz/fonts/nz-8.nzf`; `nzui.h` reads it.
- **All text is UTF-8.** `nzk_text` and friends take UTF-8; never cut a string by bytes
  (`cut -c`, `fold`, `substr`, `%.20s`): count *cells* (`nzui_cells`, `nzui_skip_cells`,
  `nzui_textn`). A script hands whole lines to `nz-pick`, which wraps and cuts them.
- **East Asian text** is drawn in the form set in Options > East Asian text (Japanese,
  Chinese Simplified, Chinese Traditional, Korean; default Japanese). A text that
  contains kana is always drawn in the Japanese form. The text is only displayed; there is
  no input method.
- **Sizes come from the font**, never from literal numbers: cell `nzui_cw` x `nzui_ch`,
  columns `NZK_COLS`, rows and bars `NZK_ROW_H`, `NZK_TITLE_H`, `NZK_TABS_H`,
  `NZK_FOOT_H`, `NZK_LIST_Y`, `NZK_FOOT_Y`. Today they give the numbers in this guide
  (8x8 cell, 40 columns, rows of 10). A larger system font may come later; an app written
  this way then needs no change of its layout code, only a look at screens that are full.
- **Key symbols:** the font has our own symbols for keys: ↵ Enter, ⇥ Tab, ⇤ Shift+Tab,
  ⌫ Backspace, ⎋ Esc, ␣ Space, ⇧ Shift, ⌃ Ctrl, ⌥ Opt, ⇞ ⇟ Page up/down, and the
  arrows ← ↑ → ↓. Footers use them (section Footer). Letter keys stay letters.
- **Status icons** (Private Use Area of the font): Wi-Fi U+E010 (on, not connected) and
  U+E011-E014 (connected, signal weak to excellent); Bluetooth U+E020 (on) and U+E021
  (connected). The title bar no longer uses them (since 2026-11-30 the kit draws its own,
  larger icons; see Title bar); they stay in the font for text.

## Colours

Use the names; do not invent numbers for the same purpose.

| Name | RGB | For |
|---|---|---|
| `NZK_BG` | 0,0,0 | background, the open tab |
| `NZK_TEXT` | 235,235,235 | normal text |
| `NZK_TEXT2` | 200,200,200 | long passages (help screens, text between list rows) |
| `NZK_MUTED` | 120,120,120 | hints, sizes, versions, comments, paths |
| `NZK_BAR` | 30,70,170 | title bar |
| `NZK_TAB_OFF` | 170,190,230 | tab that is not open |
| `NZK_HI` | 250,200,60 | selected row's text, open tab and the line under it, cursor, progress, battery 16-35 % |
| `NZK_SEL` | 40,40,60 | selected row's background |
| `NZK_FOOT` | 25,25,25 | footer, tab row, scrollbar track |
| `NZK_LINK` | 120,190,255 | folders, values of settings, headings in a list |
| `NZK_RED` | 230,60,60 | errors, battery up to 15 % |
| `NZK_GREEN` | 90,220,110 | success, battery above 35 % |
| `NZK_ORANGE` | 255,150,40 | title bar: Bluetooth with an audio device connected |
| `NZK_BAR_DIM` | 110,135,200 | title bar: Wi-Fi or Bluetooth on but not connected; Wi-Fi arcs above the signal |

## Title bar

- 12 pixels high, text at y = 2, title 4 pixels from the left.
- The title is the **app's name** on its main screen (`NimbleCommander`, `Store`), and the
  name of the screen elsewhere (`Options`, `Keys`, `Copy`). Paths and other changing
  content go into the body.
- A page about **one item** (in the Store: one app) keeps the app's name as its title.
  The item's name is the first line of the body, as a heading.
- **Nothing but the name goes at the left of the title bar.** Sections are not shown here
  (until 2026-11-25 they were); they have their own row, see Tabs.
- Always at the right, from right to left: **clock, battery, Wi-Fi, Bluetooth**.
  - Clock `HH:MM`, 4 pixels from the right edge.
  - Battery: its level in per cent, one cell left of the clock; left of that the icon, an
    outline with a fill in proportion. While charging, a lightning bolt crosses the
    outline. No fuel gauge: no battery.
  - The Wi-Fi and Bluetooth icons are pixel icons 9 pixels high (13 and 6 wide), centred
    in the bar; with a larger system font they grow by whole steps (a 16-pixel cell: twice).
  - Wi-Fi, 4 pixels left of the battery: **not shown when Wi-Fi is off**. On but not
    connected: the whole fan dim (`NZK_BAR_DIM`). Connected: the dot and the arcs up to the
    signal in white, the rest dim (0 to 3 arcs).
  - Bluetooth, 4 pixels further left: **not shown when Bluetooth is off** (or there is no
    adapter). On: the rune dim. Connected: white. **An audio device (headphones, a
    speaker) connected: orange** (`NZK_ORANGE`); the system marks this with
    `/run/nz/bt-audio`.
- An app may put one short text (a version, a count) left of these.

## Tabs

- An app with sections shows them as a **row of tabs directly under the title bar**
  (`nzk_tabrow`): 12 pixels high, y 12-23, the whole width, background `NZK_FOOT`, so that
  it reads as a band of its own between the blue title bar and the black body.
- The open tab: yellow name on a black field with a 2-pixel yellow line under it. The
  others: pale blue (`NZK_TAB_OFF`) on the band.
- Names are short enough that all tabs fit in 40 columns, 2 columns between them
  (`NimbleZero  M5Stack  Dependencies`). A tab that does not fit is not drawn; do not rely
  on that.
- **Tab** goes to the next tab and from the last back to the first. The footer says
  `⇥:next`.
- Under a tab row everything in the body starts 12 pixels lower: a path line at y = 26
  (`nzk_subline_at(NZK_TAB_SUB_Y, ...)`), the first compact row at y = 26 (36 under a path
  line: `NZK_TAB_LIST_Y`, `NZK_TAB_ROWS` rows), one row less. `examples/kit-demo.c`,
  tab Files, shows it.

## Footer

- 11 pixels high (`NZK_FOOT_H`), text at `NZK_FOOT_TY`, at most 39 cells.
- The footer is for key hints only. Status, details and errors go into the body.
- Form: `Key:action`, two spaces between entries, most important first:
  `↵:open  ⇥:next  O:options  H:keys`. Lower-case actions. Keys with a symbol are
  written with it (↵ ⎋ ⇥ ⇤ ⌫ ␣ ← ↑ → ↓); letters as printed on the key. The kit also shows
  a key name it is given (`Enter:open`) as its symbol, and shows names when the system font
  is missing.
- An app with many functions may use a **key bar** instead (`nzk_keybar`): one short label
  per function, labels touching, the first character of each is its key and is yellow:
  `Help2Usr3View4Edit5Cp6Mv7Mkdir8DelOption`. Digits are for functions, a letter where the
  key is a standard one (H, O).
- A screen that waits for any key says `Press a key`.
- While the app waits for the second Esc: `Press ⎋ again to leave`.

## Lists

Two kinds. A screen uses one of them.

| | Menu list | Compact list |
|---|---|---|
| For | a few named things with a description: apps, actions | many things: files, channels, settings, packages |
| Row | 18 pixels: name, grey comment below | 10 pixels: one line, optional text at the right edge |
| Rows on screen | 8 | 13 between a path line or the title and the help line (12 under a tab row); 14 with neither |
| Selected | background `NZK_SEL`, yellow name, `>` in front | background `NZK_SEL`, yellow name |

- The selection **stops at the first and the last entry**; it does not wrap around.
- Paging moves by one screenful.
- A list longer than the screen gets a 2-pixel scrollbar at its right edge; the selection
  bar ends 3 pixels before it.
- A name too long for its row ends in `~`; in the selected row it moves sideways instead.
- Folders: `/` in front, `NZK_LINK`. Sizes, versions and similar: right edge, `NZK_MUTED`.
- One grey line under the title (y = 14; y = 26 under a tab row) may carry the **path**.
  Of a long path the end is shown.
- The **help text for the selected entry** (in the Store, the summary of the selected
  app; in Options, what the setting does) is one grey line **directly above the footer**
  (y = 149), with a 1-pixel line in `NZK_FOOT` over it. A help text that is too long rests
  for a second and then moves sideways; it starts from its beginning when another entry is
  selected (`nzk_helpline`; until 2026-11-25 it stood under the title).
- A list may be divided by headings (`NZK_LINK`, at the left edge, cannot be selected) and
  may carry lines of text between its rows (`NZK_TEXT2`, cannot be selected).
- Two lists side by side: the one with the keys shows its selected row as above; the
  other keeps the background but not the yellow text.

## Keys

| Key | Meaning everywhere |
|---|---|
| F / X, Up / Down | previous / next entry |
| Z / C, Left / Right, PgUp / PgDn | page up / down; on a setting: previous / next value |
| Enter | open, run, confirm |
| Backspace | one level up (folder above, previous screen) |
| Tab | next section or pane. Nothing on a screen without sections. |
| Esc | back. At the top level: twice within 2.5 s leaves the app. The key at the top left (`` ` ``, Esc with Fn) counts as Esc. |
| Q | leave the app from the top level |
| O | options |
| H | key overview |
| R | read again (refresh) |
| Space | toggle or pause |
| Print Screen (Fn+J) | screenshot: the system saves the screen to `~/Screenshots/` (from image dev23). Apps never use this key. |

- F, X, Z and C carry the arrow legends on the Cardputer and work without Fn. Wherever text
  is typed they are letters and nothing else; such a screen moves with the real arrow keys (Fn).
- Digits are free for an app's functions (key bar). Other letters are the app's own. Do not give the letters above another meaning on a
  screen where the standard meaning could be expected.
- A key that is held down repeats for moving; it never confirms, deletes or leaves. The
  keyboard repeats like a PC's (from image dev20: after 250 ms, about 30 times a second);
  a repeat arrives as an event with value 2. Act on value 1 only for anything but moving
  (`nzk_leave`, the kit's questions and `nz-pick` already do).
- Ctrl+Alt+Backspace belongs to the launcher (it ends the app). So does Print Screen
  (`KEY_SYSRQ`; Fn+J on the Cardputer, PrtSc on a USB keyboard): the launcher saves the
  framebuffer as a PNG and blinks the backlight once. A picture on a hardware plane of
  its own (GPU-decoded video) is not in it. From a shell: `nz-screenshot [FILE]`.

## Standard screens

| Screen | Kit call | Look |
|---|---|---|
| Message | `nzk_message` | title; one white and one grey line at y = 50 and 64; `Press a key` |
| Question | `nzk_confirm` | the same, footer `↵:<action>  ⎋:cancel`. Name the action (`delete`), not "OK". |
| Question with several answers | `nzk_ask` | the same, one footer entry per answer: `↵:replace  S:skip  A:all  ⎋:cancel` |
| Pick one | `nzk_pick` | compact list under the title; `↵:choose  ⎋:back` |
| Text input | `nzk_input` | prompt, framed field, yellow cursor; `↵:OK  ⎋:cancel` |
| Password input | `nzk_secret` | the same, typed text shown as `*` |
| Options | `nzk_options` | compact list: name left, value right in `NZK_LINK`; help for the selected setting above the footer; `Z/C/↵:change  ⎋:back`. Changes apply at once; the app saves them on leaving. |
| Key overview | `nzk_help` | up to 12 lines of `NZK_TEXT2`; version at the right of the title |
| Progress | `nzk_progress` | two lines and a yellow bar; footer `⎋:cancel` if it can be cancelled |

Shell scripts get the same screens from `nz-pick`: a list (with `-T` and `-a` a tab row,
with `-o` a list of settings), `--message`, `--confirm`, and `--progress`, which shows
each line a running command prints as the grey second line. A step that takes time shows
a progress screen and ends with a message (`<name> is installed`, or what went wrong);
it does not leave the output of a tool on the screen. Between two screens of the same
app the text console must not show (`NZ_PICK_KEEP=1`: the last picture stays until the
next one is drawn).

## Behaviour

- The screen switches off after the time set in the launcher's Options; the first key
  only wakes it. An app that shows something to watch keeps it on meanwhile.
- Text is UTF-8 and drawn with the system font (section Text). Until dev17 it was drawn
  as ASCII; apps built with an older copy of the kit still drop accents and show `?`.
- Settings live in `~/.config/<app>/`, never next to the program.
- Wording: sentence case, no full stop in titles and footers, plain words ("folder above",
  not "parent directory").

## Apps with typed text, pictures, and a terminal (2026-11-21: proposals)

Written down from Text Editor 0.1.0, Image Viewer 0.1.0 and NimbleTerm 0.1.0. **Not yet
confirmed by the owner**; none of it changes a rule above. Shared code: `nzui_app.h`
(modifier keys, raw keys, file chooser, test hooks; in `nzui/` of this SDK) and
`nzui_fonts.h` (6x8 and 4x6 fonts, line-drawing characters; in the apps of NimbleZero-apps
only, because its fonts are the Linux kernel's, under GPL-2.0).

### Where every letter is text (editor)

- Commands are **Ctrl+letter**, with the letters people know: Ctrl+S save, Ctrl+Q leave,
  Ctrl+F find, Ctrl+C / X / V copy / cut / paste, Ctrl+Z / Y undo / redo, Ctrl+O options,
  Ctrl+H keys.
- **Esc opens a menu** (a "pick one" screen) that lists every command, so nothing has to
  be remembered. Esc again closes it. Esc never leaves such an app by itself.
- Footer: the same form as elsewhere, `Ctrl+S:save  Ctrl+F:find  ⎋:menu`.
- Leaving with unsaved changes asks: `↵:save  D:don't save  ⎋:back`.
- Title: the file's name, `*` in front while there are unsaved changes; position at the
  right as `line:column`.
- Cursor: a `NZK_HI` bar under the character. Selected text: `NZK_BAR` background.
- The same app shows a file read-only with the standard keys (F X Z C, S find, E edit).

### Smaller text

- An app that shows a lot of text may offer "Text size: Small" with the 6x8 font (52-53
  columns, the size of the text console). Normal stays the 8x8 font. Bars and menus are
  always 8x8.
- The 4x6 font (80 columns) is for the terminal only.

### Pictures

- Space switches between the picture alone on the whole screen and the picture with title
  bar and footer.
- Enter goes closer, Backspace back out (the standard "open" and "one level up"); F X Z C
  move around while closer and go to the previous / next picture otherwise.

### Terminal

- Every key belongs to the program in the terminal, so there is **no footer**; the title
  bar carries the one hint, at the right: `Fn+H:menu`.
- **Fn+H** (the key code KEY_HELP; also Ctrl+Alt+H) opens the app's menu. Proposed as the
  menu key for any future app that has to pass all ordinary keys on.
- While scrolled back the footer appears with the standard keys:
  `F/X:line  Z/C:page  ⎋:back`.

### Open questions for the owner

1. The terminal's name. It is "NimbleTerm" in the launcher because the system already has
   an entry called "Terminal" (the text console). Rename, or replace that entry in the
   next version of the system?
2. NimbleCommander's key bar is full (40 columns), so T (terminal) is not on it; it is in
   the key overview and in the 2 menu. Acceptable, or should the bar change?
3. Terminal without a footer, and a title bar that can be switched off: an exception to
   "the footer is always used for hotkey info".
4. Normal (39 columns) as the editor's default text size, Medium (53) as the terminal's.
