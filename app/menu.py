"""The menu, and the sums."""
PRICES = {
    "bread": 4,
    "cookie": 2,
    "cake": 20,
}


def total(order):
    """Add up an order, like {"cake": 1, "cookie": 3}."""
    money = 0
    for item, how_many in order.items():
        money = money + PRICES[item] * how_many
    return money
