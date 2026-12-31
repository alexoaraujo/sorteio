# AUD-784 — Rastreamento estático de argumentos e strings em cmdProcessar

Data: 2026-12-31  
Branch: `reconstruction/vb6-source-parser-20261230`  
Escopo: leitura do listing decompilado já versionado; sem execução, sem carregamento de DLL/OCX e sem ativação COM.

## Fonte inspecionada

- `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`
- Blob SHA: `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`
- Procedimento: `cmdProcessar_UnknownEvent_9`, endereço inicial `00494DD0`.
- Faixa de listing consultada: aproximadamente linhas 5.978–6.250 do arquivo.

## Achados textuais novos

1. Nos trechos próximos de `00494E79`, `00494EB8`, `00494F48` e `00494F87`, o listing mostra preparação de `var_C4 = &H41961C` e `var_CC = 8` em pontos do fluxo, seguida de chamadas rotuladas `SSCommand.DispID_A`. O endereço `0041961C` já foi independentemente identificado como BSTR `dd/mm/yyyy`; portanto, essa constante não é evidência de um nome de propriedade COM. A semântica exata dos argumentos físicos ainda precisa ser reconstruída.
2. Em `004950A5–004950C5`, o listing mostra `Set var_44 = Me`, `SSCommand.DispID_A` e comparação posterior com o literal `0000002Eh`. Esse literal coincide com o DISPID 0x2E de `_DSSDBCombo.Value` em AUD-781, mas o listing decompilado sozinho não prova que o argumento seja um DISPID passado ao helper, nem identifica com segurança o membro invocado.
3. Em `0049581B–00495852`, antes de outra chamada `SSCommand.DispID_A`, o código prepara a string `"Vl_Cartela"`. Padrão equivalente ocorre com `"Vl_Serie"`, `"Vl_Linha"`, `"Vl_Bingo"`, `"Qt_BolaMaxima"`, `"TipoSerie"`, `"Qt_CartJogador"` e `"TipoRodada"`.
4. Essas strings são seguidas por chamadas rotuladas `Unknown_VTable_Call[ecx+00000100h]` que participam do preenchimento de campos do Recordset. A posição e o uso textual sustentam a classificação dessas strings como nomes de campos/colunas usados no fluxo de persistência, não como nomes de propriedades dos controles.
5. Em `00496304`, a chamada `SSCommand.DispID_A` é seguida pela preparação de `var_C4 = var_30` e `var_CC = &H4007`, coerente com o fluxo de data/intervalo descrito em AUD-777. Não revela o nome do membro COM do controle `txtIntervalo`.

## Conclusão probatória

- O listing expõe strings de campos de persistência próximas a vários callsites; elas não devem ser promovidas a nomes de propriedades COM.
- O literal `0x2E` coincide numericamente com o DISPID de `Value` em `_DSSDBCombo`, mas essa coincidência não basta para vincular o callsite a `Value`.
- O rótulo `SSCommand.DispID_A` é uma representação do decompiler e não substitui a recuperação dos argumentos físicos no callsite nativo.
- Nenhum dos 15 callsites recebe nome de propriedade confirmado nesta auditoria.
- AUD-777 e AUD-782 permanecem válidas quanto ao estado “membro não confirmado”; não foram alteradas.

## Próximo passo técnico

Para cada endereço, recuperar no listing nativo/bytes do executável a sequência de preparação de argumentos da chamada indireta: ponteiro do receptor, nome ou DISPID, flags de invkind, parâmetros e endereço do helper. Correlacionar os valores com os registros TypeLib, considerando offsets e calling convention. Não inferir um membro a partir apenas de uma constante ou de sua proximidade textual no pseudocódigo.

## Salvaguardas

Nenhum EXE/DLL/OCX/TLB foi carregado ou executado. Nenhuma conexão de banco foi aberta. Nenhum dado de credencial foi consultado. Nenhum merge foi realizado.
