#!/usr/bin/env bash
# The course helper.
#
#   scripts/course.sh start 5     get ~/bakery ready for the beginning of Lesson 5
#   scripts/course.sh stop        stop the boxes and delete the practice cluster
#
# start never deletes your work. It moves an old ~/bakery out of the way first.
set -euo pipefail
COURSE="$(cd "$(dirname "$0")/.." && pwd)"
export BAKERY="${BAKERY:-$HOME/bakery}"

take() { cp -R "$COURSE/lessons/$1/$2" "$BAKERY/$3"; }
save() { git add -A; git commit -q --no-verify -m "$1"; }
change() {
  python3 - "$@" <<'PY'
import sys
from pathlib import Path
file, old, new = sys.argv[1:]
text = Path(file).read_text()
assert old in text, f"{old!r} is not in {file}"
Path(file).write_text(text.replace(old, new, 1))
PY
}

# One helper for each lesson. It does what you do by hand in that lesson.
lesson_2() {
  git init -q -b main
  save "The bakery opens"
  change menu.py '    "cake": 20,' $'    "cake": 20,\n    "pie": 12,'
  save "Add pie to the menu"
}
lesson_3() {
  change menu.py '    "pie": 12,' $'    "pie": 12,\n    "muffin": 3,'
  change menu.py '"cookie": 2' '"cookie": 3'
  save "Add muffins, and a new cookie price"
}
lesson_4() {
  take 04-let-a-script-do-it test_menu.py .
  take 04-let-a-script-do-it check.sh .
  change menu.py '        money = money' $'        if how_many < 1:\n            raise ValueError("order at least one")\n        money = money'
  save "Add checks, and refuse negative orders"
}
lesson_5() {
  take 05-pack-it-in-a-box Dockerfile .
  save "Pack the shop in a box"
}
lesson_6() {
  take 06-run-a-team-of-boxes book .
  take 06-run-a-team-of-boxes compose.yaml .
  save "Add the order book"
}
lesson_7() {
  mkdir -p .github/workflows
  take 07-a-robot-checks-your-work check.yml .github/workflows/
  save "Let a robot check every change"
}
lesson_8() {
  take 08-keep-the-keys-safe guard.sh .
  echo ".env" >> .gitignore
  change check.sh 'echo "ALL GOOD"' $'echo "== Is a key hiding in here?"\nbash guard.sh\necho "ALL GOOD"'
  cp guard.sh .git/hooks/pre-commit
  chmod +x .git/hooks/pre-commit
  save "Guard against keys in Git"
}
lesson_9() {
  for file in kind.yaml shop.yaml ship.sh; do take 09-ship-it-and-undo-it "$file" .; done
  echo 2 > VERSION
  save "Ship version 2"
}
lesson_10() {
  mkdir -p infra
  take 10-build-from-a-plan main.tf infra/
  printf '%s\n' "infra/.terraform/" "infra/*.tfstate*" "infra/towns/" >> .gitignore
  save "Build the signs from a plan"
}
lesson_11() {
  take 11-watch-the-shop watch .
  save "Watch the shop"
}
lesson_12() {
  take 12-bake-the-same-model-twice helper .
  printf '%s\n' "helper/model.json" "helper/receipt.json" >> .gitignore
  change helper/settings.json '"seed": null' '"seed": 42'
  save "Add the AI helper, with a seed"
}

start() {
  local lesson="${1:-}"
  [[ $lesson =~ ^[0-9]+$ ]] && ((lesson <= 13)) || { echo "Which lesson, 0 to 13? Example: scripts/course.sh start 5"; exit 2; }
  if ((lesson < 2)); then echo "Lesson $lesson starts with nothing. You are ready."; return; fi
  if [ -e "$BAKERY" ]; then
    old="$BAKERY-old-$(date +%Y%m%d-%H%M%S)"
    while [ -e "$old" ]; do old="${old}x"; done
    mv "$BAKERY" "$old"
    echo "I moved your old project to $old"
  fi
  cp -R "$COURSE/app" "$BAKERY"
  cd "$BAKERY"
  for ((n = 2; n < lesson; n++)); do "lesson_$n"; done
  echo "Ready for Lesson $lesson. Now type:  cd $BAKERY"
}

stop() {
  docker rm -f shop helper >/dev/null 2>&1 || true
  if [ -f "$BAKERY/compose.yaml" ]; then (cd "$BAKERY" && docker compose down --remove-orphans); fi
  if command -v kind >/dev/null; then kind delete cluster --name bakery; fi
  echo "All stopped. Your project is still in $BAKERY"
}

case "${1:-}" in
  start) start "${2:-}" ;;
  stop) stop ;;
  *) sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; exit 2 ;;
esac
