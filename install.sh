#!/usr/bin/env bash
# Install this Noctalia plugin into the local plugin directory (no root needed).
# Usage: ./install.sh [--reload]
set -euo pipefail

src="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/noctalia/local-plugins/liuguang-noctalia-plugin"

mkdir -p "$dest"
cp -f "$src/plugin.toml" "$src/service.luau" "$src/widget.luau" "$src/panel.luau" "$dest/"
cp -f "$src/README.md" "$src/README.en.md" "$src/LICENSE" "$dest/"
mkdir -p "$dest/translations"
cp -f "$src"/translations/*.json "$dest/translations/"

echo "installed to $dest"

if [[ "${1:-}" == "--reload" ]]; then
    noctalia msg plugins enable lovesion/liuguang 2>/dev/null || true
    noctalia msg config-reload 2>/dev/null || true
    echo "plugin enabled"
fi

echo
echo "next:"
echo "  1. noctalia msg plugins enable lovesion/liuguang"
echo "  2. add the 'Liuguang Control' capsule from Settings -> Bar"
