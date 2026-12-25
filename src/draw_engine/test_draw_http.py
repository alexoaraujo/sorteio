import json
import os
import threading
import unittest
import urllib.error
import urllib.request
from unittest import mock
from http.server import ThreadingHTTPServer
import draw_service

class DrawHttpWireTests(unittest.TestCase):
    def setUp(self):
        self.token = "wire-test-token-" + ("x" * 40)
        self.env = mock.patch.dict(os.environ, {"SORTEIO_DRAW_API_TOKEN": self.token})
        self.env.start()
        self.server = ThreadingHTTPServer(("127.0.0.1", 0), draw_service.Handler)
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)
        self.thread.start()
        self.url = "http://127.0.0.1:%d" % self.server.server_address[1]

    def tearDown(self):
        self.server.shutdown()
        self.server.server_close()
        self.thread.join(timeout=2)
        self.env.stop()

    def request(self, token=None):
        headers = {"Content-Type":"application/json"}
        if token:
            headers["Authorization"] = "Bearer " + token
        req = urllib.request.Request(self.url + "/not-a-route", data=b"{}", headers=headers, method="POST")
        try:
            with urllib.request.urlopen(req, timeout=3) as response:
                return response.status, json.loads(response.read().decode("utf-8"))
        except urllib.error.HTTPError as exc:
            try:
                return exc.code, json.loads(exc.read().decode("utf-8"))
            finally:
                exc.close()

    def test_wire_request_without_token_is_401(self):
        status, payload = self.request()
        self.assertEqual(status, 401)
        self.assertEqual(payload["error"], "unauthorized")

    def test_wire_request_with_token_reaches_router(self):
        status, payload = self.request(self.token)
        self.assertEqual(status, 404)
        self.assertEqual(payload["error"], "route not found")

if __name__ == "__main__":
    unittest.main(verbosity=2)
