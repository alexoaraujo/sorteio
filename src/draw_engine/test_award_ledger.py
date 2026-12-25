import concurrent.futures,unittest,uuid
from decimal import Decimal
import draw_engine as de
from award_ledger import (create_award_batch,delete_test_awards,AwardIdempotencyConflict,AwardLedgerError)

class AwardLedgerIntegrationTests(unittest.TestCase):
 def setUp(self):
  self.rid=de.create_round()
  self.key=str(uuid.uuid4())
  self.winners=[str(uuid.uuid4()) for _ in range(3)]
 def tearDown(self):
  delete_test_awards(self.rid)
  de.delete_test_round(self.rid)
 def entries(self):
  cn=de.connect()
  try:
   return [Decimal(str(x[0])) for x in cn.cursor().execute(
    "SELECT Amount FROM dbo.RebuildAwardEntry WHERE BatchKey=? ORDER BY WinnerKey",self.key).fetchall()]
  finally: cn.close()
 def test_decimal_19_4_share_and_remainder_are_persisted(self):
  r=create_award_batch(self.rid,self.key,"LINE",Decimal("1.0000"),self.winners)
  self.assertEqual(r.share_amount,Decimal("0.3333"))
  self.assertEqual(r.remainder_amount,Decimal("0.0001"))
  self.assertEqual(self.entries(),[Decimal("0.3333")]*3)
 def test_same_payload_replays_without_duplicate_entries(self):
  first=create_award_batch(self.rid,self.key,"BINGO","2.0000",self.winners)
  replay=create_award_batch(self.rid,self.key,"BINGO","2.0000",self.winners)
  self.assertFalse(first.replayed); self.assertTrue(replay.replayed)
  self.assertEqual(len(self.entries()),3)
 def test_reused_key_with_changed_payload_conflicts(self):
  create_award_batch(self.rid,self.key,"LINE","1.0000",self.winners)
  with self.assertRaises(AwardIdempotencyConflict):
   create_award_batch(self.rid,self.key,"LINE","1.0100",self.winners)
  self.assertEqual(len(self.entries()),3)
 def test_invalid_money_and_winner_inputs_rejected(self):
  for amount in ["-0.01","1.00001","1000000000000000"]:
   with self.assertRaises(AwardLedgerError):
    create_award_batch(self.rid,str(uuid.uuid4()),"LINE",amount,self.winners)
  with self.assertRaises(AwardLedgerError):
   create_award_batch(self.rid,str(uuid.uuid4()),"LINE","1.00",[])
  with self.assertRaises(AwardLedgerError):
   create_award_batch(self.rid,str(uuid.uuid4()),"LINE","1.00",[self.winners[0],self.winners[0]])
 def test_concurrent_same_key_is_one_batch_and_one_replay(self):
  def invoke(_):
   return create_award_batch(self.rid,self.key,"LINE","1.0000",self.winners)
  with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
   results=list(pool.map(invoke,range(2)))
  self.assertEqual(sum(1 for x in results if not x.replayed),1)
  self.assertEqual(sum(1 for x in results if x.replayed),1)
  self.assertEqual(len(self.entries()),3)

if __name__=="__main__": unittest.main(verbosity=2)
