"""SQL adapter for rebuilding 15-position ticket counters in the draw transaction."""
from __future__ import annotations
import uuid
from ticket_projection import project_ticket, validate_card

def register_ticket(round_id, ticket_id, index_by_ball, assigned=True):
    rid=str(uuid.UUID(round_id)); tid=str(uuid.UUID(ticket_id))
    validate_card(index_by_ball)
    import draw_engine
    cn=draw_engine.connect()
    try:
        cur=cn.cursor()
        cur.execute("INSERT dbo.RebuildTicket(RoundId,TicketId,IsAssigned) VALUES(?,?,?)",rid,tid,bool(assigned))
        cur.executemany(
            "INSERT dbo.RebuildTicketPosition(RoundId,TicketId,Ball,Position) VALUES(?,?,?,?)",
            [(rid,tid,int(ball),int(pos)) for ball,pos in index_by_ball.items()])
        rebuild_round_projections(cur,rid)
        cn.commit()
    except Exception:
        cn.rollback(); raise
    finally:
        cn.close()

def rebuild_round_projections(cur, round_id):
    """Recompute every card from active draw events; caller owns SQL transaction."""
    rid=str(uuid.UUID(round_id))
    active=[int(r[0]) for r in cur.execute(
        "SELECT Ball FROM dbo.RebuildDrawEvent WHERE RoundId=? AND EventState='ACTIVE' ORDER BY SeqIndex",rid
    ).fetchall()]
    tickets=cur.execute(
        "SELECT TicketId FROM dbo.RebuildTicket WHERE RoundId=? ORDER BY TicketId",rid
    ).fetchall()
    results=[]
    for (ticket_id,) in tickets:
        tid=str(ticket_id)
        rows=cur.execute(
            "SELECT Ball,Position FROM dbo.RebuildTicketPosition WHERE RoundId=? AND TicketId=? ORDER BY Position",
            rid,tid).fetchall()
        mapping={int(ball):int(pos) for ball,pos in rows}
        projection=project_ticket(mapping,active)
        cur.execute("DELETE dbo.RebuildTicketProjection WHERE RoundId=? AND TicketId=?",rid,tid)
        cur.execute(
            "INSERT dbo.RebuildTicketProjection(RoundId,TicketId,SorteadoMask,QtBolasLinha1,QtBolasLinha2,QtBolasLinha3,QtBolasTotal,QtBolasLinhaProvavel,QtLinhasFechadas) "
            "VALUES(?,?,?,?,?,?,?,?,?)",
            rid,tid,projection.sorteado_mask,*projection.row_counts,projection.total_hits,
            projection.most_complete_row,projection.closed_rows)
        results.append((tid,projection))
    return results

def delete_test_tickets(round_id):
    rid=str(uuid.UUID(round_id))
    import draw_engine
    cn=draw_engine.connect()
    try:
        cur=cn.cursor()
        cur.execute("DELETE dbo.RebuildTicketProjection WHERE RoundId=?",rid)
        cur.execute("DELETE dbo.RebuildTicketPosition WHERE RoundId=?",rid)
        cur.execute("DELETE dbo.RebuildTicket WHERE RoundId=?",rid)
        cn.commit()
    except Exception:
        cn.rollback(); raise
    finally:
        cn.close()
