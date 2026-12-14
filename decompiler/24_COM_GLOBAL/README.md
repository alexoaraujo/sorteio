# Marco 04 — Grafo global COM
Base validada: Marco 03 run 49335812003, artifact 16779543513 (559952 novos registros + 1416 históricos; 42/42 checkpoints). Revisão de receptores histórica run 49326270981 artifact 16775355386, mantida separada. Os dois ZIPs são fixados por ID, tamanho e SHA-256.

O motor revalida identidade dos binários, bytes de CALL, integridade SQLite e evidências históricas. Classifica chamadas diretas, registrador, memória absoluta, IAT e deslocamento de vtable candidato (não prova COM). Cruza CALL por SHA-256/RVA com fluxos Ghidra e 502 registros COM, 122 MethodLinks, 34 DSX e 3 slots históricos. Resolução estática de símbolos de imports/export por módulo e nome/ordinal preserva forwarders e ambiguidades. Saídas: SQLite, summary.json, methodlink_candidates.json, receiver_pending.json, runtime_control_edges.json.

## Ponto de retomada P0
1. Confirmar CI e contagens reais; não promover receptor por slot ou coincidência de endereço.
2. Investigar +6F8/+6FC e 6606D4F3 (+30h) com def-use, rastrear produtor 0040D8FC e IStream.
3. Resolver IIDs, QueryInterface, IDispatch e MethodLinks; avançar os 23 DSX sem inventar chamadas.
4. Manter recuperação semântica MSVBVM60 parcial, 1470 avaliações VB6 previstas/0 executadas, equivalência não certificada.

Este marcador é local ao Marco 04 para evitar disparar nova desmontagem integral por mudanças no ULTIMO_PONTO.md histórico. Nenhum binário ou código funcional é alterado.
