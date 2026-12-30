"""Teach the model with its homework. Write the model, and a receipt."""
import csv
import hashlib
import json
import math
import platform
import random
import subprocess
from pathlib import Path

HERE = Path(__file__).parent
HOMEWORK = HERE / "data" / "learn.csv"


def fingerprint(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()[:12]


def chance(model, text):
    points = model["start"] + sum(model["words"].get(word, 0) for word in text.split())
    return 1 / (1 + math.exp(-points))


def train(settings):
    luck = random.Random(settings["seed"])
    rows = list(csv.DictReader(HOMEWORK.open()))
    words = sorted({word for row in rows for word in row["text"].split()})
    model = {"start": 0.0, "words": {word: luck.uniform(-0.1, 0.1) for word in words}}
    for _ in range(settings["rounds"]):
        luck.shuffle(rows)
        for row in rows:
            answer = 1 if row["label"] == "urgent" else 0
            mistake = answer - chance(model, row["text"])
            model["start"] += settings["step"] * mistake * 0.1
            for word in row["text"].split():
                model["words"][word] += settings["step"] * mistake * 0.1
    return model, len(rows)


def git_commit():
    ask = lambda *words: subprocess.run(["git", *words], cwd=HERE, capture_output=True, text=True).stdout.strip()
    return ask("rev-parse", "--short", "HEAD") + ("-dirty" if ask("status", "--porcelain", "--", ".") else "")


if __name__ == "__main__":
    settings = json.loads((HERE / "settings.json").read_text())
    code = git_commit()
    model, read = train(settings)
    (HERE / "model.json").write_text(json.dumps(model, indent=1))
    receipt = {
        "code": code,
        "data": fingerprint(HOMEWORK),
        "settings": settings,
        "python": platform.python_version(),
        "model": fingerprint(HERE / "model.json"),
    }
    (HERE / "receipt.json").write_text(json.dumps(receipt, indent=2) + "\n")
    if settings["seed"] is None:
        print("CAREFUL: no seed. The next model will be different.")
    print(f"read {read} messages · model fingerprint {receipt['model']}")
