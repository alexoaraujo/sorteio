# AUD-766 — cmdProcessar: AddNew, Collect e Update no Recordset — 2026-12-30

## Objetivo

Seguir o ramo de `cmdProcessar_UnknownEvent_9` após `Recordset15.Filter` e `Recordset15.EOF`, identificando a criação e atualização de uma linha por meio do Recordset.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## Fluxo após o filtro

1. `00495356`: atribui `Recordset15.Filter` pelo slot +C0h.
2. `004953CC`: lê `Recordset15.EOF` pelo slot +50h.
3. `0049540D–00495416`: testa o Boolean retornado.
4. Quando EOF é verdadeiro, o fluxo continua pelo ramo que chama `Recordset15.AddNew` em `004954B8`.
5. Depois são executadas onze chamadas `Recordset15.Collect` property put no slot +100h.
6. `00496286`: chama `Recordset15.Update` pelo slot +ACh.
7. Em seguida, o procedimento atribui outro `Filter` em `004963CD` e `Sort` em `0049642F`.

O receptor dos métodos é `M(M(EBP+8h)+34h)`, o objeto Recordset guardado no campo `Me+34h` do formulário.

## Contrato ADO corroborado

| Membro | Slot | DISPID | Invocação | argc typelib |
|---|---:|---:|---|---:|
| EOF | `+50h` | `03EEh` | property_get | 1 |
| AddNew | `+78h` | `03F4h` | method | 2 |
| Collect (get) | `+FCh` | `-8` | property_get | 2 |
| Collect (put) | `+100h` | `-8` | property_put | 2 |
| Update | `+ACh` | `0401h` | method | 2 |
| Filter | `+C0h` | `0406h` | property_put | 1 |
| Sort | `+D4h` | `0407h` | property_put | 1 |

O número de argumentos é o declarado na typelib/vtable, incluindo ponteiros de saída em propriedades get.

## Campos atribuídos por Collect

O export contém onze literais de campo imediatamente antes dos respectivos setters Collect:

| Callsite Collect | Campo |
|---|---|
| `004957CD` | `data` |
| `004958BD` | `Vl_Cartela` |
| `004959BF` | `Vl_Serie` |
| `00495AC1` | `Vl_Linha` |
| `00495BC3` | `Vl_Bingo` |
| `00495CC5` | `Qt_BolaMaxima` |
| `00495DC7` | `TipoSerie` |
| `00495EC9` | `Qt_CartJogador` |
| `00495FCB` | `TipoRodada` |
| `004960C0` | `Fl_HabilitarPreVenda` |
| `004961A3` | `Situacao` |

Cada setter recebe um índice/nome de campo e um Variant de valor, conforme o contrato de `Collect` property put. Esta auditoria não promove os valores Variant a tipos VB6 exatos sem rastrear cada fonte e coerção.

## AddNew e Update: argumentos

- `AddNew` prepara dois Variants Missing (`VT_ERROR`, `DISP_E_PARAMNOTFOUND`) para os parâmetros opcionais `FieldList` e `Values`.
- `Update` prepara o mesmo par Missing para `Fields` e `Values`.
- A sequência é compatível com `AddNew()`, atribuições individuais via `Collect` e `Update()` para confirmar os valores no Recordset.

## Classificação de efeito

O caminho é um **POTENTIAL_RECORDSET_WRITE**: a listagem contém AddNew, onze atribuições Collect e Update no mesmo Recordset. Isso é evidência estática forte de tentativa de inclusão/atualização de registro. Não confirma que o cursor seja atualizável, que Update tenha retornado sucesso, que a transação tenha sido confirmada ou que dados tenham sido persistidos no banco.

A identidade da tabela física não é afirmada somente pelos nomes dos campos. O contexto do formulário e o filtro Data são compatíveis com programação, mas a origem efetiva do Recordset deve ser seguida até sua configuração.

## Próximas ações

1. Rastrear a origem de cada Variant usado pelos onze campos até controles/estado local.
2. Identificar a origem/conexão do Recordset em `Me+34h` e a fonte SQL que o abriu.
3. Verificar HRESULT e limpeza após AddNew/Collect/Update no fluxo estático.
4. Distinguir o ramo EOF verdadeiro (inclusão) do ramo EOF falso (registro já existente).
5. Atualizar a matriz de efeitos SQL sem executar comandos nem abrir ADO real.

## Salvaguardas

Nenhum AddNew, Collect ou Update foi executado. Nenhum SQL foi executado e nenhum banco foi acessado. Nenhum binário, COM ou typelib foi carregado.
