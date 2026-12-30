#!/usr/bin/env bash
# Test, train, judge, pack. One red step stops everything below it.
set -euo pipefail
cd "$(dirname "$0")"
echo "== 1. Test: is the homework clean?"
python3 -m unittest
echo "== 2. Train: bake the model"
python3 train.py
echo "== 3. Judge: is it good enough?"
python3 judge.py
echo "== 4. Pack: put it in a box"
docker build -q -t helper .
echo "GREEN: this model can ship."
