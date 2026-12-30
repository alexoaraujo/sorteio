# AUD-656 — Comparação estática dos cálculos de valores e UPDATEs de Rodadas (2026-12-30)

## Escopo e fontes

- Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`
- `Proc_15_29_4C4800`: linhas 19576–19895, VA de entrada `004C4829`
- `Proc_15_33_4CA3A0`: linhas 20968–21341, VA de entrada `004CA3D9`
- Ambos são chamados pelo `Proc_15_24_4C1220` (linhas 18752–18766) em ramos distintos.
- Análise estática; nenhum SQL foi executado.

## Proc_15_29_4C4800

### Evidência

- Monta texto com `From Rodadas Where ID_Rodada =` (linha 19626) e usa o membro `+0x70` como valor de rodada no texto (linhas 19628–19631).
- Lê identificadores lexicais `Vl_ArrecRodada` e `Vl_Acumulado` (linhas 19680 e 19705).
- Faz operações Variant/Currency, incluindo `__vbaCyVar` e `__vbaCyAdd` (linhas 19694–19720 e 19797–19799).
- Monta uma instrução textual `UPDATE Rodadas SET` com campos:
  - `Vl_Linha`
  - `Vl_Bingo`
  - `Vl_Acumulado`
  - `Vl_IR`
  - `Vl_Meta`
  - `Vl_Clube`
  - `Vl_ReceitaBruta`
- Acrescenta filtro `Where Id_Rodada =` usando o membro `+0x70` (linhas 19801–19837).
- Em seguida chama `Unknown_VTable_Call[eax+40h]` (linha 19846).
- O caminho de erro contém contexto `CalcValoresPadraoSemIR` / `frmSorteioRandomico` (linhas 19853–19855).

## Proc_15_33_4CA3A0

### Evidência

- Monta expressão com subconsulta `(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada = ... ) as Vl_ArrecRodada` (linhas 21018–21024).
- Acrescenta `From Rodada_Config` (linhas 21036–21038).
- Lê identificadores `Vl_ArrecRodada`, `Vl_Acumulado`, `Vl_Linha` e `Vl_Bingo` (linhas 21091, 21115, 21140 e 21165).
- Monta texto `UPDATE Rodadas SET` para:
  - `Vl_Linha`
  - `Vl_Bingo`
  - `Vl_Acumulado`
- Acrescenta filtro `Where Id_Rodada =` usando o membro `+0x70` (linhas 21267–21283).
- Em seguida chama `Unknown_VTable_Call[eax+40h]` (linha 21292).
- O caminho de erro contém contexto `CalcValoresPremioGarantidoSemIR` / `frmSorteioRandomico` (linhas 21300–21302).

## Comparação e interpretação

| Aspecto | Proc_15_29_4C4800 | Proc_15_33_4CA3A0 |
|---|---|---|
| Entrada | Rodadas por `ID_Rodada` | Rodada_Config e subconsulta de arrecadação |
| Campos lidos explicitamente | `Vl_ArrecRodada`, `Vl_Acumulado` | `Vl_ArrecRodada`, `Vl_Acumulado`, `Vl_Linha`, `Vl_Bingo` |
| Campos no UPDATE textual | 7 campos: Linha, Bingo, Acumulado, IR, Meta, Clube, ReceitaBruta | 3 campos: Linha, Bingo, Acumulado |
| Filtro | `Id_Rodada` | `Id_Rodada` |
| Rótulo no erro | `CalcValoresPadraoSemIR` | `CalcValoresPremioGarantidoSemIR` |

Os rótulos no tratamento de erro identificam os contextos lexicais usados pelo código, mas não comprovam por si só a regra de negócio, fórmula, elegibilidade, prêmio garantido ou cálculo de IR. O decompilado não recupera de forma suficientemente confiável as expressões completas e a precedência de todas as operações Currency.

## Riscos e lacunas

- As strings SQL são evidência de instruções montadas; o slot `+0x40` não foi resolvido e não prova isoladamente execução, commit ou transação.
- Não foi comprovado se os dois métodos são mutuamente exclusivos em todos os estados, nem qual configuração seleciona cada caminho.
- Não se deve assumir que `Vl_ArrecRodada` é sempre `Qt_Cartelas * Vl_Cartela`; essa expressão aparece explicitamente apenas no segundo helper.
- Não foram inferidos tipos SQL, precisão/escala, defaults, constraints, triggers, isolamento ou schema completo.
- A origem dos operandos, arredondamento e conversões regionais não estão estabelecidos.
- Não usar os valores decompilados para reescrever cálculos financeiros sem testes de referência e contrato independente.

## Consequências para VB6/C#/Python

1. Manter os helpers VB6 como evidência decompilada; não converter automaticamente para fonte executável.
2. Não adicionar colunas/campos ou regras ao DTO, nem modificar adapters C#/Python com base apenas nestes pseudocódigos.
3. Preservar os guards de banco já existentes; nenhuma regressão deve executar os UPDATEs.
4. Para eventual reconstrução, obter schema/contratos aprovados e criar testes puramente offline com vetores de entrada/saída de referência antes de qualquer implementação.

## Segurança

Nenhum SQL, procedure, conexão ou banco foi executado/acessado; nenhum executável/DLL/OCX/ActiveX/typelib carregado; nenhuma chave Registry alterada; nenhum build/teste dinâmico alegado.
