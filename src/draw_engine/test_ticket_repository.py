import unittest,uuid
import draw_engine as de
from ticket_repository import register_ticket

class TicketRepositoryIntegrationTests(unittest.TestCase):
    def setUp(self):
        self.rid=de.create_round()
        self.tid=str(uuid.uuid4())
        cn=de.connect()
        try:
            self.sequence=[int(r[0]) for r in cn.cursor().execute(
                "SELECT Ball FROM dbo.RebuildDrawSequence WHERE RoundId=? ORDER BY SeqIndex",self.rid).fetchall()]
        finally: cn.close()
        self.mapping={self.sequence[i]:i+1 for i in range(15)}
        register_ticket(self.rid,self.tid,self.mapping,assigned=True)
    def tearDown(self):
        de.delete_test_round(self.rid)
    def projection(self):
        cn=de.connect()
        try:
            return cn.cursor().execute(
                "SELECT SorteadoMask,QtBolasLinha1,QtBolasLinha2,QtBolasLinha3,QtBolasTotal,QtBolasLinhaProvavel,QtLinhasFechadas "
                "FROM dbo.RebuildTicketProjection WHERE RoundId=? AND TicketId=?",self.rid,self.tid).fetchone()
        finally: cn.close()
    def test_projection_rebuilt_atomically_on_draw_and_cancel(self):
        self.assertEqual(tuple(self.projection()),(0,0,0,0,0,0,0))
        events=[de.draw(self.rid,str(uuid.uuid4())) for _ in range(5)]
        p=self.projection()
        self.assertEqual(tuple(p),(31,5,0,0,5,5,1))
        de.cancel(events[2].idempotency_key)
        p=self.projection()
        self.assertEqual(tuple(p),(27,4,0,0,4,4,0))
    def test_projection_rollback_when_draw_transaction_fails(self):
        key=str(uuid.uuid4())
        with self.assertRaisesRegex(RuntimeError,"injected failure"):
            de.draw(self.rid,key,fail_after_event=True)
        self.assertEqual(tuple(self.projection()),(0,0,0,0,0,0,0))
        self.assertEqual(de.round_snapshot(self.rid)["next_index"],0)
    def test_projection_does_not_apply_duplicate_or_cancelled_balls(self):
        event=de.draw(self.rid,str(uuid.uuid4()))
        expected=self.projection()
        de.cancel(event.idempotency_key)
        self.assertEqual(tuple(self.projection()),(0,0,0,0,0,0,0))

if __name__=="__main__": unittest.main(verbosity=2)
