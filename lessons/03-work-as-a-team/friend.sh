#!/usr/bin/env bash
# Pretend to be a friend who changes the cookie price on main.
set -euo pipefail
cd "${BAKERY:-$HOME/bakery}"
git switch -q main
python3 - <<'PY'
from pathlib import Path
menu = Path("menu.py")
menu.write_text(menu.read_text().replace('"cookie": 2', '"cookie": 3'))
PY
git commit -qam "Cookies cost 3 now"
echo "Your friend changed the cookie price on main."
