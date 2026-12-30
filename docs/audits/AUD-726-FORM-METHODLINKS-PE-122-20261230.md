# AUD-726 — MethodLinks PE/COM em 10 formulários: 122 entradas VA

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fonte:** `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_METHODLINKS_V4.csv`  
**Blob SHA:** `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `de361a097096d43258b67e13443654a62b4a5e1f`

## 1. Resultado

O inventário V4 contém **122 entradas MethodLinks**, distribuídas por **10 formulários/objetos**:
- **104 `native_jmp`** com VA de destino;
- **18 thunks de acesso a campos** (`GetMem2/PutMem2`, `GetMem4/PutMem4`, `GetMem8/PutMem8`);
- 122 VAs distintos de `link_va` e 122 VAs distintos de `thunk_va`;
- 10 `objectinfo_va` distintos;
- 104 VAs de destino distintos, todos correspondentes a entradas dos 142 procedimentos inventariados.

A tabela enriquecida está em [AUD-726-FORM-METHODLINKS-VA-122.csv](./AUD-726-FORM-METHODLINKS-VA-122.csv). Ela preserva as colunas originais e acrescenta nome do procedimento no inventário, status da correspondência e pendência.

## 2. Distribuição por formulário

| Formulário/objeto | Entradas |
|---|---:|
| `frmSorteioRandomico` | 55 |
| `frmProgramacao` | 19 |
| `frmSelecConfig` | 13 |
| `frmConfigGeralRodada` | 12 |
| `frmVBGuard` | 7 |
| `frmDtIniSorteio` | 6 |
| `frmSenhaMes` | 5 |
| `envJogoBingo` | 2 |
| `frmImgBola` | 2 |
| `frmFundo` | 1 |

## 3. Tipos e base de evidência

| Tipo | Quantidade |
|---|---:|
| `native_jmp` | 104 |
| `GetMem2` | 7 |
| `PutMem2` | 7 |
| `GetMem4` | 1 |
| `PutMem4` | 1 |
| `GetMem8` | 1 |
| `PutMem8` | 1 |

| Base registrada na fonte | Quantidade | Status |
|---|---:|---|
| `anchored_base` | 62 | Base ancorada no inventário |
| `callsite_signature_correlated_base` | 31 | Correlação com assinatura/callsite |
| `pubvardesc_anchored_base` | 24 | Base ancorada por PubVarDesc |
| `candidate_base` | 5 | Candidata; confirmação adicional necessária |

A coluna `basis` foi preservada literalmente. Não se promove `candidate_base` a vínculo confirmado.

## 4. Validação dos destinos

Os 104 registros `native_jmp` foram cruzados com `PROCEDIMENTOS_A.csv` e `PROCEDIMENTOS_B.csv`:
- **104/104** `target_va` coincidem com uma entrada de procedimento conhecida;
- **47/104** `manifest_name` coincidem exatamente com o nome no inventário;
- **57/104** apresentam divergência de nome entre o manifesto MethodLinks e o procedimento recuperado.

As divergências são mantidas no CSV com `name_match_status=DIVERGENTE`. Exemplos incluem nomes de eventos como `cmdOK_Click` versus `cmdOK_UnknownEvent_9`, e nomes como `Abre_rsGrid` versus `Proc_10_16_49BB10`. Não se atribuiu nome original por inferência.

## 5. Campos VA preservados

Cada linha mantém, quando disponível:
- `objectinfo_va`: endereço do ObjectInfo;
- `link_va`: endereço do link;
- `thunk_va`: endereço da thunk;
- `target_va`: destino do salto nativo;
- `helper_thunk` e `iat`: helper/IAT do acesso a campo;
- `pubvardesc_va`: endereço PubVarDesc;
- `slot_candidate`, ordinal, offset, largura, direção de escrita, propriedade e tipo VB6.

Esses campos têm papéis diferentes; não devem ser tratados como se fossem todos entradas de função.

## 6. Pendências

1. Validar em PE os bytes de todas as 122 thunks/link stubs e reconciliar a sequência de slots com os mapas de vtable.
2. Confirmar a base dos cinco registros `candidate_base`.
3. Resolver os 57 nomes divergentes com evidência de typelib, FRM/FRX e callsite, sem renomear `UnknownEvent` especulativamente.
4. Confirmar ABI e layout dos 18 thunks de acesso a campo, incluindo helper, IAT, largura e semântica read/write.
5. Validar dispatch real e callbacks sem carregar ActiveX/OCX nem executar o programa.
6. Cruzar os 104 destinos com o callgraph PE; a correspondência de endereço não prova semântica do evento.

**Conclusão:** AUD-726 estende o mapeamento de slots de AUD-719 para 10 formulários e 122 MethodLinks. A identidade VA de todos os 104 destinos nativos está ligada a entradas conhecidas; a semântica dos 57 nomes divergentes e dos 18 acessos a campo permanece pendente.
