#!/bin/sh
# Proof: a config file named by FD_CONFIG_PATH adds --hidden.
set -eu
FD="${MODJOLT_BUILD}/target/release/fd"
# macOS mktemp uses /var/folders, which the sandbox closes. $TMPDIR is the zone it leaves open.
if [ -z "${TMPDIR:-}" ]; then echo "TMPDIR is not set" >&2; exit 1; fi
tmp="$TMPDIR/fd-hidden-$$"
rm -rf "$tmp"
mkdir -p "$tmp"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/tree"
printf 'x\n' > "$tmp/tree/visible.txt"
printf 'y\n' > "$tmp/tree/.secret.txt"
printf '%s\n' '# always search hidden names' '--hidden' > "$tmp/fd.conf"
cd "$tmp/tree"
out=$(FD_CONFIG_PATH="$tmp/fd.conf" "$FD" --glob '*.txt')
printf '%s\n' "$out" | grep -F '.secret.txt' >/dev/null
printf '%s\n' "$out" | grep -F 'visible.txt' >/dev/null
