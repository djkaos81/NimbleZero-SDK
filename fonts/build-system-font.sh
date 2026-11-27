#!/bin/sh
# SPDX-License-Identifier: MIT
# build-system-font.sh - builds the system font file nz-8.nzf (the file NimbleZero has in
# /usr/share/nz/fonts), for the desktop simulator or your own image.
#
#   fonts/build-system-font.sh [OUT.nzf]        default: fonts/nz-8.nzf
#
# Downloads Fusion Pixel Font 8px (monospaced, BDF) once into fonts/download/, checks its
# SHA-256, and runs make-nz-font.py (Python 3, standard library only).  Then run the
# simulator with NZUI_FONT=fonts/nz-8.nzf (without it, only ASCII is drawn).
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out=${1:-$here/nz-8.nzf}
ver=2026.07.20
zip=fusion-pixel-font-8px-monospaced-bdf-v$ver.zip
sum=2e79d6c09c2ce73990019ac2c4d8df07c519a217799127713692a2d37a739f2f
dl=$here/download
mkdir -p "$dl"
if [ ! -f "$dl/$zip" ]; then
	curl -fL -o "$dl/$zip.part" "https://github.com/TakWolf/fusion-pixel-font/releases/download/$ver/$zip"
	mv "$dl/$zip.part" "$dl/$zip"
fi
echo "$sum  $dl/$zip" | sha256sum -c - >/dev/null || { echo "$zip: wrong checksum" >&2; exit 1; }
rm -rf "$dl/x" && mkdir "$dl/x"
python3 -I -m zipfile -e "$dl/$zip" "$dl/x"
f=$dl/x/fusion-pixel-8px-monospaced
python3 -I "$here/make-nz-font.py" "$out" \
	--base "$here/src/nimblezero-sans-8.bdf" --keys "$here/src/nimblezero-keys-8.txt" \
	--cjk ja="$f-ja.bdf" --cjk zh-hans="$f-zh_hans.bdf" --cjk zh-hant="$f-zh_hant.bdf" --cjk ko="$f-ko.bdf"
