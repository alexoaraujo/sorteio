"""Transactional, isolated 1..90 draw engine for SQL Server 2008+."""
from __future__ import annotations
import hashlib
import secrets
import uuid
from dataclasses import dataclass
from typing import Optional
import pyodbc
from ticket_repository import rebuild_round_projections

DATABASE = "Sorteio_Validation_20261224"
CONNECTION = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost;"
    f"DATABASE={DATABASE};"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

class DrawError(Exception):
    pass

class RoundNotFound(DrawError):
    pass

class RoundNotActive(DrawError):
    pass

class RoundExhausted(DrawError):
    pass

class IdempotencyConflict(DrawError):
    pass

@dataclass(frozen=True)
class DrawResult:
    idempotency_key: str
    round_id: str
    sequence_index: int
    ball: int
    event_state: str
    replayed: bool

@dataclass(frozen=True)
class CancelResult:
    idempotency_key: str
    changed: bool
    event_state: str

def connect():
    cn = pyodbc.connect(CONNECTION, autocommit=False, timeout=5)
    cur = cn.cursor()
    cur.execute("SELECT DB_NAME()")
    actual = cur.fetchone()[0]
    if actual != DATABASE:
        cn.close()
        raise RuntimeError("Safety guard: unexpected SQL database " + str(actual))
    return cn

def make_sequence() -> list[int]:
    """Descending Fisher-Yates with unbiased cryptographic randbelow."""
    values = list(range(1, 91))
    for i in range(89, 0, -1):
        j = secrets.randbelow(i + 1)
        values[i], values[j] = values[j], values[i]
    assert len(values) == 90 and set(values) == set(range(1, 91))
    return values

def create_round(round_id: Optional[str] = None) -> str:
    rid = str(uuid.UUID(round_id)) if round_id else str(uuid.uuid4())
    seq = make_sequence()
    digest = hashlib.sha256(bytes(seq)).digest()
    cn = connect()
    try:
        cur = cn.cursor()
        cur.execute(
            "INSERT dbo.RebuildDrawRound(RoundId,RoundState,NextIndex,SequenceHash) "
            "VALUES(?, 'ACTIVE', 0, ?)", rid, digest)
        cur.executemany(
            "INSERT dbo.RebuildDrawSequence(RoundId,SeqIndex,Ball) VALUES(?,?,?)",
            [(rid, i, ball) for i, ball in enumerate(seq)])
        cn.commit()
    except Exception:
        cn.rollback()
        raise
    finally:
        cn.close()
    return rid

def draw(round_id: str, idempotency_key: str, fail_after_event: bool = False) -> DrawResult:
    rid = str(uuid.UUID(round_id))
    key = str(uuid.UUID(idempotency_key))
    cn = connect()
    try:
        cur = cn.cursor()
        # Round lock serializes the cursor; key-range lock serializes a UUID globally.
        row = cur.execute(
            "SELECT RoundState,NextIndex FROM dbo.RebuildDrawRound WITH (UPDLOCK,HOLDLOCK) "
            "WHERE RoundId=?", rid).fetchone()
        if row is None:
            raise RoundNotFound(rid)
        prior = cur.execute(
            "SELECT RoundId,SeqIndex,Ball,EventState FROM dbo.RebuildDrawEvent WITH (UPDLOCK,HOLDLOCK) "
            "WHERE IdempotencyKey=?", key).fetchone()
        if prior is not None:
            if str(prior[0]).lower() != rid.lower():
                raise IdempotencyConflict("key already belongs to another round")
            cn.commit()
            return DrawResult(key,rid,int(prior[1]),int(prior[2]),prior[3],True)
        if row[0] != "ACTIVE":
            raise RoundNotActive(str(row[0]))
        idx = int(row[1])
        if idx >= 90:
            cur.execute("UPDATE dbo.RebuildDrawRound SET RoundState='COMPLETE' WHERE RoundId=?",rid)
            cn.commit()
            raise RoundExhausted(rid)
        ballrow = cur.execute(
            "SELECT Ball FROM dbo.RebuildDrawSequence WHERE RoundId=? AND SeqIndex=?",rid,idx).fetchone()
        if ballrow is None:
            raise DrawError("sequence row missing")
        ball = int(ballrow[0])
        if not 1 <= ball <= 90:
            raise DrawError("invalid persisted ball")
        cur.execute(
            "INSERT dbo.RebuildDrawEvent(IdempotencyKey,RoundId,SeqIndex,Ball,EventState) "
            "VALUES(?,?,?,?,'ACTIVE')",key,rid,idx,ball)
        if fail_after_event:
            raise RuntimeError("injected failure after event insert")
        cur.execute(
            "INSERT dbo.RebuildDrawAudit(IdempotencyKey,RoundId,SeqIndex,Ball,ActionType) "
            "VALUES(?,?,?,?,'DRAW')",key,rid,idx,ball)
        cur.execute(
            "INSERT dbo.RebuildDrawProjection(RoundId,SeqIndex,Ball,IsActive) VALUES(?,?,?,1)",
            rid,idx,ball)
        rebuild_round_projections(cur,rid)
        cur.execute(
            "UPDATE dbo.RebuildDrawRound SET NextIndex=? WHERE RoundId=?",idx+1,rid)
        if idx + 1 == 90:
            cur.execute(
                "UPDATE dbo.RebuildDrawRound SET RoundState='COMPLETE' WHERE RoundId=?",rid)
        cn.commit()
        return DrawResult(key,rid,idx,ball,"ACTIVE",False)
    except Exception:
        cn.rollback()
        raise
    finally:
        cn.close()

