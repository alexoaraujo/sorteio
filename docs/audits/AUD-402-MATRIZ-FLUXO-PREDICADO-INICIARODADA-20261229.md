# AUD-402 — Matriz de fluxo e limites do predicado de IniciaRodada

Data: 2026-12-29
Branch: docs/aud-242-form-descriptor-20261228
Base: leitura cruzada dos artefatos estáticos da branch `decompiler`; sem execução do legado.

## Evidência reconciliada

A leitura de `REVISAO_PREDICADOS_ADO_IIDS.md` e `REVISAO_METHODLINKS_RUNTIME.md`, confrontada com `basEstadoFormularioRecuperado.bas`, confirma os seguintes pontos:

1. Em `004BAC0E`, a rotina chama `004AC310 rsInfoRodadaAtual`; o contrato recuperado dessa consulta é `SELECT TOP 1 ... ORDER BY ID_Rodada DESC`.
2. Em `004BAC28..004BAC38`, calcula `Not` sobre o WORD apontado por `arg_C` e conserva o resultado como Variant Boolean.
3. O identificador do formulário é obtido de `Me+70`; o identificador da rodada consultada é obtido pelo encadeamento Fields / Item("ID_Rodada") / Value.
4. Em `004BADBF`, `004BADCD` e `004BADD4`, ocorrem comparação Variant, operação Variant And e coerção Boolean. O resultado é armazenado em `var_148`.
5. O predicado recuperado é `(Not arg_C) And (latestRoundId = formRoundId)`. Se `var_148` é diferente de zero, o fluxo alcança `004BAE5E`; se é zero, desvia para `004BB214`.
6. O resultado ByRef é outro canal: a rotina inicializa a variável local em -1, possui um ramo explícito que escreve zero e copia o valor local para o ponteiro `arg_10`. Não confundir o Boolean `var_148` com o output ByRef.

## Tabela de interpretação limitada

| Entrada observada | `Not WORD` | Efeito no predicado quando IDs iguais |
|---|---:|---|
| `arg_C = 0` | `FFFFh` (não zero) | igualdade pode tornar o predicado verdadeiro |
| `arg_C = -1` | `0000h` | predicado falso |
| `arg_C = 1` | `FFFEh` (não zero) | igualdade pode tornar o predicado verdadeiro |
| `arg_C = -32768` | `7FFFh` (não zero) | igualdade pode tornar o predicado verdadeiro |

Para os dois caminhos comprovados em `cmdPlay_Click`, o valor -1 é usado ao continuar a venda da rodada interrompida e 0 ao iniciar a rodada programada. Assim, com IDs iguais, o primeiro valor mascara o predicado para falso; o segundo deixa a igualdade determinar o resultado. Isto descreve somente o gate de controle recuperado, não uma autorização ou regra de negócio mais ampla.

## Limites preservados

- Não converter a expressão em avaliação de curto-circuito: a evidência mostra operação Variant And após avaliação dos operandos.
- O tratamento completo de Variant/Null e erros de automação não foi validado contra runtime VB6; o modelo C#/Python atual cobre o caminho Boolean/WORD comum.
- O resultado da consulta e o membro `Me+70` não foram usados para inventar semântica para os slots COM vizinhos.
- O alvo `004BB214` e o alvo `004BAE5E` são registrados como destinos de fluxo, sem renomear os blocos como sucesso, falha, retomada ou autorização além do que as instruções demonstram.
- A chamada `sp_NovaRodada` permanece condicionada a `arg_C = 0` e resultado verdadeiro do slot `+7C0`; o contrato funcional desse slot segue desconhecido.

## Conclusão

A reconciliação separa três conceitos que não devem ser colapsados na implementação: o predicado `var_148`, a decisão de chamar `sp_NovaRodada` e o valor WORD copiado para `arg_10`. O contrato atual C#/Python representa apenas esses pontos observados; não é uma implementação integral de `IniciaRodada`.

Nenhum EXE/DLL/OCX foi executado ou carregado. Nenhuma conexão SQL, procedure ou DML foi realizada. `main` não foi alterada; não houve merge ou promoção.


### Superseding resolution of slot +0x7C0 (AUD-913)

The previously unknown slot `+0x7C0` is mapped by AUD-726 to target `004D5EC0` (`Proc_15_44_4D5EC0`, alias candidate `ProxSorteio`). The target writes a 16-bit Boolean through its ByRef output; the Boolean is produced by comparing `Trim(Me+0x44)` with the literal `"Empty"`. In `IniciaRodada`, `arg_C==0` gates this call; zero output exits to `004BC561`, while nonzero output reaches `qryBINGO.Proc_11_1_4A11E0` (`sp_NovaRodada`). AUD-913 documents the ADO parameter contract: `Cd_Rodada` (adInteger, value VT_I2 from `Me+0x64`) and `Dt_IniSorteio` (adDBTimeStamp, value VT_DATE from `Me+0x44`). The database procedure body remains unrecovered.
