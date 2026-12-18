# AUD-29 — SQLOLEDB / REV32-BQ-R25 — reconciliação dos bitmaps e inicialização de +0x24

Data: 2026-12-18  
Branch: `decompiler`  
Base auditada: artefato REA/Ghidra 12.2 de `SQLOLEDB.DLL`  
SHA-256 do binário: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## Escopo e método

Análise estática dos pseudocódigos exportados pelo REA/Ghidra 12.2. O pseudocódigo é uma representação do decompilador, não o fonte original. O binário não foi executado; não houve ativação COM, alteração do Registro ou conexão a banco de dados. Os binários e checkpoints de origem permanecem intocados.

## 1. Estrutura comum dos buffers

As rotinas de bitmap usam os campos:
- `this+0x04`: quantidade de linhas/rows;
- `this+0x20`: largura em DWORDs por linha;
- `this+0x24`: endereço do bitmap A;
- `this+0x28`: endereço do bitmap B.

A indexação observada é:
`base + width_dwords * row * 4 + (bit_index >> 5) * 4`, com máscara `1 << (bit_index & 31)`.

A alocação em `FUN_7537178d` reserva ambos os buffers com `rows * width_dwords * 4` bytes. A rotina também constrói a tabela de grupos em `this+0x0c`, com entradas de 0x0c bytes e registros internos de 0x28 bytes.

## 2. Matriz de escritores do bitmap +0x24

| Rotina | Operação | Evidência |
|---|---|---|
| `FUN_753b6c7d` | Zera integralmente +0x24 | `memset(base+0x24, 0, rows*width_dwords*4)` |
| `FUN_753b6c96` | Define bit em +0x24 | OR com máscara do índice |
| `FUN_753cbde5` | Limpa bit em +0x24 | AND com máscara invertida |

### Inicialização por `FUN_753b6baa`

A rotina chama primeiro `FUN_753b6c7d`, depois define os seguintes bits:

- Linha 0: `0, 1, 9, 4, 14, 2, 28`
- Linha 1: `1, 2, 3`

Portanto, há uma sequência concreta de inicialização: zeragem integral seguida de dez bits explicitamente ligados. `FUN_753b6baa` é chamada em `FUN_753b241a` sobre a subestrutura `this+0x43` (aritmética de ponteiro do pseudocódigo). A semântica nominal dos bits ainda não está identificada.

### Limpeza condicional

`FUN_753cbdbf` chama `FUN_7537178d(this, NULL)` para inicializar/alocar a estrutura e, se seu segundo parâmetro for diferente de zero, limpa o bit 0 da linha 0 via `FUN_753cbde5`.

A matriz confirma escritores de definição e limpeza. Não se deve inferir que `FUN_753b6baa` seja o único caminho de inicialização de todas as instâncias: `FUN_7537178d` também chama um método virtual da estrutura após zerar +0x28, e esse contrato requer rastreamento próprio.

## 3. Bitmap +0x28

| Rotina | Operação | Evidência |
|---|---|---|
| `FUN_75371a97` | Zera integralmente +0x28 | `memset(base+0x28, 0, rows*width_dwords*4)` |
| `FUN_753b6fd9` | Define bit em +0x28 | OR com máscara do índice |
| `FUN_75376bef` | Chamador de `FUN_753b6fd9` | percorre 36 registros e usa índices de `DAT_753d9108` |
| `FUN_753a7031` | Copia +0x28 entre estruturas | `memcpy` do tamanho integral e sincronização de estados |

`FUN_75376bef` percorre 36 registros de stride 0x28, seleciona aqueles cujo byte em `record+0x04` tem bit 0x04 ligado e define os bits correspondentes em +0x28. Em seguida valida `record+0x0c == 7`. O retorno pode ser sucesso, `DB_S_ERRORSOCCURRED` ou `DB_E_ERRORSOCCURRED`; a escrita dos bits ocorre antes da validação e não há rollback nessa rotina.

`FUN_753a7031` é um propagador/copiador, não um leitor semântico final: copia o buffer +0x28 e sincroniza estados não nulos nos registros correspondentes.

**Limite atual:** a varredura dos pseudocódigos não localizou ainda um consumidor final que teste bits do buffer +0x28 com a mesma indexação. Não se deve tratar o próprio escritor ou o copiador como prova desse consumidor.

## 4. Separação de estruturas e falsos positivos

A referência a `FUN_753b0972` encontrada em buscas textuais usa outro layout: ela seleciona entre acesso linear e acesso por stride, com controle em `this+0x28`, mas não acessa o bitmap +0x28 descrito aqui. Seus chamadores pertencem ao fluxo de objetos/propriedades e não devem ser contabilizados como leitores do bitmap.

Da mesma forma, ocorrências isoladas de `+0x28` em outros objetos não são evidência de acesso a este buffer. A associação exige a mesma estrutura-base e a fórmula de indexação por linha/largura.

## 5. Estado da reconstrução

**Confirmado nesta revisão**
1. +0x24 e +0x28 são buffers distintos, dimensionados pelo mesmo produto rows × width_dwords × 4.
2. +0x24 tem zeragem integral demonstrada em `FUN_753b6c7d`, definição de bit em `FUN_753b6c96` e limpeza em `FUN_753cbde5`.
3. `FUN_753b6baa` faz zeragem e liga dez bits fixos em duas linhas.
4. +0x28 tem zeragem integral em `FUN_75371a97`, definição de bits em `FUN_753b6fd9` e cópia integral em `FUN_753a7031`.
5. `FUN_75376bef` é o produtor dos bits selecionados a partir dos 36 registros e de `DAT_753d9108`.

**Pendente**
- Localizar o consumidor final do bitmap +0x28.
- Determinar se o método virtual invocado por `FUN_7537178d` modifica +0x24 além da inicialização já documentada.
- Associar semanticamente os dez bits fixos de `FUN_753b6baa`.
- Continuar a correlação dos registros stride 0x34 e dos 12 tokens/GUIDs sem atribuir nomes sem evidência.
- Resolver callbacks/GUIDs pendentes.

## 6. Próxima sequência REV32-BQ-R26

1. Rastrear o alvo do método virtual em `FUN_7537178d` (vtable slot +0x20) e seu efeito em +0x24.
2. Fazer análise de fluxo de dados dos endereços de +0x28, desde `FUN_75376bef` e `FUN_753a7031`, até os consumidores.
3. Seguir a cadeia de produção e transformação das entradas stride 0x34, especialmente no fluxo `FUN_7537f92e`.
4. Cruzar IDs de propriedade com os tokens e GUIDs apenas quando houver correspondência observável.
5. Atualizar a matriz de escritores/leitores e publicar novo readback.

## Integridade

SHA-256 de `SQLOLEDB.DLL`: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. Nenhuma alteração foi feita no binário original ou nos checkpoints.
