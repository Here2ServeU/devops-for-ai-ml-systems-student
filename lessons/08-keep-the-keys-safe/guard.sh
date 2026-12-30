#!/usr/bin/env bash
# Is a key hiding in the files that Git keeps?
set -euo pipefail
if git grep --cached -nE '(KEY|TOKEN|PASSWORD)=.{8,}'; then
  echo "STOP: that looks like a real key. Take it out of Git."
  exit 1
fi
echo "No keys found."
