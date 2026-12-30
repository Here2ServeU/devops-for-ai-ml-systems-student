"""Small promises about the homework and the settings."""
import csv
import json
import unittest
from pathlib import Path

HERE = Path(__file__).parent


class TestHelper(unittest.TestCase):
    def test_every_message_has_an_answer(self):
        for row in csv.DictReader((HERE / "data" / "learn.csv").read_text().splitlines()):
            self.assertTrue(row["text"])
            self.assertIn(row["label"], ["urgent", "normal"])

    def test_the_seed_is_pinned(self):
        settings = json.loads((HERE / "settings.json").read_text())
        self.assertIsNotNone(settings["seed"], "choose a seed in settings.json")
