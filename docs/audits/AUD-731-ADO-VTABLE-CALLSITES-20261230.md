# AUD-731 — 113 callsites ADO por vtable com slot físico validado

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fonte:** `decompiler/15_SORTEIO_EXE/03_CONTRATOS/ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv`  
**Blob SHA:** `dd2b5bdd33df355b1062a0e0e71139b7c668bbb6`  
**PE maps:** grupos A e B  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `a8f9cb50190c956f8d044226b2f91a88afa1184e`

## 1. Resultado

Foram catalogados **113 callsites ADO distintos**:
- 20 no grupo PE A;
- 93 no grupo PE B;
- interfaces: 70 `Command15`, 24 `Recordset15`, 19 `Connection15`;
- métodos: 47 `CreateParameter`, 40 `Execute`, 26 `Open`.

Tabela integral: [AUD-731-ADO-VTABLE-CALLSITES-113.csv](./AUD-731-ADO-VTABLE-CALLSITES-113.csv).

## 2. Validação física da chamada e do slot

Cada callsite foi encontrado nos mapas PE A/B e confirmado como instrução `call` indireta `FF /2`. O displacement do operando foi decodificado de acordo com o formato da instrução (disp8 ou disp32 little-endian) e comparado com o slot declarado no contrato.

| Verificação | Resultado |
|---|---:|
| Call sites distintos | 113/113 |
| Mnemônico `call` | 113/113 |
| Opcode de grupo `FF /2` | 113/113 |
| Slot físico = slot do contrato | 113/113 |
| Dentro do intervalo do procedimento | 113/113 |

## 3. Distribuição por método e slot

| Método | Quantidade |
|---|---:|
| `CreateParameter` | 47 |
| `Execute` | 40 |
| `Open` | 26 |

| Slot | Quantidade |
|---|---:|
| `0x48` | 47 |
| `0x44` | 23 |
| `0xA0` | 24 |
| `0x40` | 17 |
| `0x50` | 2 |

## 4. O que ainda não está provado

A fonte preserva o status original `typelib_contract_join_not_physical_argument_proof`. A validação nova prova o callsite físico e o offset do slot; não prova:
- a ordem/representação física dos argumentos na stack ou registers;
- a correlação de todos os parâmetros formais com os argumentos efetivos;
- a semântica dos valores opcionais/defaults;
- o contrato do retorno/out parameters;
- a identidade do receiver em runtime.

Esses itens exigem análise da sequência de preparação de argumentos e do ABI, sem executar o programa ou invocar COM.

## 5. Não sobreposição e limites

Os 113 callsites não coincidem com as 502 linhas de AUD-727, as 306 de AUD-728 nem as 61 chamadas `me_slot` de AUD-729. São uma categoria adicional de chamadas indiretas ADO.

**Conclusão:** os 113 callsites ADO têm instrução `call FF /2`, slot físico, procedimento e contrato de interface correlacionados em 113/113. A prova física dos argumentos e a semântica runtime permanecem pendentes.
