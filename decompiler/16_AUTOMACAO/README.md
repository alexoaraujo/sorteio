# Sorteio Recovery Engine — Marco 01
Base histórica: 8792e0a2b387d57d291e582ce89e1dc33013f3fb. Implementação incremental, sem substituir fontes históricas.
 
## Executar
Python 3.10+ (biblioteca padrão), a partir da raiz:
 
    python -m unittest discover -s decompiler/16_AUTOMACAO -p 'test_*.py' -v
    python decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/progresso_reconstrucao.py
    python decompiler/16_AUTOMACAO/recovery_engine.py --out decompiler/17_BASE_CONHECIMENTO/generated
 
O índice contém inventário SHA-256 dos EXE/DLL/OCX/TLB sob decompiler/sorteio_original, identidade PE32/RVA dos procedimentos, evidências e linhas CSV canônicas, comandos e parâmetros DSX e fila inicial. A saída JSON e SQLite é regenerável. Não executa binários, não altera VB6, não resolve chamadas indiretas e não atribui nível L7. A fila inicial usa prioridades fixas P0/P1 e não substitui ULTIMO_PONTO.md. Os 23 DSX sem chamada corroborada ficam inconclusivos, nunca declarados não utilizados.
 
O snapshot baseline_8792e0a.json resulta da leitura dos CSVs e do manifesto via GitHub, não de execução da bancada. A CI executa teste unitário, validador anterior e geração de índice, sem permissão de escrita. A aprovação da CI deve ser consultada após publicação. Não há runner Windows/VB6 nesta etapa. 
 
## Continuidade
1. Confirmar CI e SHA-256 reais, resolver eventuais incompatibilidades de CSV.
2. Marco 02: integrar desmontar_pe.py, Capstone, Ghidra e verificação objdump.
3. Marco 03: normalizar arestas com hash/RVA e proveniência por binário; evitar unir VAs de DLLs distintas.
4. Marco 04/05: resolver COM e DSX, preservando os pontos de retomada de 6605B589, 0040D8FC, IStream e MethodLinks +6F8/+6FC.
5. Em paralelo, provisionar VM Windows licenciada e runner isolado; executar testes diferenciais com dados sintéticos.
 
A política é não publicar tradução gerada automaticamente nem elevar maturidade sem evidências. A base existente de scripts e relatórios permanece intacta.

## Marco 02
O workflow `02-disassembly.yml` instala versões fixadas em `toolchain.lock.json`, verifica SHA-256 de Ghidra/binutils e executa `batch_disassembly.py` em 14 PEs. `test_batch_disassembly.py` exige as dependências de `requirements-disassembly.txt`. O SQLite inclui candidatos de CALL/JMP por hash/RVA; Ghidra exporta funções, fluxos e pseudocódigo candidato de entradas reconhecidas e até 100 funções de cada OCX próprio. A comparação de bytes e limites com objdump não confirma semântica. A varredura linear pode interpretar dados como código. A saída fica em artifacts; não altera originais. Não atribuir L7; pendências DSX/COM e testes VB6 permanecem.

A verificação de versões Python compara os metadados de distribuição com os pins e a ABI Capstone nativa com a API esperada pelo binding; `versions.json` registra as três identificações separadamente.

## Marco 02 — custódia por fase
Ver `PEOS_MARCO_02_CUSTODIA.md`. O comando batch agora exige `--target` e `--phase`; a fase decompilation exige checkpoint disassembly do mesmo commit. O workflow publica três checkpoints por alvo e valida todos em custody. Retomada seletiva por job; sem restauro automático entre runners.

## Marco 01 — extensão AlteraConfig
O motor valida o utilitário relocado contra a entrada histórica `Utilitarios/AlteraConfig.exe` do manifesto SHA-256, com PE32/RVA e identidade por hash. Publica `utilities.json` e tabela SQLite `utility_binaries`, sem misturar endereços ou alterar `binary_count` do acervo Sorteio. `combined_binary_count` soma os dois escopos. Falha se o hash divergir; a evidência estática não certifica equivalência nem execução. Ver `33_ALTERACONFIG/MARCO01_CHECKPOINT.json`.
