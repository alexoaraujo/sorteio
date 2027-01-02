# AUD-941 — Identidade candidata de 0041A6EC e cruzamento dos 12 callsites de Proc_15_37_4CFD50

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Fonte nativa:** `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`  
**Blob SHA da fonte:** `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`  
**Fonte ADO:** `audit/dbbingo-origem-2004-20261215:decompiler/15_SORTEIO_EXE/03_CONTRATOS/ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv`  
**Blob SHA da fonte ADO:** `dd2b5bdd33df355b1062a0e0e71139b7c668bbb6`

## 1. Identidade do objeto associado a 0041A6EC

A rotina contém duas referências ao mesmo valor no primeiro argumento de `__vbaNew`:

- `loc_004CFDC6`: `call __vbaNew(0041A6ECh, ...)`
- `loc_004CFDE9`: `Set var_E4 = __vbaNew(0041A6ECh, ...)`

O valor é, portanto, tratado como **referência a descritor de classe VB6 usado por `__vbaNew`**, e não como IID, CLSID ou endereço de objeto COM já identificado. A rotina também contém a consulta `Select StatusRodada From Rodadas Where ID_Rodada =` e um callsite exato de `Recordset15.Open` em `004D0108`, com slot físico `0xA0`. Em conjunto, esses fatos tornam **ADODB.Recordset uma hipótese forte para o objeto criado/consumido**, mas ainda não comprovam o mapeamento do descritor `0041A6EC` para a coclasse nem a proveniência do registrador receiver. A auditoria preserva explicitamente esse limite.

## 2. Os 12 callsites indiretos

Foram extraídos 12 instruções `Unknown_VTable_Call` da rotina. O cruzamento com o inventário ADO AUD-731 foi feito por endereço de callsite, e não apenas por igualdade de slot.

| VA | Receiver | Slot | Cruzamento ADO |
|---|---|---:|---|
| 004CFE7B | ECX | 0x2C | Sem correspondência exata no catálogo AUD-731 |
| 004CFED4 | EAX | 0xF0 | Sem correspondência exata |
| 004CFF33 | EDX | 0x4C | Sem correspondência exata |
| 004CFF8C | ECX | 0x5C | Sem correspondência exata |
| 004D0012 | EDX | 0x70 | Sem correspondência exata |
| 004D0108 | EAX | 0xA0 | **Recordset15.Open**, slot 0xA0 |
| 004D0196 | EDX | 0x2C | Sem correspondência exata |
| 004D01FA | EDX | 0x54 | Sem correspondência exata |
| 004D029A | EAX | 0x28 | Sem correspondência exata |
| 004D02F7 | ECX | 0x34 | Sem correspondência exata |
| 004D059B | ECX | 0x1C | Sem correspondência exata |
| 004D0605 | EDX | 0x44 | Sem correspondência exata |

**Resultado do join exato:** 1/12 callsites encontra correspondência na tabela de 113 chamadas ADO AUD-731. Os outros 11 são classificados apenas como não presentes nesse catálogo; isso não prova que sejam não-COM ou não-ADO. A coincidência do slot `0x44` em outros registros ADO não foi promovida a associação porque o VA não coincide.

## 3. Reutilização global do descritor

A varredura integral de `Sorteio_reconstruido_REV32_AQ.bas`, filtrada estritamente pelo argumento `0041A6EC` de `__vbaNew` (sem agregar os descritores `0041BBF4` e `0041C3E0`), encontrou **45 referências** distribuídas por **21 procedimentos**. Cruzando os callsites indiretos desses procedimentos por VA com o inventário ADO completo de 113 linhas, foram obtidas **37 correspondências exatas**. A primeira versão do agregador global somava indevidamente os três descritores; AUD-941 foi corrigida para manter cada classe em uma partição independente:

| Interface/método | Correspondências |
|---|---:|
| `Recordset15.Open` | 23 |
| `Connection15.Execute` | 10 |
| `Command15.CreateParameter` | 2 |
| `Connection15.Open` | 1 |
| `Command15.Execute` | 1 |
| **Total** | **37** |

A predominância de `Recordset15.Open` em procedimentos que instanciam pelo mesmo descritor reforça a hipótese `ADODB.Recordset`. Porém, os métodos de `Connection15` e `Command15` podem pertencer a receivers diferentes dentro das mesmas rotinas. O join por VA prova a classificação do callsite, não que o descritor `0041A6EC` seja a identidade de todos os receivers.

## 4. Def-use e proveniência

O listing decompilado associa o resultado de `__vbaNew` a `var_E4`, depois registra o valor em temporários de contexto antes das chamadas indiretas. Contudo, os receivers aparecem em registradores diferentes (ECX, EAX, EDX). Sem o listing nativo de instruções completas e uma análise def-use path-sensitive entre os pontos, não é seguro afirmar que todos os 12 receivers derivam do mesmo objeto `var_E4`.

A nova ferramenta `tools/vb6_proc_15_37_ado_xref_audit.py` extrai as chamadas da rotina, cruza por VA com o CSV ADO e registra os não correspondentes. O teste sintético verifica os 12 callsites, a única correspondência exata, o slot e a classificação cautelosa do objeto.

## 5. Limitações e próximos passos

1. Decodificar o descritor VB6 em `0041A6EC` a partir da seção de dados/metadata do executável e identificar sua tabela de classe/constructor.
2. Recuperar o disassembly nativo completo de `004CFD50–004D06FE` e fazer def-use/CFG dos receivers EAX/ECX/EDX.
3. Verificar se os demais 11 calls pertencem a interfaces ADO diferentes ou a helpers/runtime.
4. Correlacionar a sequência de criação e uso de `var_E4` com os objetos retornados pelos métodos ADO, sem assumir identidade por semelhança de slot.

**Conclusão:** `0041A6EC` é confirmado como argumento descritor de classe em `__vbaNew`; `ADODB.Recordset` é candidato forte, não confirmado. Dos 12 callsites da rotina-alvo, somente `004D0108` foi ligado por VA ao inventário ADO, como `Recordset15.Open`. A reutilização global do descritor (45 referências/21 procedimentos) produziu 37 joins ADO exatos, com predominância de `Recordset15.Open`.
