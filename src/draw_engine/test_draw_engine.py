import concurrent.futures
import unittest
import uuid
import pyodbc
import draw_engine as de

class DrawEngineIntegrationTests(unittest.TestCase):
    def setUp(self):
        self.rounds = []

    def new_round(self):
        rid = de.create_round()
        self.rounds.append(rid)
        return rid

    def tearDown(self):
        for rid in self.rounds:
            de.delete_test_round(rid)

    def test_sequence_is_permutation_1_to_90(self):
        for _ in range(100):
            seq = de.make_sequence()
            self.assertEqual(len(seq), 90)
            self.assertEqual(set(seq), set(range(1, 91)))

    def test_persisted_sequence_is_complete_and_unique(self):
        rid = self.new_round()
        snap = de.round_snapshot(rid)
        self.assertEqual((snap["sequence_rows"],snap["distinct_balls"]), (90,90))
        self.assertEqual((snap["min_ball"],snap["max_ball"]), (1,90))
        self.assertEqual(snap["next_index"],0)

    def test_sequence_digest_integrity(self):
        rid = self.new_round()
        self.assertTrue(de.verify_sequence_integrity(rid))

    def test_draw_advances_exactly_one_index(self):
        rid = self.new_round()
        result = de.draw(rid,str(uuid.uuid4()))
        snap = de.round_snapshot(rid)
        self.assertEqual(result.sequence_index,0)
        self.assertEqual(snap["next_index"],1)
        self.assertEqual(snap["events"],1)

    def test_same_idempotency_key_replays_without_second_draw(self):
        rid = self.new_round()
        key = str(uuid.uuid4())
        first = de.draw(rid,key)
        replay = de.draw(rid,key)
        self.assertFalse(first.replayed)
        self.assertTrue(replay.replayed)
        self.assertEqual(first.ball,replay.ball)
        self.assertEqual(de.round_snapshot(rid)["next_index"],1)
        self.assertEqual(de.round_snapshot(rid)["events"],1)
        cn = de.connect()
        try:
            count = cn.cursor().execute(
                "SELECT COUNT(*) FROM dbo.RebuildDrawAudit WHERE IdempotencyKey=? AND ActionType='DRAW'",key
            ).fetchone()[0]
            self.assertEqual(count,1)
        finally:
            cn.close()

    def test_same_round_cannot_draw_same_sequence_index_twice(self):
        rid = self.new_round()
        first = de.draw(rid,str(uuid.uuid4()))
        second = de.draw(rid,str(uuid.uuid4()))
        self.assertNotEqual(first.sequence_index,second.sequence_index)
        self.assertNotEqual(first.ball,second.ball)

    def test_cancel_is_idempotent_and_does_not_rewind_sequence(self):
        rid = self.new_round()
        result = de.draw(rid,str(uuid.uuid4()))
        one = de.cancel(result.idempotency_key)
        two = de.cancel(result.idempotency_key)
        snap = de.round_snapshot(rid)
        self.assertTrue(one.changed)
        self.assertFalse(two.changed)
        self.assertEqual(two.event_state,"CANCELLED")
        self.assertEqual(snap["next_index"],1)
        self.assertEqual(snap["active_events"],0)
        cn = de.connect()
        try:
            actions = [x[0] for x in cn.cursor().execute(
                "SELECT ActionType FROM dbo.RebuildDrawAudit WHERE IdempotencyKey=? ORDER BY AuditId",
                result.idempotency_key).fetchall()]
            self.assertEqual(actions,["DRAW","CANCEL"])
        finally:
            cn.close()

    def test_failure_after_event_insert_rolls_back_all_writes(self):
        rid = self.new_round()
        key = str(uuid.uuid4())
        with self.assertRaisesRegex(RuntimeError,"injected failure"):
            de.draw(rid,key,fail_after_event=True)
        snap = de.round_snapshot(rid)
        self.assertEqual(snap["next_index"],0)
        self.assertEqual(snap["events"],0)
        self.assertEqual(snap["active_events"],0)
        cn = de.connect()
        try:
            audit_count = cn.cursor().execute(
                "SELECT COUNT(*) FROM dbo.RebuildDrawAudit WHERE IdempotencyKey=?",key
            ).fetchone()[0]
            self.assertEqual(audit_count,0)
        finally:
            cn.close()
        success = de.draw(rid,key)
        self.assertEqual(success.sequence_index,0)

    def test_invalid_ball_255_rejected_by_database_constraint(self):
        rid = self.new_round()
        cn = de.connect()
        try:
            with self.assertRaises(pyodbc.IntegrityError):
                cn.cursor().execute(
                    "INSERT dbo.RebuildDrawProjection(RoundId,SeqIndex,Ball,IsActive) "
                    "VALUES(?,0,255,1)",rid)
            cn.rollback()
        finally:
            cn.close()
        self.assertEqual(de.round_snapshot(rid)["events"],0)

    def test_90_draws_complete_round_and_91st_is_rejected(self):
        rid = self.new_round()
        results = [de.draw(rid,str(uuid.uuid4())) for _ in range(90)]
        self.assertEqual([x.sequence_index for x in results],list(range(90)))
        self.assertEqual(len({x.ball for x in results}),90)
        snap = de.round_snapshot(rid)
        self.assertEqual(snap["state"],"COMPLETE")
        self.assertEqual(snap["next_index"],90)
        with self.assertRaises(de.RoundNotActive):
            de.draw(rid,str(uuid.uuid4()))

    def test_concurrent_same_key_commits_one_event(self):
        rid = self.new_round()
        key = str(uuid.uuid4())
        def invoke(_):
            return de.draw(rid,key)
        with concurrent.futures.ThreadPoolExecutor(max_workers=8) as pool:
            results = list(pool.map(invoke,range(8)))
        self.assertEqual(len({(x.sequence_index,x.ball) for x in results}),1)
        snap = de.round_snapshot(rid)
        self.assertEqual(snap["next_index"],1)
        self.assertEqual(snap["events"],1)

    def test_idempotency_key_cannot_be_reused_for_another_round(self):
        r1 = self.new_round()
        r2 = self.new_round()
        key = str(uuid.uuid4())
        de.draw(r1,key)
        with self.assertRaises(de.IdempotencyConflict):
            de.draw(r2,key)
        self.assertEqual(de.round_snapshot(r2)["next_index"],0)

    def test_concurrent_same_key_across_different_rounds_is_conflict_not_sql_error(self):
        r1 = self.new_round()
        r2 = self.new_round()
        key = str(uuid.uuid4())
        def invoke(rid):
            try:
                return de.draw(rid,key)
            except de.IdempotencyConflict:
                return "CONFLICT"
        with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
            results = list(pool.map(invoke,[r1,r2]))
        successes = [x for x in results if x != "CONFLICT"]
        conflicts = [x for x in results if x == "CONFLICT"]
        self.assertEqual(len(successes),1)
        self.assertEqual(len(conflicts),1)
        self.assertEqual(de.round_snapshot(r1)["next_index"] + de.round_snapshot(r2)["next_index"],1)

if __name__ == "__main__":
    unittest.main(verbosity=2)
