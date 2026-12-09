#!/usr/bin/python3
from http.server import HTTPServer, BaseHTTPRequestHandler
import json, datetime

class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        length = int(self.headers.get('Content-Length', 0))
        body = self.rfile.read(length).decode('utf-8')
        data = json.loads(body)
        ts = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        with open('/var/log/alertmanager-notifications.log', 'a') as f:
            for a in data.get('alerts', []):
                line = f"[{ts}] [{a.get('status').upper()}] {a.get('labels', {}).get('alertname')} | instance={a.get('labels', {}).get('instance')} | {a.get('annotations', {}).get('summary')}\n"
                f.write(line)
        self.send_response(200)
        self.end_headers()
    def log_message(self, *args):
        pass

HTTPServer(('127.0.0.1', 5001), Handler).serve_forever()
