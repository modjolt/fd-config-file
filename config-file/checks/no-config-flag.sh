#!/bin/sh
# Proof: --no-config ignores FD_CONFIG_PATH, and the flag itself is accepted.
set -eu
FD="${MODJOLT_BUILD}/target/release/fd"
if [ -z "${TMPDIR:-}" ]; then echo "TMPDIR is not set" >&2; exit 1; fi
tmp="$TMPDIR/fd-noconfig-$$"
rm -rf "$tmp"
mkdir -p "$tmp"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/tree"
printf 'x\n' > "$tmp/tree/visible.txt"
printf 'y\n' > "$tmp/tree/.secret.txt"
printf '%s\n' '--hidden' > "$tmp/fd.conf"
cd "$tmp/tree"
out=$(FD_CONFIG_PATH="$tmp/fd.conf" "$FD" --no-config --glob '*.txt')
printf '%s\n' "$out" | grep -F 'visible.txt' >/dev/null
if printf '%s\n' "$out" | grep -F '.secret.txt' >/dev/null; then
  echo "hidden file listed even with --no-config" >&2
  exit 1
fi
