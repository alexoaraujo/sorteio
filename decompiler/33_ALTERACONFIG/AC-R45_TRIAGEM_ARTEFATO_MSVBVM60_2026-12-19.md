# AC-R45 — extração e triagem do artefato MSVBVM60

Data: 2026-12-19  
Branch: `decompiler`  
Base: AC-R44  
Workflow: `REA-MSVBVM60-REV32-BK.yml`  
Run: `50326680584`  
Artifact: `msvbvm60-rev32-bk-50326680584-1` (ID `17239803562`)

## 1. Integridade do artefato

O artefato foi baixado e extraído em ambiente de análise. SHA-256 do ZIP calculado localmente:

`36d475334397d11227e77e3a20d92c9f93438d3756274091e2568066018a5f3b`

O valor coincide com o digest publicado pelo GitHub Actions. O arquivo `source-sha256.txt` interno contém:

`3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

O `analysis-commit.txt` identifica o commit `5b23e619f0e41231d4804ab3ef8a5a7a3eccd6c5`. O job `focused-readback` terminou com sucesso. O log confirma restauração de um projeto Ghidra pinado e execução do pipeline de readback.

## 2. Escopo real do artefato

O ZIP contém pseudocódigo C de funções selecionadas, `references.tsv`, `loader-data.tsv`, metadados de origem e marcador `readback-complete.txt`. O nome do workflow e os próprios resultados indicam foco REV32-BK/VB5DB e operações de arquivo/runtime, não uma extração geral de todos os acessos a globals VB6.

A triagem textual do conjunto não encontrou referências aos endereços específicos de AlteraConfig `0x0040E038`, `0x0040E008` ou RVA `0x24BC`. Isso é esperado porque os pseudocódigos são do módulo/runtime MSVBVM60, com endereços-base próprios, e não do espaço de endereçamento do EXE AlteraConfig.

## 3. Achado útil: ciclo de vida de projeto/runtime

O pseudocódigo `function-7a6b.c` (rotina em VA `0x66007A6B`) mostra uma rotina de carregamento que:
- consulta estado global do runtime;
- pode chamar `FUN_6600D13C` antes do carregamento e `FUN_6600D2CF` para encerrar essa seção;
- resolve/cria um objeto associado ao parâmetro de projeto;
- chama `EbLoadRunTime(param_3, *(param_2 + 0x30))`;
- em caminho de falha, chama `TipUnloadProject(param_3)` e libera/encerra recursos associados.

O trecho é evidência de um caminho de lifecycle de projeto e runtime. **Não** é evidência de que `param_2 + 0x30` seja a base de globals do AlteraConfig, nem de que essa rotina leia o Variant em `0x0040E038`. Os parâmetros pertencem ao contexto interno do runtime e ainda não foram ligados estruturalmente ao ponteiro de projeto RVA `0x24BC` do EXE.

## 4. Resultado da triagem

| Questão | Resultado |
|---|---|
| Integridade ZIP vs digest GitHub | CONFIRMADA |
| SHA-256 de origem do runtime | CONFIRMADO no manifesto interno |
| Artefato é extração geral de globals? | NÃO; escopo focado REV32-BK/VB5DB |
| Rotinas de lifecycle de projeto/runtime | PRESENTES |
| Acesso indexado a globals VB6 | NÃO DEMONSTRADO pelo conjunto |
| Relação `param_2+0x30` ↔ RVA 0x24BC | NÃO DEMONSTRADA |
| Leitura de `0x0040E038` | NÃO DEMONSTRADA |
| Consumidor global / dispatcher 0x710 | PENDENTES |

## 5. Direcionamento AC-R46

O próximo trabalho deve mudar do artefato focado REV32-BK para o projeto Ghidra de origem do MSVBVM60 e os relatórios REV32-AC/AD/AA que tratam de globals, project descriptors e callbacks. A prioridade é recuperar os registros de referências cruzadas e as funções que manipulam descritores de projeto/variáveis globais; só então correlacionar layouts entre runtime e EXE.

Também deve ser analisado no EXE o bloco de dados em torno do RVA `0x24BC`, com mapeamento RVA→offset de arquivo e validação dos bytes efetivos. O artefato atual não contém os bytes do EXE AlteraConfig e não pode responder essa parte.

Não inferir equivalência entre offsets de módulos diferentes. Não reutilizar `param_2+0x30` como se fosse `0x0040E008`.

## 6. Preservação

ZIP e pseudocódigos foram lidos em cópia extraída. Nenhum binário foi executado ou alterado, nenhum COM foi ativado, nenhuma conexão SQL foi aberta e nenhum acesso ao Registro foi realizado.

**Conclusão:** AC-R45 conclui a aquisição, validação de integridade e triagem do artefato existente. A etapa não identifica o consumidor de `0x0040E038`; o artefato REV32-BK é de escopo adjacente e não deve ser usado como prova de leitura de globals.
