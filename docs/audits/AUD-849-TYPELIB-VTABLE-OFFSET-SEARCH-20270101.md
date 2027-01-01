# AUD-849 — Busca do slot 0x2B8 no corpus TypeLib

## Resultado observado
O slot nativo de AUD-848 (`0x2B8`) foi pesquisado nos inventários gerados pelo pipeline:
- inventário TypeLib principal;
- inventário combinado TypeLib/COM;
- registros SLTG `vtblpos`.

Na execução AUD-846/AUD-848, os três arquivos somavam 7.344 registros e não continham correspondência exata para `0x2B8`. (O número é a soma dos registros dos arquivos; os corpora podem se sobrepor e não deve ser interpretado como interfaces distintas.)

## Conclusão
`NO_MATCH_IN_SCANNED_TYPELIB_CORPUS`. A ausência no corpus pesquisado não demonstra inexistência da interface; o executável pode usar uma interface de runtime não incluída, não extraída ou não descrita pelos TypeLibs disponíveis. Não é possível associar com segurança o slot ao nome `PrintForm` ou a um IID.

O código produz relatório JSON com contagem de linhas, arquivos examinados e eventuais correspondências, sem promover inferências negativas absolutas.


## Atualizacao apos AUD-871 (2027-01-01)

Apos a correcao do parser MSFT e a decodificacao da segunda TypeLib de `MSVBVM60.DLL`, a busca foi refeita com os mesmos tres corpora. O total passou de 7.344 para 7.715 registros examinados (+371 linhas da TypeLib MSVBVM60-2), mantendo **zero correspondencias exatas** para `0x2B8`. O workflow agora valida `total_rows_examined=7715`, `matching_row_count=0` e `NO_MATCH_IN_SCANNED_TYPELIB_CORPUS`.

A conclusao tecnica nao muda: a busca negativa cobre apenas as TypeLibs extraidas/parseadas e os registros SLTG presentes no pipeline; nao prova inexistencia de interfaces externas, de runtime ou nao documentadas. O recurso MSVBVM60-2 tambem continua sendo cruzado independentemente com `winedump`; a mudanca de estado de `unsupported` para `parsed_msft` nao removeu esse cross-check.
