#!/bin/sh
# Builds Chisel and puts it in your apps (nothing needs your password). ./install.sh remove takes it out again.
set -e
cd "$(dirname "$0")"
bin="$HOME/.local/bin"; data="${XDG_DATA_HOME:-$HOME/.local/share}"
if [ "$1" = remove ]; then
    rm -f "$bin/chisel" "$data/applications/chisel.desktop" "$data/icons/hicolor/scalable/apps/chisel.svg"
    echo "Chisel is gone. Its settings are still in ${XDG_CONFIG_HOME:-$HOME/.config}/chisel."
    exit 0
fi
command -v cargo >/dev/null || { echo "Chisel is built with Rust: install rust (cargo) first." >&2; exit 1; }
cargo build --release --locked
mkdir -p "$bin" "$data/applications" "$data/icons/hicolor/scalable/apps"
install -m755 target/release/chisel "$bin/chisel"
install -m644 chisel.svg "$data/icons/hicolor/scalable/apps/chisel.svg"
sed "s|^Exec=.*|Exec=\"$bin/chisel\"|" chisel.desktop > "$data/applications/chisel.desktop"
echo "Done: Chisel is in your apps. For a key that starts and stops it, put this on a shortcut of your desktop:"
echo "  $bin/chisel toggle"
