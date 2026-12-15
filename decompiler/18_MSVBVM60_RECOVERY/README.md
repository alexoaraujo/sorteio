# PEOS — recuperação dirigida MSVBVM60.DLL

Base de evidência: run 49289183316, commit 557c9aba00052bf332f10e4eacdc6183f14859e1, 41 de 42 artefatos publicados, 13 jobs de componentes concluídos. Job 151651998222: SIGTERM 143 durante Ghidra; sem causa raiz comprovada. Não repetir matriz anterior nem sobrescrever seus artefatos. Workflow novo executa somente na branch decompiler. Originais preservados.

Custódia: lista fixa de 41 IDs, tamanho e SHA-256, verificação ZIP/CRC/manifestações internas e hashes dos binários em checkout compatível. Restauração verifica os dois checkpoints da DLL sem executar novamente objdump. Autoanálise Ghidra 120s, projeto intermediário selado, exportação sem autoanálise em 16 lotes independentes, orçamento de 120s por lote, 3s por função, timeout externo e telemetria /usr/bin/time. O limite reduz risco, não garante evitar SIGTERM. Status timeout, budget_exhausted e unavailable não são PASS integral. A retomada de job reutiliza o projeto publicado no mesmo run; não há retomada de função individual dentro do lote. Custódia de 41 não equivale ao gate de 42. Consolidado exige todas as funções do índice, sem duplicação, sem timeout e sem funções indisponíveis. O resultado é candidato Ghidra, não código fonte original nem equivalência. A certificação de BolasRodada continua HOLD sem T-SQL original.


## Revisão de orçamento Ghidra — rev2
A próxima execução eleva somente o orçamento de autoanálise do projeto MSVBVM60 de 120s para 240s, com timeout externo de 260s e job de 20 minutos. Mantém os 16 shards atuais e o orçamento por shard de 120s para limitar consumo. O resultado só será promovido após readback do artefato; timeout/budget-exhausted permanece parcial.
