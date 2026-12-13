# Correlação ADO 2.5 expandida com PE
Base 336f335baad9f5969b7cbbea92a99a2df6b32893. ADO_25_METODOS_EXPANDIDOS.csv e ADO_25_ORIGINAL.json (MSADO15 2.50.4403.9). Nenhum binário executado.

## Herança
34 interfaces, 817 entradas com bases e herança. HREF local i*100; bases externas 1=IDispatch, 13=IUnknown, concordantes com início e tamanho dos slots. Excluídos eventos dispatch-only e coclasses. Vtables conferidas contra cbSizeVft, sem lacunas ou colisões. Não confundir aliases com comandos DSX.

## Correlação
98933 linhas dos dez mapas, 1622 chamadas IAT 004010A8, 1102 com IID ADO reconhecido. 1102 sites únicos com IID e slot compatíveis; 0 âncoras rejeitadas. Critério: push slot, push IID, JGE e call indireto precedente com mesmo slot; quatro instruções verificadas byte a byte no PE. Não prova def-use integral. 19 sites usam 6 registros ausentes do catálogo inicial de 145, sem afirmar sites inéditos no repositório.

- _ADO.Properties invkind=2: 4 sites
- Properties.Item invkind=2: 4 sites
- Property.Value invkind=4: 4 sites
- Recordset20.Clone invkind=1: 3 sites
- _Collection.Count invkind=2: 2 sites
- Fields.Append invkind=1: 2 sites

## Defaults
125 sites têm método com default explícito. A coluna defaults_catalogued é metadado, não prova de argumento omitido. Confrontar pilha e tipos; Connection15.Open em 0047B5A6 já corroborado anteriormente. Não substituir valor explícito por omitido.

## Continuidade
23 DSX pendentes, 11/34 e 32 sites anteriores preservados. Priorizar def-use dos receptores, argumentos efetivos/defaults, âncoras rejeitadas e helpers de eventos. Sem certificação VB6.

## Complemento — argumentos físicos
Três Clone (004918E8, 004A2F20, 004B8124) empilham LockType=-1 e ponteiro de saída; igualdade com default não prova omissão no fonte VB6. Fields.Append em 0049C95E e 0049CAA4 recebe VARIANT de 16 bytes com vt=10 (VT_ERROR), scode 80020004, portanto FieldValue omitido. Na segunda chamada, DefinedSize=0, Attrib=-1, Type=11 (adBoolean); valores de tamanho/atributo iguais ao default. Na primeira, tamanho/atributo/tipo são carregados de locais e não foram resolvidos neste recorte. Nove assinaturas e cinco sequências contíguas confirmadas no PE, sem execução. Ver ADO_25_ARGUMENTOS_FISICOS.csv e ADO_25_ARGUMENTOS_FISICOS_RAW.txt.
