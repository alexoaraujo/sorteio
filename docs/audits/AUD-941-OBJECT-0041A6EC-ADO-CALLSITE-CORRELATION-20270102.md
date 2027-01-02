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

| VA | Receiver | Slot | Interface/membro | Evidência |
|---|---|---:|---|---|
| 004CFE7B | ECX | 0x2C | Recordset15.ActiveConnection (put) | AUD-942/AUD-944 |
| 004CFED4 | EAX | 0xF0 | Recordset15.CursorLocation (put) | AUD-942/AUD-944 |
| 004CFF33 | EDX | 0x4C | Recordset15.CursorType (put) | AUD-942/AUD-944 |
| 004CFF8C | ECX | 0x5C | Recordset15.LockType (put) | AUD-942/AUD-944 |
| 004D0012 | EDX | 0x70 | Recordset15.Source (put) | AUD-942/AUD-944 |
| 004D0108 | EAX | 0xA0 | Recordset15.Open | AUD-731 exact VA + AUD-944 |
| 004D0196 | EDX | 0x2C | Recordset15.ActiveConnection (put) | AUD-942/AUD-944 |
| 004D01FA | EDX | 0x54 | Recordset15.Fields (get) | AUD-942/AUD-944 |
| 004D029A | EAX | 0x28 | Fields15.Item("StatusRodada") | AUD-942/AUD-945 |
| 004D02F7 | ECX | 0x34 | Field20.Value | AUD-942/AUD-945 |
| 004D059B | ECX | 0x1C | _ErrObject.Number | AUD-947 |
| 004D0605 | EDX | 0x44 | _ErrObject.Raise | AUD-947 |

**Reconciliação:** os 12/12 callsites estão agora classificados por interface e método (AUD-949): oito chamadas Recordset15, uma Fields15.Item, uma Field20.Value e duas chamadas do runtime VB6 _ErrObject. Somente Recordset15.Open possui join exato por VA no catálogo ADO de 113 linhas; as demais chamadas ADO são comprovadas por receiver def-use e slots TypeLib. Não restam callsites sem classificação.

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

AUD-942 confirma que oito calls usam o objeto construído em [EBP-0xE4] como receiver e argumento this. AUD-944 mapeia esses oito slots para Recordset15. AUD-945 segue os subobjetos: Fields.Item recebe a coleção em [EBP-0xD4] e Field.Value recebe o Field em [EBP-0xDC]. AUD-947 resolve os receivers Err em [EBP-0xD0] e [EBP-0xD8]. A integração AUD-949 fecha a classificação de todos os 12 callsites.

A nova ferramenta `tools/vb6_proc_15_37_ado_xref_audit.py` extrai as chamadas da rotina, cruza por VA com o CSV ADO e registra os não correspondentes. O teste sintético verifica os 12 callsites, a única correspondência exata, o slot e a classificação cautelosa do objeto.

## 5. Limitações e próximos passos

1. Recuperar os argumentos concretos de cada setter e validar os valores de CursorLocation, CursorType e LockType contra os valores enum do ADO.
2. Completar os ramos de erro e cleanup depois de _ErrObject.Raise.
3. Recuperar declarações originais de membros do formulário e separar campos confirmados de nomes semânticos inferidos.
4. Não houve execução do EXE nem conexão ao banco; as conclusões são estáticas e rastreáveis.

**Conclusão:** `0041A6EC` é o descritor de classe usado para construir `ADODB.Recordset`, resolvido por AUD-943. AUD-949 classifica todos os 12 callsites da rotina: oito Recordset15, Fields15.Item, Field20.Value, `_ErrObject.Number` e `_ErrObject.Raise`. O catálogo ADO histórico tem um join exato por VA; os outros métodos foram resolvidos por receiver def-use e TypeLib. A reutilização global do descritor (45 referências/21 procedimentos) produziu 37 joins ADO exatos.
