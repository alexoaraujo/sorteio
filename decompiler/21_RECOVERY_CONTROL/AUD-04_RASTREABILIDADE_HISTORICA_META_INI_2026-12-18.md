# AUD-04 — Rastreabilidade histórica do meta.ini

Data: 2026-12-18
Repositório: `alexoaraujo/sorteio`
Branch auditada: `decompiler`
HEAD auditado: `b28b3433c25c94fffea736aa7d25db0f26793ee6`

## Objetivo

Reconstruir a movimentação histórica conhecida do arquivo `meta.ini` sem reproduzir conteúdo sensível. Esta etapa foi somente leitura; nenhum segredo foi copiado para este relatório.

## Evidências verificadas

| Evento | Evidência | Resultado |
|---|---|---|
| Árvore atual da branch `decompiler` | Inventário recursivo Git, 2.456 entradas, sem truncamento | Um caminho `meta.ini` localizado no diretório atual do projeto AlteraConfig |
| Blob atual | `dd300053626fd2281cff3b78ef2963f7396226c4` | Hash coincide com o blob histórico |
| Commit de movimentação | `0ea876d26b04bd82319a01d91287ef493f6aa4a7` | Renomeação do diretório `02_CODIGO_RECUPERADO/Projeto_AlteraConfig` para `REFERENCIAS/Projeto_AlteraConfig` |
| Caminho anterior | `decompiler/vb decompiler/REFERENCIAS/02_CODIGO_RECUPERADO/Projeto_AlteraConfig/meta.ini` | Confirmado na árvore do commit pai |
| Commit pai | `4df67047a99626004ae0bb0e7bd0a4c128fc8e64` | Árvore anterior contém o caminho antigo e o mesmo blob SHA |
| Comparação pai → movimentação | Compare GitHub: 1 commit, 7 arquivos renomeados | `meta.ini` classificado como `renamed`, 0 adições e 0 exclusões |
| Pesquisa de índice por nome/conteúdo | Pesquisa de código e commits | Sem resultados adicionais conclusivos; não é prova de ausência no histórico completo |

## Linha de rastreabilidade

1. Caminho antigo: `decompiler/vb decompiler/REFERENCIAS/02_CODIGO_RECUPERADO/Projeto_AlteraConfig/meta.ini`.
2. Commit `0ea876d26b04bd82319a01d91287ef493f6aa4a7` registra a movimentação para `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini`.
3. O blob SHA permanece `dd300053626fd2281cff3b78ef2963f7396226c4` antes e depois da movimentação; portanto, foi renomeação sem alteração do conteúdo.
4. Na branch `decompiler` em HEAD `b28b3433...`, o caminho atual permanece presente.

## Limites

- O inventário cobre a árvore da branch auditada e a árvore do commit pai consultado; não prova inexistência de cópias em forks, clones, branches já excluídas, tags não examinadas ou repositórios externos.
- A busca de código/commits não é mecanismo completo de varredura de todo o histórico Git.
- Não foi feita tentativa de autenticação, validação de credenciais, conexão ao banco ou execução de binários.
- Não foram reproduzidos valores de host, banco, usuário, senha ou string de conexão.

## Conclusão e classificação

**AUD-04: PARTIAL — movimentação conhecida rastreada; cobertura histórica global não demonstrada.**

O `meta.ini` foi movido de diretório, não editado, no commit de movimentação identificado. O mesmo blob SHA está presente nos dois caminhos. A exposição do conteúdo sensível persiste no histórico acessível da branch enquanto o blob antigo permanecer alcançável. Mascarar uma cópia nova não remove o conteúdo de commits anteriores.

## Ações recomendadas (não executadas)

1. Tratar a credencial como potencialmente exposta e, se válida/reutilizada, fazer rotação fora deste fluxo de auditoria.
2. Avaliar cópias em forks, tags, branches remotas e clones de terceiros com o responsável pelo repositório.
3. Se for decidido sanear o histórico, preservar antes evidência probatória e planejar reescrita coordenada; rotação continua necessária.
4. Manter `meta.ini` original e checkpoints intocados até aprovação formal.

## Integridade do relatório

Relatório criado em branch separada `audit/reconciliacao-aud01-aud03`. Nenhuma alteração foi feita na branch `decompiler`, no `meta.ini` original, nos binários ou nos checkpoints.