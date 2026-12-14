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

## Segundo readback — 8/42 checkpoints
Cinco ZIPs adicionais baixados e verificados: CRC, SHA-256 externo conforme GitHub, conjunto interno de arquivos/tamanhos/SHA-256, commit e hash de origem. Para MSADO15.DLL, fora do inventário Sorteio, a origem foi reconciliada com decompiler/MDAC_TYP_extraido/manifest.json (754d488ff976343d4dd102b785a4274666c58c837e0bec84ca8f507d47527726).
| Artefato | ID | SHA-256 |
|---|---:|---|
| MSDERUN-disassembly | 16753720661 | 7b42e7d35b970b573387b4cb58b393dcf3c51fbfd41165475eec8b25ea2d519f |
| MSDERUN-decompilation | 16753680853 | 44c75c18efb9e4cba9245625229b67e153e6763efb4a6b19633cddfb3a7933be |
| MSADO15-contracts | 16753275849 | b19d22e1e08d58d73554e142f377f08988e9e10f7083ef25efdb8553cb8a18d3 |
| MSVBVM60-disassembly | 16752856066 | 20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2 |
| Sorteio-disassembly | 16752346073 | 64943c1091710b45489a8f38557e5e4667c04baca9d96c7b9187e728085abc3b |
MSDERUN completou as 3 fases: 25.733 instruções, 25.731 limites coincidentes e 455 funções candidatas Ghidra. Sorteio: 305.884 instruções, 282.648 coincidências, 23.236 divergências/ausências; 142 entradas inventariadas. MSVBVM60: 381.428 instruções, 376.370 coincidências, 5.058 divergências/ausências. MSADO15: 154 imports, 18 exports, 3 recursos. O inventário e oito checkpoints foram validados, não a equivalência semântica. Restantes 34 checkpoints ainda não validados neste snapshot. A execução matriz continua; não há aprovação global de custódia.
