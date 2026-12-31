# AUD-757 — Leitura/escrita do campo Dt_IniProxSorteio (+44h) — 2026-12-30

## Objetivo

Consolidar referências de campo em `frmSorteioRandomico` ao offset `+44h`, agora identificado pelo catálogo como `Dt_IniProxSorteio`. Separar acesso direto ao campo de chamadas COM que também usam deslocamento `+44h` como slot de vtable.

## Fontes

- `frmSorteioRandomico.frm`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`.
- `basMetadadosFormularioRecuperado.bas`, blob `7178529177ab098f57756755e7c1086d8c6d51d7`.
- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.

## Identidade do campo

O catálogo declara `Dt_IniProxSorteio` em `+44h`, tipo Variant Date by-reference (`00004007h`). O campo ocupa os bytes `+44h..+4Bh`; acessos às duas metades de 32 bits adjacentes não devem ser contados como dois campos diferentes.

## Acessos diretos identificados

| VA | Procedimento | Operação | Interpretação |
|---|---|---|---|
| `004B3D83` | `cmdProgramacao_UnknownEvent_9` | `fstp real8 [arg_8+44h]` | Grava Date convertido de texto |
| `004B3DB3` | mesmo | grava DWORD em `[arg_8+44h]` e depois +48h | Cópia de 8 bytes do valor global/estado |
| `004B4221` | mesmo | lê DWORD em `[arg_8+44h]` | Leitura da metade baixa; o bloco também lê +48h |
| `004B8591` | `tmrHora_Timer` | `fld real8 [arg_8+44h]` | Lê o Date completo |
| `004B8FDD` | `tmrIniSorteio_Timer` | lê +44h e +48h | Copia/usa o valor Date no cálculo temporal |
| `004B902D` | `tmrIniSorteio_Timer` | `fstp real8 [arg_8+44h]` | Atualiza Date após conversão Variant |
| `004B1884` | `cmdDt_UnknownEvent_9` | `fstp real8 [arg_8+44h]` | Grava Date convertido de texto |
| `004B1D04` | mesmo | lê +44h e +48h | Leitura do Date |
| `004BA9B3` | `Proc_15_19_4BA3C0` | `fstp real8 [arg_8+44h]` | Grava Date convertido de Variant |
| `004BA9DF` | mesmo | lê +44h e +48h | Leitura/cópia do Date |
| `004D3408` | `Proc_15_40_4D1D50` | `fld real8 [arg_8+44h]` | Lê Date para comparação |
| `004D344C` | mesmo | `fstp real8 [arg_8+44h]` | Grava Date calculado por chamada a `004A1DE0` |
| `004D5F1E` | `Proc_15_44_4D5EC0` | lê +44h e +48h | Leitura/cópia de 8 bytes |
| `004D5F62` | mesmo | grava +44h e +48h | Cópia de 8 bytes para o objeto recebido |
| `004D6E44` | `Proc_15_46_4D6DA0` | grava +44h e +48h | Cópia de 8 bytes para o objeto recebido |
| `004D74F3` | mesmo | `fstp real8 [arg_8+44h]` | Grava Date convertido de texto |
| `004D77A4` | mesmo | `fstp real8 [arg_8+44h]` | Grava Date convertido de Variant |

A tabela inclui acessos diretos com base em `arg_8` e instruções de carga/armazenamento de campo. Chamadas `call [reg+44h]` foram excluídas: nelas `+44h` é deslocamento de vtable de outro objeto e não o campo Date do formulário.

## Relação com fSQL e UPDATE

Os procedimentos `tmrHora_Timer` (`004B7C50`) e `Proc_15_45_4D64C0` passam `arg_8+44h` a `004AE990`. Ambos montam texto `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e chamam em seguida slot +40h.

O catálogo identifica a origem do Date como `Dt_IniProxSorteio`. A relação entre esse campo e a coluna `Rodada_Config.Dt_ProxTurno` é uma correspondência estática entre estado do formulário e texto SQL preparado, não confirmação de execução/persistência.

## Limites

- A listagem não prova em todos os procedimentos se o objeto recebido em `arg_8` é sempre a mesma instância lógica; a associação ao módulo/formulário vem do export e do catálogo.
- Os acessos de 32 bits a +44h/+48h são halves de um Double Date, não dois campos.
- Não inferir a semântica de cada writer apenas pelo nome de procedimento.
- Não inferir execução de UPDATE a partir da concatenação e chamada indireta.
- Chamadas COM no slot +44h não pertencem a este inventário de campo.

## Próximas ações

1. Rastrear as origens dos valores que escrevem `Dt_IniProxSorteio` em `cmdProgramacao`, `cmdDt`, `Proc_15_19`, `Proc_15_40` e `Proc_15_46`.
2. Correlacionar os dois UPDATEs com os contratos SQL existentes, sem executar.
3. Resolver o slot +40h e seu receptor por evidência de typelib/descriptor.
4. Acrescentar ao registro de estado do formulário a proveniência de cada leitura/escrita e a confiança correspondente.

## Salvaguardas

Análise estática somente. Nenhum binário/COM/typelib foi carregado; nenhum SQL foi executado e nenhum banco foi acessado. Nenhum original foi alterado.
