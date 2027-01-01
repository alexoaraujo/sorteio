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
