"""The helper's counter. Ask it: /ask?text=my+cake+is+late"""
import json
import signal
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

from train import chance

HERE = Path(__file__).parent
MODEL = json.loads((HERE / "model.json").read_text())
RECEIPT = json.loads((HERE / "receipt.json").read_text())


class Helper(BaseHTTPRequestHandler):
    def do_GET(self):
        page = urlsplit(self.path)
        text = parse_qs(page.query).get("text", [""])[0].lower()
        if page.path == "/ask":
            sure = chance(MODEL, text)
            answer = {"text": text, "label": "urgent" if sure >= 0.5 else "normal", "sure": round(max(sure, 1 - sure), 2)}
        else:
            answer = {"status": "ok", "receipt": RECEIPT}
        self.send_response(200)
        self.end_headers()
        self.wfile.write((json.dumps(answer) + "\n").encode())


signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
HTTPServer(("", 8080), Helper).serve_forever()
