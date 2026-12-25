#!/usr/bin/env bash
# Installs the pinned Godot (and optionally the export templates) on Linux, with checksums verified.
# Usage: tools/install_godot.sh <folder> [--templates]
set -euo pipefail
VERSION="4.8"
EDITOR_SHA512="3b56f9fe8f0ea24c9af9ed820d6f7897664aef4aa0fba5fa8cfc2ed6022782bba1a7a1ca69b940e680b0e942b3e154c651db1609c9eb9c96f31f2fad8352193b"
TEMPLATES_SHA512="1a9f118018565249d83751c9278940b08c1c00bf5c02951a55741a122cefed497fe7178832ec3818b3887f7adab03b0e4f07b0526080325292d2a08679f7e307"
BASE="https://github.com/godotengine/godot/releases/download/${VERSION}-stable"
dest="$1"
mkdir -p "$dest"

fetch() { # url-name sha512
	curl -fsSL --retry 5 --retry-all-errors "$BASE/$1" -o "$tmp/$1"
	echo "$2  $tmp/$1" | sha512sum -c -
}

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

if [ ! -x "$dest/godot" ]; then
	fetch "Godot_v${VERSION}-stable_linux.x86_64.zip" "$EDITOR_SHA512"
	unzip -q "$tmp/Godot_v${VERSION}-stable_linux.x86_64.zip" -d "$tmp"
	install -m 755 "$tmp/Godot_v${VERSION}-stable_linux.x86_64" "$dest/godot"
fi

if [ "${2:-}" = "--templates" ]; then
	templates="$HOME/.local/share/godot/export_templates/${VERSION}.stable"
	if [ ! -f "$templates/macos.zip" ] || [ ! -f "$templates/web_nothreads_release.zip" ]; then
		fetch "Godot_v${VERSION}-stable_export_templates.tpz" "$TEMPLATES_SHA512"
		mkdir -p "$templates"
		# Only the platforms we build, because the full set is over 2 GB.
		unzip -qoj "$tmp/Godot_v${VERSION}-stable_export_templates.tpz" \
			templates/macos.zip templates/web_nothreads_debug.zip \
			templates/web_nothreads_release.zip templates/version.txt -d "$templates"
	fi
fi
"$dest/godot" --version
