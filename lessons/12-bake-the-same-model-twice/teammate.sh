#!/usr/bin/env bash
# Pretend to be a teammate who changes the homework and tells nobody.
set -euo pipefail
cd "${BAKERY:-$HOME/bakery}/helper"
python3 - <<'PY'
from pathlib import Path
file = Path("data/learn.csv")
lines = file.read_text().splitlines()
swap = {"urgent": "normal", "normal": "urgent"}
for i in range(1, len(lines)):
    text, label = lines[i].split(",")
    if "late" in text or "party" in text:
        lines[i] = f"{text},{swap[label]}"
file.write_text("\n".join(lines) + "\n")
PY
echo "A teammate changed something, and told nobody. Can you find out what?"
