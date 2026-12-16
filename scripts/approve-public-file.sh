#!/bin/bash
# Put file(s) on the approved public list. Only for files Alexis has decided to publish.
# Usage: scripts/approve-public-file.sh <file> [more files]
cd "$(git rev-parse --show-toplevel)" || exit 1
[ $# -gt 0 ] || { echo "usage: scripts/approve-public-file.sh <file>..."; exit 1; }
for f in "$@"; do
  [ -f "$f" ] || { echo "no such file: $f"; exit 1; }
  echo "$f" >> .public-manifest
done
LC_ALL=C sort -u -o .public-manifest .public-manifest
git add .public-manifest "$@"
echo "Approved: $*. Show Alexis the diff before pushing."
