#!/bin/sh
# usage: zero program.zero    -> makes ./program
# Only names ending in .zero are accepted: the result is named after the file
# without .zero, so any other name could be overwritten by its own program.
case "${1##*/}" in
  ?*.zero) ;;
  *) echo "usage: zero program.zero   (the file name must end in .zero)"; exit 1 ;;
esac
[ -f "$1" ] || { echo "zero: there is no file $1"; exit 1; }
name=${1##*/}
out="$PWD/${name%.zero}"
src=$(dirname -- "$1")
tmp=$(mktemp -d) || exit 1
cp -- "$src"/*.zero "$tmp/"
cp -r "$HOME/.local/share/zero/zerolib" "$tmp/"
cp -- "$1" "$tmp/input.zero"
if (cd "$tmp" && "$HOME/.local/share/zero/zc") && [ -f "$tmp/a.out" ]; then
  if cp "$tmp/a.out" "$out" && chmod +x "$out"; then echo "made $out"; status=0
  else status=1; fi
else status=1; fi
rm -rf "$tmp"
exit $status
