"""Give the model an exam. Below the bar? Then it does not ship."""
import csv
import json
import sys
from pathlib import Path

from train import chance

HERE = Path(__file__).parent
exam = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "data" / "exam.csv"
model = json.loads((HERE / "model.json").read_text())
bar = json.loads((HERE / "settings.json").read_text())["must_score"]
rows = list(csv.DictReader(exam.open()))
right = sum((chance(model, row["text"]) >= 0.5) == (row["label"] == "urgent") for row in rows)
score = 100 * right / len(rows)
passed = score >= bar
print(f"{'PASS' if passed else 'FAIL'}  {exam.name}: score {score:.1f}, the bar is {bar}")
sys.exit(0 if passed else 1)
