# AUD-759 — Resolução do slot +40h como Connection15.Execute — 2026-12-30

## Objetivo

Resolver o membro/receptor das chamadas indiretas +40h que recebem strings SQL, especialmente os UPDATEs montados em `tmrHora_Timer` e `Proc_15_45_4D64C0`.

## Fontes e integridade

| Fonte | Blob SHA |
|---|---|
| `frmSorteioRandomico.frm` | `325dc3fa76db877deacc3b7f3f4dc51d362e2840` |
| `DE_CALL_GRAPH.csv` | `259e40422a3645c7d35663a921bd3f8d8924d9dc` |
| `ADO_25_RECEPTORES_V2.csv` | `57bda4990ce701c9e81971296f50f6848a29091d` |
| `ADO_25_CALLS_PE_V2.csv` | `d8803c3c455efd3f4e38e4e42a44f64538f98e40` |
| `ADO_25_VTABLE_INTEGRAL.csv` | `ddef51f603805b2952323d0000534cd64e580215` |
| `ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv` | `dd2b5bdd33df355b1062a0e0e71139b7c668bbb6` |

## Resolução do callsite 004D6824

O corpo de `Proc_15_45_4D64C0` concatena o SQL e empilha o BSTR. Em seguida:
- `004D6815`: carrega `var_118`;
- `004D681B`: lê o vtable do receptor;
- `004D681D`: prepara o receptor;
- `004D6824`: chama `[edx+40h]`.

O registro de `ADO_25_RECEPTORES_V2.csv` para `004D6824` identifica:
- interface `Connection15`;
- membro `Execute`;
- slot `00000040`;
- expressão do receptor `M(EBP-118h)`, correspondente ao local `var_118`;
- classe `frame_local`;
- status `local_this_vtable_match`.

O registro de `ADO_25_CALLS_PE_V2.csv` confirma o IID `00000515-0000-0010-8000-00AA006D2EA4`, interface `Connection15`, slot +40h, membro `Execute`, DISPID 6 e quatro parâmetros na typelib.

## Segunda ocorrência: 004B889D

O callsite `004B889D` em `tmrHora_Timer` apresenta a mesma estrutura: BSTR SQL empilhado, receptor local `var_F4) e chamada +40h. Os contratos ADO identificam o receptor como `Connection15.Execute` no slot +40h. O callgraph e o manifesto ADO concordam.

## Outros callsites corroborados no mesmo contrato

O manifesto ADO também identifica como `Connection15.Execute`:
- `004B94CE` em `tmrIniSorteio_Timer`;
- `004BF26A` em `Proc_15_22_4BE0F0`;
- `004D284F` em `Proc_15_40_4D1D50`;
- `004D6824` em `Proc_15_45_4D64C0);
- além de outros callsites enumerados em `ADO_25_RECEPTORES_V2.csv` e `ADO_25_CALLS_PE_V2.csv`.

## Reclassificação do caminho de escrita

Nos dois callsites principais:
- `004B889D`: o BSTR é construído a partir de `UPDATE Rodada_Config SET Dt_ProxTurno = ...`.
- `004D6824`: o BSTR é construído a partir do mesmo UPDATE, usando o campo `Dt_IniProxSorteio` serializado por fSQL.

Com a identificação de `Connection15.Execute`, a classificação passa de chamada indireta não identificada para **chamada ADO Execute estaticamente identificada com SQL UPDATE preparado**. Isso é mais forte do que mera concatenação, mas não confirma sucesso de HRESULT, commit, persistência ou efeito em banco.

## Contrato da typelib

`ADO_25_VTABLE_INTEGRAL.csv` confirma para `Connection15` o membro `Execute` no slot +40h, DISPID 6 e quatro parâmetros. `ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv` documenta a assinatura:
- `CommandText`
- `RecordsAffected`
- `Options`
- `ppiRset`

O catálogo indica `Options=-1) como default. O próprio artefato ressalva que o join com a typelib não constitui prova física completa de todos os argumentos; a associação do BSTR a `CommandText` é compatível com o callsite, mas a ordem/posição de todos os parâmetros e os out-parameters permanecem sujeitos à auditoria ABI específica.

## Matriz de confiança

| Afirmação | Status |
|---|---|
| Slot +40h é `Connection15.Execute` para os callsites listados | Confirmado por receptor/slot/IID e typelib |
| Receptor local de 004D6824 é `var_118` | Confirmado pela sequência de registradores e expressão EBP do manifesto |
| BSTR SQL é passado à chamada Execute | Sustentado pela sequência de push do BSTR e callsite |
| Texto é UPDATE de `Rodada_Config.Dt_ProxTurno` | Confirmado no literal concatenado |
| Execute retornou sucesso em runtime | Não testado |
| Transação foi confirmada/persistida | Não testado |
| Banco de produção foi alterado | Não ocorreu nesta auditoria |

## Consequência para a auditoria

Os caminhos de `tmrHora_Timer` e `Proc_15_45_4D64C0` devem ser classificados como **POTENTIAL_ADO_WRITE_PATH / STATIC_EXECUTE_IDENTIFIED**, e não como escrita dinâmica confirmada. O projeto deve preservar a proibição de executar esses comandos durante a reconstrução.

## Próximas ações

1. Aplicar o mesmo cruzamento ADO aos demais callsites +40h do callgraph, sem generalizar a partir do slot isolado.
2. Confirmar por análise ABI a passagem de `CommandText`, `RecordsAffected`, `Options` e `ppiRset` em cada callsite relevante.
3. Inspecionar o fluxo HRESULT/RecordsAffected sem executar o método.
4. Atualizar o registro de efeitos SQL com distinção entre string preparada, chamada Execute estática e persistência dinâmica não observada.

## Salvaguardas

Somente leitura de exports, callgraph e contratos ADO/typelib. Nenhum binário, typelib ou COM foi carregado; nenhum SQL foi executado e nenhum banco foi acessado. Nenhum original foi alterado.
