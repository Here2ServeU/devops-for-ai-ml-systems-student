"""Small promises about the menu. A robot checks them."""
import unittest

from menu import total


class TestMenu(unittest.TestCase):
    def test_one_cake(self):
        self.assertEqual(total({"cake": 1}), 20)

    def test_cake_and_bread(self):
        self.assertEqual(total({"cake": 1, "bread": 2}), 28)

    def test_no_negative_cakes(self):
        with self.assertRaises(ValueError):
            total({"cake": -1})
