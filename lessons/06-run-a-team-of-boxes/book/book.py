"""The order book. It writes every order down."""
import json
import signal
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

PAGES = Path("/data/orders.txt")


class Book(BaseHTTPRequestHandler):
    def do_GET(self):
        page = urlsplit(self.path)
        if page.path == "/add":
            money = parse_qs(page.query)["money"][0]
            with PAGES.open("a") as book:
                book.write(f"{money}\n")
        lines = PAGES.read_text().splitlines() if PAGES.exists() else []
        self.send_response(200)
        self.end_headers()
        self.wfile.write(json.dumps({"number": len(lines)}).encode())


signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
HTTPServer(("", 8080), Book).serve_forever()
