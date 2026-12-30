# AUD-558 — Matriz de seleção de membros dos shards 0 e 12

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 9568e78fb4e253c840d62388ef343d2e0ae4fbd8

## Objetivo

Definir quais membros internos dos shards 0 e 12 seriam relevantes para uma futura inspeção documental de MethCallEngine e ProcCallEngine, usando somente a estrutura já descrita em AUD-519/521/523/525/526. Não baixar, listar ou extrair ZIP nesta etapa.

## Contexto de artefatos

- Shard 12: ID 16754192868; MethCallEngine RVA 0x103C99.
- Shard 0: ID 16755240509; ProcCallEngine RVA 0xFD05D.
- AUD-526 descreve exports por shard com functions.tsv, flows.tsv, pseudocode/*.c, manifest.json, export.log e complete.txt.
- AUD-519 localiza os dois registros unavailable e confirma que não foi exportado pseudocódigo para eles.

A matriz abaixo é um plano de seleção. A presença exata de cada membro deve ser confirmada pela listagem ZIP após download autorizado; não se assume que todos os membros estejam presentes em todos os shards.

## Matriz de seleção

| Membro | Prioridade | Uso permitido em futura inspeção | Limite |
|---|---|---|---|
| manifest.json | Obrigatório | Confirmar commit, shard index, proveniência e configuração declarada | Não substitui hash ZIP |
| functions.tsv | Obrigatório | Confirmar RVA, status e nome registrado | Não contém body bounds |
| flows.tsv | Obrigatório | Examinar source RVA, tipo de fluxo e target RVA | Não prova body ownership nem resolve fluxos computados |
| complete.txt | Obrigatório | Confirmar marcador e índice/contagem declarada | Não prova sucesso global do workflow |
| export.log | Obrigatório se presente | Identificar mensagens do exportador e contexto de shard | Ausência de erro não prova decompilação bem-sucedida |
| pseudocode/*.c | Opcional | Contexto de funções candidate e callers/callees já exportados | Nunca tratar pseudocódigo adjacente como corpo da função unavailable |
| analysis-status.txt / relatório de status | Opcional | Contexto do estado da análise, se incluído | Distinguir estado global de status por função |
| arquivos .java/.class/.jar | Proibido executar | Nenhuma execução; somente inventário textual se estritamente necessário | Não carregar classes nem iniciar Ghidra |
| scripts .py/.sh/.bat/.ps1 | Proibido executar | Nenhuma execução; somente leitura textual se necessário | Não iniciar workflow, parser ou recovery |
| executáveis, DLLs, OCXs, bibliotecas nativas | Proibido executar/carregar | Não abrir por loader nem registrar | Inclui MSVBVM60.DLL |
| arquivos de banco Ghidra/GBF | Não abrir nesta fase | Apenas inventariar nome/tamanho/hash, se aparecerem | Não usar DBHandle/ProgramDB |

## Consultas documentais previstas

### Shard 12 — MethCallEngine
- Confirmar em functions.tsv o registro 0x103C99, nome MethCallEngine e status unavailable.
- Confirmar em flows.tsv o registro 0x103CA2 → 0xFD06C, tipo UNCONDITIONAL_JUMP.
- Verificar se há outros fluxos associados ao mesmo function_rva.
- Preservar pseudocódigos de funções candidate somente como contexto externo; não atribuir seus corpos a 0x103C99.

### Shard 0 — ProcCallEngine
- Confirmar em functions.tsv o registro 0xFD05D, nome ProcCallEngine e status unavailable.
- Preservar todos os fluxos associados a function_rva 0xFD05D, inclusive COMPUTED_CALL/COMPUTED_JUMP sem destino.
- Usar pseudocódigos de destinos resolvidos apenas para entender o grafo de referências, sem atribuir semântica COM não demonstrada.

## Regras de integridade

1. Validar SHA-256 do ZIP antes de extrair.
2. Listar membros e rejeitar paths absolutos, path traversal, links e nomes duplicados.
3. Extrair somente os membros autorizados para diretório isolado.
4. Calcular e registrar SHA-256 de cada membro extraído.
5. Preservar o ZIP original e os hashes em manifesto de custódia.
6. Não executar arquivos extraídos.
7. Não abrir o projeto Ghidra, DomainObject, ProgramDB ou DBHandle.
8. Não usar ferramentas que carreguem a DLL.
9. Interromper se a estrutura real divergir materialmente do inventário esperado.

## Decisão

Esta matriz é apenas documental. Nenhum artefato foi baixado, listado ou extraído nesta etapa. Os membros obrigatórios/opcionais serão confirmados somente após autorização explícita de download e validação de digest.

A recuperação de body bounds continua HOLD. A matriz de seleção não autoriza a abertura do banco nem a geração de novos pseudocódigos.

## Segurança e integridade

Nenhum ZIP foi baixado. Nenhum membro foi extraído ou aberto. Nenhum script/binário foi executado. Nenhum Ghidra/ProgramDB/DBHandle foi instanciado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum código VB6/C#/Python foi alterado.

## Próxima etapa — AUD-559

Consolidar o ponto de decisão operacional: quais ações podem prosseguir apenas com os relatórios existentes, quais dependem de autorização para baixar artefatos e quais permanecem proibidas mesmo após download. Não iniciar nenhuma ação condicionada à autorização. Manter HOLD.
