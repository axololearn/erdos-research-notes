#!/bin/sh
# Run with the absolute or relative path to nauty 2.8.9 geng as the argument.
set -eu
dir=$(dirname "$0")
work=$(mktemp -d)
trap 'rm -f "$work/g" "$work/pairs" "$work/output"; rmdir "$work"' EXIT
"${CXX:-c++}" -std=c++20 -O3 "$dir/pairs.cpp" -o "$work/pairs"
for a in 4 5 6 7 8 9 10 11 12 13; do
    b=$((15-a))
    if [ "$b" -gt $((a-1)) ]; then b=$((a-1)); fi
    "$1" -qD4 "$a" "$((2*a-b)):$((2*a-2))" > "$work/g"
    "$work/pairs" "$a" < "$work/g" >> "$work/output"
done
cat "$work/output"
cmp "$work/output" "$dir/pairs.txt"
