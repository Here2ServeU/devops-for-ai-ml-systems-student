"""The bakery's counter. It answers when someone visits."""
import json
import os
import signal
import socket
import sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qsl, urlsplit
from urllib.request import urlopen

from menu import PRICES, total

VERSION = Path(__file__).with_name("VERSION").read_text().strip()
GREETING = os.environ.get("GREETING", "Welcome to the bakery!")
BOOK_URL = os.environ.get("BOOK_URL", "")
PORT = int(os.environ.get("PORT", "8080"))
count = {"orders": 0, "refused": 0}


def next_number(money):
    """Ask the order book for a number. No book? Count by ourselves."""
    if not BOOK_URL:
        return count["orders"] + 1
    with urlopen(f"{BOOK_URL}/add?money={money}", timeout=2) as reply:
        return json.loads(reply.read())["number"]


class Shop(BaseHTTPRequestHandler):
    def do_GET(self):
        page = urlsplit(self.path)
        if page.path == "/":
            self.say(200, f"{GREETING} Version {VERSION}, from {socket.gethostname()}\n")
        elif page.path == "/health":
            self.say(200, "ok\n")
        elif page.path == "/order":
            self.take_order(dict(parse_qsl(page.query)))
        elif page.path == "/metrics":
            self.say(200, f"bakery_orders_total {count['orders']}\nbakery_refused_total {count['refused']}\n")
        else:
            self.say(404, "We do not have that page.\n")

    def take_order(self, order):
        try:
            money = total({item: int(many) for item, many in order.items()})
        except (KeyError, ValueError):
            count["refused"] += 1
            return self.say(400, f"Sorry, I cannot sell that. We have: {', '.join(PRICES)}\n")
        try:
            number = next_number(money)
        except OSError:
            return self.say(503, f"I cannot reach the order book at {BOOK_URL}\n")
        count["orders"] += 1
        self.say(200, f"Order {number}: ${money}. Thank you!\n")

    def say(self, code, words):
        self.send_response(code)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(words.encode())


if __name__ == "__main__":
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    print(f"The bakery is open at http://localhost:{PORT}", flush=True)
    ThreadingHTTPServer(("", PORT), Shop).serve_forever()
