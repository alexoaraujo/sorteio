# PEOS — delta do projeto MSVBVM60

Base: run 49297463438, SHA 31aa14b900578a8f14a5727ce35465a3de074f35. Cinco ZIPs baixados e verificados, CRC e manifesto interno. ProcCallEngine fd05d: timeout 60130 ms; MethCallEngine 103c99: timeout 60563 ms. Reanálise: 4875 funções, 82 acrescentadas, nenhuma removida/renomeada. Switch Analysis 182,737s de 195s. Projeto novo: 4d83ddaf081ff7b4b951fc795bc740cb11ea2ad4328023c7a61a1b26c3a038e9, autoanálise timeout. Não confundir os 4791 candidatos antigos com o snapshot novo.

Workflow 07: valida três ZIPs pinados e originais em Sorteio/; quatro lotes das 82 funções novas; dois lotes low-level para funções complexas, usando firstpass e instruções/p-code. Evidências de baixo nível não são pseudocódigo de alto nível equivalente. Gate global permanece HOLD mesmo se o delta for aprovado. Não desativa analisadores para simular PASS; não repete autoanálise. Quatro testes unitários novos. Original intocado, nenhum binário executado.

A próxima etapa independente é comparar corpos, fluxos e contexto de tipos entre snapshots; não declarar equivalência com base em nome/RVA.
