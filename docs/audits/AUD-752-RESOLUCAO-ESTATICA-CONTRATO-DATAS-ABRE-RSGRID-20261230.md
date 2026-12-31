# AUD-752 — Resolução estática do contrato de datas de Abre_rsGrid — 2026-12-30

## Objetivo

Concluir o rastreamento estático iniciado em AUD-750/AUD-751: mapear os acessores usados por `cmdVisualizar` para nomes de controles, ordenar os dois argumentos Date e verificar como `Abre_rsGrid` os aplica ao texto SQL.

## Fontes e integridade

| Fonte | Blob SHA |
|---|---|
| `frmProgramacao.frm` | `42e535ab11414f132102f91edf6b1a81dade9f61` |
| `OBJECTINFO_CONTROLES_COMPLETO.csv` | `2cf9ff72a62d239b2d05789f531102617f755f49` |
| `DE_CALL_GRAPH.csv` | `259e40422a3645c7d35663a921bd3f8d8924d9dc` |
| `FORM_METHODLINKS_V4.csv` | `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4` |
| `REVISAO_CONTROLINFO_COMPLETO.md` | `dad24934e4bc53b7e36357fbf346fe93d8a7bc60` |

Os getters são derivados do catálogo ControlInfo e pareados com o tipo/nome do designer. A interpretação foi cruzada com os acessores presentes no bloco nativo de `cmdVisualizar`.

## 1. Resolução dos quatro acessores em cmdVisualizar

O bloco `cmdVisualizar_UnknownEvent_9` (`00496850`) usa os seguintes slots de getter:

| VA do accessor | Slot | Controle resolvido | Tipo no designer | Conversão posterior |
|---|---:|---|---|---|
| `0049694A` | `+34Ch` | `txtDataInicio` | `TDBDate6Ctl.TDBDate` | `DD/MM/YYYY` |
| `004969BE` | `+354h` | `txtHoraInicio` | `TDBTime6Ctl.TDBTime` | `HH:MM:SS` |
| `00496A32` | `+398h` | `txtDataFim` | `TDBDate6Ctl.TDBDate` | `DD/MM/YYYY` |
| `00496A93` | `+358h` | `txtHoraFim` | `TDBTime6Ctl.TDBTime` | `HH:MM:SS` |

O padrão do código é: obter o controle pelo accessor, ler o valor via chamada late-bound, formatar a data/hora e compor os dois instantes.

## 2. Formação dos argumentos

O código combina:

- `txtDataInicio` + `txtHoraInicio` → conversão Date/Double armazenada em `var_1A8`.
- `txtDataFim` + `txtHoraFim` → conversão Date/Double armazenada em `var_1B0`.

No callsite `00496B64`, empilha primeiro `var_1B0`, depois `var_1A8), e por último o receptor. Considerando o layout de chamada de método de instância observado no destino, o callee recebe:
- `arg_C` = primeiro argumento lógico = `var_1A8` (data/hora inicial).
- `arg_10` = segundo argumento lógico = `var_1B0` (data/hora final).

Essa ordem é corroborada pelo corpo de `Abre_rsGrid`, não apenas pela convenção presumida de empilhamento.

## 3. Aplicação dos parâmetros no destino 0049BB10

Em `Abre_rsGrid`:

1. `0049BD9F` lê `arg_C`, cria um Variant do tipo Date by-reference (`VT_BYREF | VT_DATE`) e compara com zero.
2. Se o primeiro argumento for zero, o fluxo monta `Select Top 0 * From Programacao` e segue para a chamada de configuração do recordset, sem construir o filtro de intervalo nesse ramo.
3. Caso contrário, `arg_C` é colocado no primeiro Variant de entrada de `004AE990`; o resultado é armazenado em `var_38`.
4. `0049BEE6` lê `arg_10` como Date by-reference, passa-o ao segundo Variant de `004AE990`; o resultado é armazenado em `var_48`.
5. O texto SQL é concatenado nesta ordem:
   - `Select * From Programacao `
   - `Where Data >= `
   - valor formatado em `var_38`
   - ` and `
   - `Data <= `
   - valor formatado em `var_48`
   - `Order By Data`
6. Em `0049BFF7`, o texto final é passado ao accessor `[eax+70h]` do objeto `var_1B8`. O nome semântico do membro/receptor não é atribuído aqui; a instrução confirma a chamada virtual com a string construída, não a execução dinâmica nem o efeito no banco.

## 4. Contrato estático refinado

| Elemento | Resultado | Confiança |
|---|---|---|
| Controle de data inicial | `txtDataInicio` | Alta: getter + designer + uso |
| Controle de hora inicial | `txtHoraInicio` | Alta: getter + designer + uso |
| Controle de data final | `txtDataFim` | Alta: getter + designer + uso |
| Controle de hora final | `txtHoraFim` | Alta: getter + designer + uso |
| Primeiro argumento lógico | Data/hora inicial | Alta: def-use + ramo Data >= |
| Segundo argumento lógico | Data/hora final | Alta: def-use + ramo Data <= |
| Destino nativo do slot +738h | `0049BB10` / `Abre_rsGrid` | Alta: callgraph + MethodLinks V4 |
| Nome COM do membro +738h | Não resolvido | Pendente |
| Receptor COM concreto | Não resolvido | Pendente |
| Execução do SELECT no runtime | Não comprovada | Pendente |

## 5. Implicações para os três chamadores

- `Form_Load` passa datas zero; o primeiro argumento zero conduz ao ramo `Select Top 0`.
- `cmdApagar` também passa datas zero no callsite +738h, embora o ramo de chamada seja condicionado por estado anterior.
- `cmdVisualizar` passa datas compostas a partir dos quatro controles de data/hora, permitindo o ramo filtrado por intervalo.

A função estática do contrato de dados pode ser descrita como intervalo inclusivo `Data >= início AND Data <= fim`, seguido de `Order By Data`. Isso descreve a string montada, não garante que a consulta tenha sido executada com sucesso nem que o resultado visual seja equivalente.

## Não afirmar

- Que o membro COM de slot +738h tem nome `Abre_rsGrid`; esse é o nome lógico do destino nativo MethodLinks.
- Que o accessor +70h é `Recordset.Open` ou outro método nomeado sem prova do IID/receptor.
- Que o SQL foi executado, que a conexão foi aberta, ou que o banco foi modificado.
- Que os eventos `Form_Load`, `cmdApagar` ou `cmdVisualizar` têm dispatch dinâmico comprovado.
- Que a equivalência de interface/ADO foi validada em runtime.

## Próximas ações

1. Resolver estaticamente o receptor `var_1B8` e o slot +70h, usando typelib/descriptor já extraídos, sem carregar COM.
2. Rastrear `004AE990` e verificar o contrato de formatação dos argumentos Date e as coerções Variant.
3. Correlacionar o ramo `Select Top 0` com o accessor +70h e os efeitos posteriores no recordset/grade.
4. Aplicar a mesma trilha de def-use aos outros procedimentos de formulário que chamam `Abre_rsGrid`.
5. Manter o nome de membro COM e o comportamento dinâmico em aberto até evidência independente.

## Salvaguardas

Somente leitura de exports, mapas, ControlInfo e CSVs. Nenhum binário, COM, typelib ou aplicação foi carregado/executado. Nenhum banco foi acessado e nenhum SQL foi executado. Nenhum original foi alterado.
