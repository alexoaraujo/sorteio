# Revisão P0 de receptores e transferências residuais


## 2026-12-14 — validação residual e revisão de receptores
Base b293900. Run 49325059793: cinco jobs aprovados; SQLite integrado artifact 16774104126, 1416 registros tipados (502 COM, 660 histórico, 122 MethodLinks, 95 imports, 34 DSX, 3 slots). ProcCallEngine RVA fd05d: 166 instruções verificadas; MethCallEngine RVA 103c99: 3. Ambos decompile/normalize timeout 120s, sem pseudocódigo; manter checkpoint 41/42 HOLD. Novo workflow 10 fixa os cinco ZIPs por SHA-256, reconcilia estilos do mesmo snapshot, decodifica instruções/transferências com Capstone e cruza SQLite com 2 MethodLinks env, 3 candidatos de outros receptores, 11 descritores Recordset e 12 command-only. Não confundir metadata com def-use; 23 DSX permanecem inconclusivos. Próximo: validar relatório CFG, seguir destinos fora do corpo, rastrear 6606D4F3 e produtor 0040D8FC, confirmar bases +6F8/+6FC. Nenhuma equivalência promovida.

A comparação Capstone verifica limites individuais, não completude do CFG. As chamadas indiretas permanecem sem destino confirmado. O relatório de exclusão conserva a associação histórica como candidata, não prova definitiva de receptor. O índice não modifica os CSVs canônicos nem promove maturidade. A análise de transferências diretas fora do corpo identifica candidatos para revisão posterior, não descompila automaticamente o destino.
