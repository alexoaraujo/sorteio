"""Idempotent, exact-decimal award ledger for synthetic/validated winners only."""
from __future__ import annotations
from dataclasses import dataclass
from decimal import Decimal, InvalidOperation
import uuid
from prize_allocation import legacy_money_split, PrizeAllocationError
import draw_engine

class AwardLedgerError(ValueError): pass
class AwardIdempotencyConflict(AwardLedgerError): pass

@dataclass(frozen=True)
class AwardBatchResult:
    batch_key: str
    round_id: str
    phase_key: str
    total_amount: Decimal
    winner_count: int
    share_amount: Decimal
    remainder_amount: Decimal
    replayed: bool

def _amount(value):
    try:
        amount=value if isinstance(value,Decimal) else Decimal(str(value))
    except (InvalidOperation,ValueError):
        raise AwardLedgerError("total amount must be a finite decimal")
    if not amount.is_finite() or amount < 0:
        raise AwardLedgerError("total amount must be finite and non-negative")
    if amount != amount.quantize(Decimal("0.0001")) or amount >= Decimal("1000000000000000"):
        raise AwardLedgerError("total amount must fit DECIMAL(19,4) without rounding")
    return amount

def create_award_batch(round_id, batch_key, phase_key, total_amount, winner_keys):
    rid=str(uuid.UUID(round_id)); key=str(uuid.UUID(batch_key))
    if not isinstance(phase_key,str) or not phase_key or len(phase_key)>16:
        raise AwardLedgerError("phase_key must contain 1..16 characters")
    try:
        winners=[str(uuid.UUID(x)) for x in winner_keys]
    except (ValueError,TypeError,AttributeError):
        raise AwardLedgerError("winner keys must be UUIDs")
    if not winners or len(winners)!=len(set(winners)):
        raise AwardLedgerError("at least one distinct winner is required")
    amount=_amount(total_amount)
    try:
        share,remainder=legacy_money_split(amount,len(winners))
    except PrizeAllocationError as exc:
        raise AwardLedgerError(str(exc)) from exc
    cn=draw_engine.connect()
    try:
        cur=cn.cursor()
        old=cur.execute(
            "SELECT RoundId,PhaseKey,TotalAmount,WinnerCount,ShareAmount,RemainderAmount "
            "FROM dbo.RebuildAwardBatch WITH (UPDLOCK,HOLDLOCK) WHERE BatchKey=?",key
        ).fetchone()
        if old is not None:
            old_winners=sorted(str(x[0]).lower() for x in cur.execute(
                "SELECT WinnerKey FROM dbo.RebuildAwardEntry WHERE BatchKey=?",key
            ).fetchall())
            same=(str(old[0]).lower()==rid.lower() and old[1]==phase_key and
                  Decimal(str(old[2]))==amount and int(old[3])==len(winners) and
                  Decimal(str(old[4]))==share and Decimal(str(old[5]))==remainder and
                  old_winners==sorted(w.lower() for w in winners))
            if not same:
                raise AwardIdempotencyConflict("batch key already exists with different payload")
            cn.commit()
            return AwardBatchResult(key,rid,phase_key,amount,len(winners),share,remainder,True)
        cur.execute(
            "INSERT dbo.RebuildAwardBatch(BatchKey,RoundId,PhaseKey,TotalAmount,WinnerCount,ShareAmount,RemainderAmount) "
            "VALUES(?,?,?,?,?,?,?)",key,rid,phase_key,amount,len(winners),share,remainder)
        cur.executemany(
            "INSERT dbo.RebuildAwardEntry(BatchKey,WinnerKey,Amount) VALUES(?,?,?)",
            [(key,w,share) for w in winners])
        cn.commit()
        return AwardBatchResult(key,rid,phase_key,amount,len(winners),share,remainder,False)
    except Exception:
        cn.rollback(); raise
    finally:
        cn.close()

def delete_test_awards(round_id):
    rid=str(uuid.UUID(round_id))
    cn=draw_engine.connect()
    try:
        cur=cn.cursor()
        cur.execute("DELETE E FROM dbo.RebuildAwardEntry E JOIN dbo.RebuildAwardBatch B ON B.BatchKey=E.BatchKey WHERE B.RoundId=?",rid)
        cur.execute("DELETE dbo.RebuildAwardBatch WHERE RoundId=?",rid)
        cn.commit()
    except Exception:
        cn.rollback(); raise
    finally:
        cn.close()
