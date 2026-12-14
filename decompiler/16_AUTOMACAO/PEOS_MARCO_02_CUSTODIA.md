# PEOS — Marco 02: isolamento e custódia

Base: 8b543b3cbf117564be54473d507d0438a2436536. Run anterior 49285456152 / job 151638816859: SIGTERM 143, zero artefatos; 6 testes aprovados, primeiro PE com conclusão no log. Não se demonstrou causa externa específica.

Novo desenho: 14 PEs, 3 fases por componente (contratos PE, desmontagem, descompilação), matriz sem fail-fast, máximo 3 jobs simultâneos. Cada fase concluída publica seu próprio checkpoint com commit, hash da origem antes/depois e SHA-256/tamanho dos arquivos. Custódia baixa todos e exige 42 checkpoints válidos. Reexecução de jobs falhos é possível; fases já concluídas são republicadas, não há restauração automática de checkpoint entre runners. SIGTERM pode interromper publicação da fase corrente. Originais não são executados. Contratos PE não comprovam interfaces COM completas; Ghidra gera candidatos, não código-fonte certificado.

P0 retomada: manter a correlação histórica em decompiler/09_SORTEIO e decompiler/11_SQL. Associar funções candidatas às entradas do inventário e validar chamadas COM/ADO sem inferir efeitos do servidor. Corpo SQL de sp_SORTEIO, DML de BolasRodada, atomicidade, retomada e duplicidade permanecem HOLD até prova original. Não elevar maturidade, não executar binários legados, não alterar banco nem simular resultados como evidência. CI e custódia: pendentes até readback real.