def cancel(idempotency_key: str) -> CancelResult:
    key = str(uuid.UUID(idempotency_key))
    cn = connect()
    try:
        cur = cn.cursor()
        row = cur.execute(
            "SELECT EventState,RoundId,SeqIndex FROM dbo.RebuildDrawEvent WITH (UPDLOCK,HOLDLOCK) "
            "WHERE IdempotencyKey=?",key).fetchone()
        if row is None:
            raise DrawError("draw event not found")
        if row[0] == "CANCELLED":
            cn.commit()
            return CancelResult(key,False,"CANCELLED")
        cur.execute(
            "UPDATE dbo.RebuildDrawEvent SET EventState='CANCELLED',CancelledAt=GETDATE() "
            "WHERE IdempotencyKey=? AND EventState='ACTIVE'",key)
        cur.execute(
            "UPDATE dbo.RebuildDrawProjection SET IsActive=0 WHERE RoundId=? AND SeqIndex=?",
            str(row[1]),int(row[2]))
        cur.execute(
            "INSERT dbo.RebuildDrawAudit(IdempotencyKey,RoundId,SeqIndex,Ball,ActionType) "
            "SELECT IdempotencyKey,RoundId,SeqIndex,Ball,'CANCEL' "
            "FROM dbo.RebuildDrawEvent WHERE IdempotencyKey=?",key)
        rebuild_round_projections(cur,str(row[1]))
        cn.commit()
        return CancelResult(key,True,"CANCELLED")
    except Exception:
        cn.rollback()
        raise
    finally:
        cn.close()

def round_snapshot(round_id: str) -> dict:
    rid = str(uuid.UUID(round_id))
    cn = connect()
    try:
        cur = cn.cursor()
        row = cur.execute(
            "SELECT RoundState,NextIndex FROM dbo.RebuildDrawRound WHERE RoundId=?",rid).fetchone()
        if row is None:
            raise RoundNotFound(rid)
        counts = cur.execute(
            "SELECT COUNT(*),SUM(CASE WHEN EventState='ACTIVE' THEN 1 ELSE 0 END) "
            "FROM dbo.RebuildDrawEvent WHERE RoundId=?",rid).fetchone()
        seq = cur.execute(
            "SELECT COUNT(*),COUNT(DISTINCT Ball),MIN(Ball),MAX(Ball) "
            "FROM dbo.RebuildDrawSequence WHERE RoundId=?",rid).fetchone()
        return {"state":row[0],"next_index":int(row[1]),"events":int(counts[0]),
                "active_events":int(counts[1] or 0),"sequence_rows":int(seq[0]),
                "distinct_balls":int(seq[1]),"min_ball":int(seq[2]),"max_ball":int(seq[3])}
    finally:
        cn.close()

def delete_test_round(round_id: str):
    """Deletes only rows owned by the supplied test UUID in this validation DB."""
    rid = str(uuid.UUID(round_id))
    cn = connect()
    try:
        cur = cn.cursor()
        cur.execute("DELETE E FROM dbo.RebuildAwardEntry E JOIN dbo.RebuildAwardBatch B ON B.BatchKey=E.BatchKey WHERE B.RoundId=?",rid)
        cur.execute("DELETE dbo.RebuildAwardBatch WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildTicketProjection WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildTicketPosition WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildTicket WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildDrawAudit WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildDrawProjection WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildDrawEvent WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildDrawSequence WHERE RoundId=?",rid)
        cur.execute("DELETE FROM dbo.RebuildDrawRound WHERE RoundId=?",rid)
        cn.commit()
    except Exception:
        cn.rollback()
        raise
    finally:
        cn.close()

def verify_sequence_integrity(round_id: str) -> bool:
    rid = str(uuid.UUID(round_id))
    cn = connect()
    try:
        cur = cn.cursor()
        digest_row = cur.execute(
            "SELECT SequenceHash FROM dbo.RebuildDrawRound WHERE RoundId=?",rid).fetchone()
        if digest_row is None:
            raise RoundNotFound(rid)
        rows = cur.execute(
            "SELECT Ball FROM dbo.RebuildDrawSequence WHERE RoundId=? ORDER BY SeqIndex",rid).fetchall()
        values = [int(x[0]) for x in rows]
        return len(values) == 90 and hashlib.sha256(bytes(values)).digest() == bytes(digest_row[0])
    finally:
        cn.close()
