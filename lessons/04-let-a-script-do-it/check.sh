#!/usr/bin/env bash
# Check the bakery before we save or ship it.
set -euo pipefail
cd "$(dirname "$0")"
echo "== Can Python read every file?"
python3 -m compileall -q *.py
echo "== Does the shop keep its promises?"
python3 -m unittest -v
echo "ALL GOOD"
