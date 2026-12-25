"""Loopback-only authenticated HTTP adapter for the isolated draw engine."""
from __future__ import annotations
import hmac
import json
import os
import re
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlsplit
import draw_engine as engine

MAX_BODY = 4096
ROUND_PATH = re.compile(r"^/v1/rounds/([0-9a-fA-F-]{36})$")
DRAW_PATH = re.compile(r"^/v1/rounds/([0-9a-fA-F-]{36})/draw$")
CANCEL_PATH = re.compile(r"^/v1/events/([0-9a-fA-F-]{36})/cancel$")

class ApiError(Exception):
    def __init__(self, status: int, message: str):
        super().__init__(message)
        self.status = status

def _json_bytes(value) -> bytes:
    return json.dumps(value, separators=(",", ":"), sort_keys=True).encode("utf-8")

def dispatch(method: str, path: str, body: dict, bearer: str | None, expected_token: str):
    """Pure routing/auth layer; engine calls are replaceable in unit tests."""
    if not expected_token or len(expected_token) < 32:
        raise ApiError(503, "service authentication is not configured")
    if not bearer or not hmac.compare_digest(bearer, expected_token):
        raise ApiError(401, "unauthorized")
    path = urlsplit(path).path
    if not isinstance(body, dict):
        raise ApiError(400, "JSON object required")

    if method == "POST" and path == "/v1/rounds":
        try:
            rid = engine.create_round(body.get("round_id"))
        except (ValueError, TypeError):
            raise ApiError(400, "round_id must be a UUID")
        return 201, {"round_id": rid, "state": "ACTIVE"}

    match = DRAW_PATH.fullmatch(path)
    if method == "POST" and match:
        key = body.get("idempotency_key")
        if not isinstance(key, str):
            raise ApiError(400, "idempotency_key UUID is required")
        try:
            result = engine.draw(match.group(1), key)
        except ValueError:
            raise ApiError(400, "round_id and idempotency_key must be UUIDs")
        except engine.RoundNotFound:
            raise ApiError(404, "round not found")
        except (engine.RoundNotActive, engine.RoundExhausted):
            raise ApiError(409, "round is not available for drawing")
        except engine.IdempotencyConflict:
            raise ApiError(409, "idempotency key conflict")
        except engine.DrawError:
            raise ApiError(400, "draw request rejected")
        return 200, {
            "round_id": result.round_id, "idempotency_key": result.idempotency_key,
            "sequence_index": result.sequence_index, "ball": result.ball,
            "state": result.event_state, "replayed": result.replayed,
        }

    match = CANCEL_PATH.fullmatch(path)
    if method == "POST" and match:
        try:
            result = engine.cancel(match.group(1))
        except ValueError:
            raise ApiError(400, "idempotency_key must be a UUID")
        except engine.DrawError:
            raise ApiError(404, "draw event not found")
        return 200, {
            "idempotency_key": result.idempotency_key,
            "changed": result.changed, "state": result.event_state,
        }

    match = ROUND_PATH.fullmatch(path)
    if method == "GET" and match:
        try:
            return 200, engine.round_snapshot(match.group(1))
        except ValueError:
            raise ApiError(400, "round_id must be a UUID")
        except engine.RoundNotFound:
            raise ApiError(404, "round not found")

    raise ApiError(404, "route not found")

class Handler(BaseHTTPRequestHandler):
    server_version = "SorteioDrawService/0.1"
    sys_version = ""

    def _send(self, status: int, value):
        payload = _json_bytes(value)
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(payload)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        self.wfile.write(payload)

    def _handle(self):
        try:
            length = int(self.headers.get("Content-Length", "0"))
            if length < 0 or length > MAX_BODY:
                raise ApiError(413, "request body too large")
            raw = self.rfile.read(length) if length else b"{}"
            try:
                body = json.loads(raw.decode("utf-8"))
            except (UnicodeDecodeError, json.JSONDecodeError):
                raise ApiError(400, "invalid JSON")
            auth = self.headers.get("Authorization", "")
            bearer = auth[7:] if auth.startswith("Bearer ") else None
            token = os.environ.get("SORTEIO_DRAW_API_TOKEN", "")
            status, value = dispatch(self.command, self.path, body, bearer, token)
            self._send(status, value)
        except ApiError as exc:
            self._send(exc.status, {"error": str(exc)})
        except (ValueError, TypeError):
            self._send(400, {"error": "invalid request"})
        except Exception:
            # Do not expose SQL details, connection strings, or stack traces.
            self._send(500, {"error": "internal service error"})

    do_GET = _handle
    do_POST = _handle

    def log_message(self, fmt, *args):
        return

def main():
    token = os.environ.get("SORTEIO_DRAW_API_TOKEN", "")
    if len(token) < 32:
        raise SystemExit("Set SORTEIO_DRAW_API_TOKEN to a random secret of at least 32 characters.")
    host = os.environ.get("SORTEIO_DRAW_API_HOST", "127.0.0.1")
    if host not in ("127.0.0.1", "::1", "localhost"):
        raise SystemExit("Development service binds to loopback only.")
    port = int(os.environ.get("SORTEIO_DRAW_API_PORT", "8765"))
    server = ThreadingHTTPServer((host, port), Handler)
    print("Sorteio draw adapter listening on %s:%d (loopback only)" % (host, port))
    try:
        server.serve_forever()
    finally:
        server.server_close()

if __name__ == "__main__":
    main()
