import unittest
from unittest import mock
import draw_service as api
import draw_engine as engine

TOKEN = "T" * 48
ROUND = "d9dff5b5-7bcb-44a6-86c4-2acb59e5f68a"
KEY = "f22bbda1-7418-4b0c-a90c-a46e9f8ecf2b"

class DrawServiceContractTests(unittest.TestCase):
    def test_missing_server_secret_fails_closed(self):
        with self.assertRaises(api.ApiError) as ctx:
            api.dispatch("POST", "/v1/rounds", {}, "anything", "")
        self.assertEqual(ctx.exception.status, 503)

    def test_unauthenticated_request_rejected(self):
        with self.assertRaises(api.ApiError) as ctx:
            api.dispatch("POST", "/v1/rounds", {}, None, TOKEN)
        self.assertEqual(ctx.exception.status, 401)

    def test_wrong_token_rejected(self):
        with self.assertRaises(api.ApiError) as ctx:
            api.dispatch("POST", "/v1/rounds", {}, "wrong", TOKEN)
        self.assertEqual(ctx.exception.status, 401)

    def test_non_object_json_rejected(self):
        with self.assertRaises(api.ApiError) as ctx:
            api.dispatch("POST", "/v1/rounds", [], TOKEN, TOKEN)
        self.assertEqual(ctx.exception.status, 400)

    def test_create_round_route(self):
        with mock.patch.object(api.engine, "create_round", return_value=ROUND) as create:
            status, payload = api.dispatch("POST", "/v1/rounds", {}, TOKEN, TOKEN)
        self.assertEqual(status, 201)
        self.assertEqual(payload["round_id"], ROUND)
        create.assert_called_once_with(None)

    def test_draw_requires_idempotency_uuid_field(self):
        with self.assertRaises(api.ApiError) as ctx:
            api.dispatch("POST", "/v1/rounds/"+ROUND+"/draw", {}, TOKEN, TOKEN)
        self.assertEqual(ctx.exception.status, 400)

    def test_draw_route_returns_stable_contract(self):
        result = engine.DrawResult(KEY, ROUND, 0, 42, "ACTIVE", False)
        with mock.patch.object(api.engine, "draw", return_value=result):
            status, payload = api.dispatch(
                "POST", "/v1/rounds/"+ROUND+"/draw", {"idempotency_key":KEY}, TOKEN, TOKEN)
        self.assertEqual(status, 200)
        self.assertEqual(payload["ball"], 42)
        self.assertEqual(payload["sequence_index"], 0)
        self.assertFalse(payload["replayed"])

    def test_round_snapshot_route(self):
        snapshot = {"state":"ACTIVE","next_index":3}
        with mock.patch.object(api.engine, "round_snapshot", return_value=snapshot):
            status, payload = api.dispatch("GET", "/v1/rounds/"+ROUND, {}, TOKEN, TOKEN)
        self.assertEqual(status, 200)
        self.assertEqual(payload["next_index"], 3)

    def test_unknown_route_rejected(self):
        with self.assertRaises(api.ApiError) as ctx:
            api.dispatch("POST", "/admin", {}, TOKEN, TOKEN)
        self.assertEqual(ctx.exception.status, 404)

if __name__ == "__main__":
    unittest.main(verbosity=2)
