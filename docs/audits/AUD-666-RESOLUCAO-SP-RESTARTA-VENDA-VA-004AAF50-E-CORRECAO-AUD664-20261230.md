# AUD-666 — Resolução de sp_RestartaVendaRodada e correção da correlação lifecycle

**Data:** 30/12/2026  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fonte:** `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`  
**Inventário ADO:** `python_qt/ado_inventory.py`

## Descoberta

A busca global pela string `sp_RestartaVendaRodada` encontrou uma ocorrência no BAS em VA `004AB6B8`, dentro da rotina `Proc_14_10_4AAF50`. O inventário ADO registra a mesma procedure com endereço `0x004AAF50`.

### Correlação confirmada

| VA | Declaração VB6 | Objeto | Texto de procedure |
|---|---|---|---|
| `004AAF50` | `Proc_14_10_4AAF50` | `Rotinas` | `sp_RestartaVendaRodada` |

O inventário textual `Sorteio.txt` também lista `Proc_14_10_4AAF50 Address: 4AAF50`.

## Evidência no corpo

A rotina contém:
- referência lexical `ID_Rodada` em `004AB4AD`;
- operações COM representadas como `Unknown_VTable_Call`, incluindo offsets `+0x28`, `+0x50`, `+0x30`, `+0x4C`, `+0x48`, `+0x40`, `+0x44`, `+0x2C`;
- texto `sp_RestartaVendaRodada` em `004AB6B8`;
- texto `qryBINGO` em `004AB6C6`;
- chamada ao helper de logging `Proc_004D89D0` no caminho de tratamento de erro.

Um call site para o endereço aparece no fluxo de `frmSorteioRandomico` como `Proc_004AAF50(arg_C, Me, word ptr [eax])`, próximo de VA `004BBF3B`. Os argumentos são rótulos da listagem decompilada, não uma assinatura VB6 formal validada.

## Correção de AUD-664 e AUD-665

A afirmação anterior de que não havia rotina VB6 correlacionada a `sp_RestartaVendaRodada` está corrigida. Agora há correlação por VA, declaração e string, equivalente em força nominal às correlações de finalização e interrupção.

O fonte C# e o módulo Python foram atualizados para documentar:
- `004A3EE0` → `sp_FinalizaRodada`;
- `004AA570` → `sp_InterrompeRodada`;
- `004AAF50` → `sp_RestartaVendaRodada`.

As implementações executáveis, assinaturas, parâmetros e comportamento não foram alterados.

## Limites

- A correlação por VA e string não resolve IID/typelib, objeto COM concreto nem slot executor.
- O contrato ADO/SQL completo e o comportamento server-side não foram validados nesta auditoria.
- Não se infere semântica funcional de "reiniciar venda" além do nome da procedure e do contexto lexical.
- O call site não comprova a assinatura formal dos argumentos.
- Nenhuma transação, idempotência, efeito de negócio ou retorno foi presumido.

## Próximos passos

1. Atualizar as matrizes C#, Python e VB6 com a terceira correlação.
2. Investigar a origem do objeto COM e os parâmetros do binder ADO.
3. Comparar os três call sites lifecycle e seus caminhos de erro.
4. Manter adapters como wrappers finos; não adicionar regras ou retry.

## Segurança

Inspeção somente de arquivos versionados. Nenhuma conexão SQL, execução de procedure, executável, DLL, OCX, ActiveX ou alteração de Registry ocorreu. Nenhum build/teste dinâmico foi executado.
