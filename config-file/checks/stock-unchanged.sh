#!/bin/sh
# Guard: with FD_CONFIG_PATH unset, hidden names stay hidden.
set -eu
FD="${MODJOLT_BUILD}/target/release/fd"
if [ -z "${TMPDIR:-}" ]; then echo "TMPDIR is not set" >&2; exit 1; fi
tmp="$TMPDIR/fd-stock-$$"
rm -rf "$tmp"
mkdir -p "$tmp"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/tree"
printf 'x\n' > "$tmp/tree/visible.txt"
printf 'y\n' > "$tmp/tree/.secret.txt"
cd "$tmp/tree"
unset FD_CONFIG_PATH
out=$("$FD" --glob '*.txt')
printf '%s\n' "$out" | grep -F 'visible.txt' >/dev/null
if printf '%s\n' "$out" | grep -F '.secret.txt' >/dev/null; then
  echo "hidden file listed with no config" >&2
  exit 1
fi
