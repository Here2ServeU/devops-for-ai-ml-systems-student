#!/usr/bin/env bash
# Is my computer ready for the course?   scripts/check-tools.sh
set -uo pipefail
missing=0
pass() { echo "  PASS  $1"; }
fail() { echo "  FAIL  $1"; missing=$((missing + 1)); }
tool() { if command -v "$1" >/dev/null 2>&1; then pass "$1"; else fail "$1 is missing. You need it from Lesson $2."; fi; }

echo "== Tools"
tool git 2
tool python3 2
tool curl 2
tool docker 5
tool gh 7
tool kind 9
tool kubectl 9
tool terraform 10

echo "== Settings"
if [ -n "$(git config user.name)" ] && [ -n "$(git config user.email)" ]; then
  pass "Git knows your name"
else
  fail "Git does not know you yet. See Lesson 1, step 4."
fi
if docker info >/dev/null 2>&1; then pass "Docker is running"; else fail "Docker is not running. Open Docker Desktop, and wait a minute."; fi
if docker compose version >/dev/null 2>&1; then pass "Docker Compose is here"; else fail "Docker Compose is missing. It comes with Docker Desktop."; fi

echo
if [ "$missing" -eq 0 ]; then
  echo "Your computer is ready."
else
  echo "$missing thing(s) to fix. Fix them, and run this again."
  exit 1
fi
