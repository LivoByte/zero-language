#!/bin/sh
cd "$(dirname "$0")" || exit 1
[ -s bin/zc ] || { echo "bin/zc is missing or empty: extract the zip again"; exit 1; }
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/zero"
cp bin/zc "$HOME/.local/share/zero/zc" && chmod +x "$HOME/.local/share/zero/zc"
cp -r zerolib "$HOME/.local/share/zero/"
cp zero.sh "$HOME/.local/bin/zero" && chmod +x "$HOME/.local/bin/zero"
echo "Zero is installed"
