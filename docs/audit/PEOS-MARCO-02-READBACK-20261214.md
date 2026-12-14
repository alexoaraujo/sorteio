# PEOS — Readback inicial da custódia e retomada P0
Data: 2026-12-14. Branch decompiler. Commit executado: 557c9aba00052bf332f10e4eacdc6183f14859e1.
Runs: [inventário 49289183267](https://github.com/alexoaraujo/sorteio/actions/runs/49289183267), [matriz 49289183316](https://github.com/alexoaraujo/sorteio/actions/runs/49289183316).
## Evidências verificadas
Prepare: 7/7 testes PASS, gate estrutural PASS, matriz de 14 componentes gerada. Inventário: PASS; SQLite integrity_check=ok; checkout_dirty=false. 35 binários inventariados, 142 procedimentos, 132 com cobertura estrutural, 34 contratos DSX, 11 corroborados e 23 inconclusivos, 79 parâmetros, 413 arquivos de evidência indexados, 19.534 registros CSV. Nenhuma equivalência certificada.
Foram baixados quatro ZIPs; CRC sem falha; SHA-256 recalculado e idêntico ao digest GitHub:
| Artefato | ID | SHA-256 |
|---|---:|---|
| recovery-inventory | 16752860759 | b60657af79a4e21218048874cd324d1bfd821f3583c4ce8fdd7e9f41da3042c0 |
| recovery-Sorteio.exe-contracts | 16752776522 | dbad37b4086e2b3aaa40496c116604124ce76234ee239ea784251cb3d0d99f86 |
| recovery-MSVBVM60.DLL-contracts | 16753225635 | 53a6c10861e50ed39794080e5dea5c5630a3455cecd1f2c3ecd657fea89cb4b9 |
| recovery-MSDERUN.DLL-contracts | 16753445465 | f6211d5b4faee9298258749ef0af1894fc60f531f7612a24245714239caeaf4f |
Os três manifestos internos conferem com todo o conjunto de arquivos, tamanhos, hashes e commit; os hashes dos respectivos binários coincidem com binaries.json. Contratos PE: Sorteio.exe 237 imports/0 exports/5 recursos, MSVBVM60.DLL 693/635/89, MSDERUN.DLL 115/4/13.
## Retomada P0: resolução de importações por ordinal
O artefato de Sorteio.exe registra duas importações de MSVBVM60.DLL por ordinal. O artefato da DLL resolve #593 a rtcRandomNext e #594 a rtcRandomize. As quatro importações nomeadas __vbaStrI2, __vbaFPFix, __vbaStrCopy e __vbaFpI2 encontram exportações correspondentes na mesma DLL. Isso corrobora a documentação histórica do fluxo nativo, sem executar o binário. Não comprova sozinho a semântica da rotina ou a equivalência do RNG. Referência: decompiler/09_SORTEIO/FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md.
BolasRodada: mantém-se a classificação HOLD server-side da Etapa 5. O contrato cliente ADO não prova INSERT, transação, unicidade ou retomada. Necessários corpo SQL original ou evidência equivalente e testes em banco isolado. Não preencher lacunas com código inventado.
## Gate
Custódia parcial: 3/42 checkpoints validados independentemente, mais inventário. Matriz e custódia final ainda não concluídas no momento deste readback. Não publicar resultados derivados como fontes originais. Sem alterações nos binários originais.
