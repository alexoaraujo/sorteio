# DataEnvironment — revisão de nomes e rotas ADO independentes
Base: 158846b53da0b33546e39ab19f115216f148a162. PE original blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, 909312 bytes. A leitura é estática; nenhum binário, COM ou SQL foi executado.

## Varredura
- 23 comandos pendentes enumerados pelo CSV de cobertura; busca ASCII/UTF16 exata e referências absolutas de 32 bits na seção .text. Ocorrências em estruturas e substrings não provam chamadas. Em particular, nomes de recordsets ASCII de 11 pendentes estão em ControlInfo; são metadados, não execução.
- 36 chamadas por nome nos dez mapas, bytes conferidos diretamente no PE; 36 assinaturas FF15 no PE, inclusive candidatas não mapeadas. 0 com referência literal a 004DC064 nas 40 instruções anteriores dentro do mesmo bloco de mapa; essa janela não é análise de fluxo de dados nem prova de ausência. Cinco imports por nome pesquisados: 004010CC, 004011B8, 00401300, 0040132C, 0040133C. Não confundir com LateIdCall/CallLd.
- Quatro referências a nomes BSTR nos binders 004A11E0 e 004A4860, em 004A13CE/004A1B68 e 004A4A5A/004A5AB4. Nome literal não identifica receptor designer.

## Quatro rotas ADO distintas (não somar à cobertura DSX)
| DISPID | Binder | Evidência de diferença |
|---|---|---|
| 03F3 sp_NovaRodada | 004A11E0 | DSX RETURN_VALUE, Dt_IniRodada, Dt_IniSorteio; binder Cd_Rodada e Dt_IniSorteio, cache 004DC138+08. |
| 046F qryAtuStatusRodada | 004A9530 | SQL coincidente; DSX tipos 17/2/3 vs binder 16/3/3, cache +68. |
| 0478 qryVerStatusRodada | 004A7BA0 | DSX SELECT StatusRodada; binder inclui getDate() e Date ByRef, cache +58/+5C. |
| 057A sp_AtuInfoRodada_Config | 004A4860 | DSX RETURN_VALUE e Dt; binder Data, Id_Programacao, Cd_Rodada InputOutput, cache +3C. |

5 arestas rel32 verificadas byte a byte e destino recalculado. Contratos originais ADO: Command15 +30 CommandText put, +44 Execute, +4C Parameters get; Parameters +30 Item; _Parameter +28/+2C Value get/put. Esses offsets só valem para receptor identificado. Fontes: COMANDOS_ADO.csv, PARAMETROS_ADO.csv, ADO_CACHE_LAYOUT.csv, DSX_PARAMETROS_COMPLETO.csv, ADO_25_VTABLE_EXPANDIDA.csv.

## Limites e continuidade
32 sites/11 comandos corroborados; 23 pendentes, nenhum promovido. O scan não resolve aliases por ponteiro, nomes construídos em execução, wrappers externos ou slots do designer. Próxima prioridade: confirmar base envJogoBingo candidata +6F8/+6FC (0040F1A8/AC), identificar acessos por offset de objeto dos 11 recordsets pendentes e recuperar a origem dos receptores das chamadas por nome. Preservar original DSX/DSR/PE e VB6 funcional. Sem certificação.
