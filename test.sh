#!/bin/sh
# usage: sh test.sh [compiler]     runs every test (default compiler: bin/zc)
cd "$(dirname "$0")" || exit 1
zc=$(readlink -f "${1:-bin/zc}")
d=$(mktemp -d) || exit 1
cp -r zerolib "$d/"
cp tools/runtests.zero "$d/input.zero"
printf '%s' "$PWD" > "$d/project.txt"
printf '%s' "$zc" > "$d/compiler.txt"
if (cd "$d" && "$zc" > log); then (cd "$d" && ./a.out); status=$?
else cat "$d/log"; status=1; fi
rm -rf "$d"
exit $status
