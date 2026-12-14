# ÚLTIMO PONTO — branch reconstruir

13/12/2026. Revisão P0.05–P0.07. Base analisada: 6185168990e8ca12802b39c0423b8bff8f62b6f3. Snapshot V6 histórico preservado.

- [Relatório IDispatch/DSX](evidencias/REVISAO_MSDERUN_IDISPATCH_DSX_20261213.md)
- [Validação estática](evidencias/VALIDACAO_MSDERUN_IDISPATCH_DSX_20261213.json)
- 7/7 destinos de 57212740 confirmados; GetIDsOfNames 57202900, Invoke 57202A92. 10 chamadas rel32 verificadas. Pesquisa de registros de 28h em base+64, contagem base+6C; IDs +10/+14, nome +0C.
- 34/34 IDs de comando e 19/19 de Recordset elegíveis ao ramo >=1000; 11/34 comandos e 32 sites previamente corroborados, 23 pendentes (11 com Recordset, 12 sem). Nenhum novo site certificado.
- Próximo: produtor da tabela em Load/Init e parser DSX; correlacionar registros reais, seguir 5720334A/57203627 e 57201465, resolver +6F8/+6FC. Depois ampliar sites DSX por def-use. Não executar SQL nem alterar originais.
- 1470 avaliações VB6 previstas; 0 executadas e 0 VAs certificadas. Corpos de negócio e T-SQL não recuperados por esta revisão.

## Revisão incremental P0 — runtime, 13/12/2026

- [Relatório](revisoes/P0-runtime-20261213/RELATORIO.md), [bytes/rel32](revisoes/P0-runtime-20261213/EVIDENCIAS_RUNTIME.json), [validação](revisoes/P0-runtime-20261213/VALIDACAO.json), [manifesto](revisoes/P0-runtime-20261213/MANIFESTO.json), [código de contratos](revisoes/P0-runtime-20261213/basRuntimeP0Contratos.bas), [reprodutor](revisoes/P0-runtime-20261213/analisar_runtime.py).
- Cinco corpos desmontados e slot 6602AE88+30h=660851EF; 16/16 CALL rel32 confirmados. 660D8351 constrói IErrorInfo; 6600E194 libera três BSTRs e zera 32 bytes. 23 DSX pendentes, dois slots MethodLinks candidatos. Zero novos sites DSX, zero VAs certificadas, 1470 avaliações VB6 previstas, 0 executadas.
- Próximo: fechar chamador indireto do slot 30h, receptor e cookie Advise, ISSColumn DISPID 10h (não offset 10h), def-use do IStream até Load/Init, casos residuais 6602105A/6E/84 e 6601B243, 11 recordsets/12 comandos DSX, base pública MethodLinks. Não promover equivalência sem evidência.

## Revisão P0 — DSX def-use e produtor IStream
- [Relatório](revisoes/P0-dsx-defuse-20261213/RELATORIO.md), [23 comandos](revisoes/P0-dsx-defuse-20261213/DSX_23_STATUS.csv), [evidências](revisoes/P0-dsx-defuse-20261213/EVIDENCIAS.json), [validação](revisoes/P0-dsx-defuse-20261213/VALIDACAO.json), [manifesto](revisoes/P0-dsx-defuse-20261213/MANIFESTO.json), [projeção BAS](revisoes/P0-dsx-defuse-20261213/basDsxDefUseP0.bas).
- 34/34 metadados DSX vs PE, 23/23 pendentes, 11/11 descritores, 32/32 sites prévios reconferidos. 0509/0513 SQL idêntico em rotas ADO independentes; nenhum novo site designer, 11/34 comandos, 23 pendentes.
- 3 CreateStreamOnHGlobal MSDERUN; 572052DD -> CopyTo 57205307 -> VT_UNKNOWN 57205319. Próximo: rastrear consumidor VT_UNKNOWN e slot +14h 57205676, ligar a Load/Init e tabela 28h. MethodLinks dois JMP confirmados, bases +6F8/+6FC candidatas. Manter outras prioridades P0. 1470 previstas / 0 executadas / 0 certificadas.


## Revisão P0 — delimitação do corpo proprietário de IStream
- [Relatório](revisoes/P0-istream-owner-20261213/RELATORIO.md), [evidências](revisoes/P0-istream-owner-20261213/EVIDENCIAS.json), [validação](revisoes/P0-istream-owner-20261213/VALIDACAO.json), [manifesto](revisoes/P0-istream-owner-20261213/MANIFESTO.json).
- Os três CreateStreamOnHGlobal (5720518D, 572052DD, 57205643) pertencem ao mesmo corpo iniciado em 57204EA7; nenhum prólogo 55 8B EC intermediário até 572056E7. Confirmados SetSize +18, GetHGlobalFromStream, CopyTo +1C, VT_UNKNOWN=13, Seek +14. Call 57205676 usa outro objeto/interface +14h, contrato desconhecido.
- Próximo: resolver this [EBP+08] e o contrato/IID do receptor 57205676, correlacionar com saída VT_UNKNOWN, seguir para Load/Init e produtor da tabela [base+64]/[base+6C]. Sem novos sites DSX; 23 pendentes. +6F8/+6FC candidatos. 1470 previstas/0 executadas/0 certificadas.

## Revisão P0 — Load/Init e produtor dos registros DSX
- [Relatório](revisoes/P0-msderun-load-init-20261213/RELATORIO.md), [evidências](revisoes/P0-msderun-load-init-20261213/EVIDENCIAS.json), [validação](revisoes/P0-msderun-load-init-20261213/VALIDACAO.json), [BAS](revisoes/P0-msderun-load-init-20261213/basMSDERunLoadInitP0.bas), [manifesto](revisoes/P0-msderun-load-init-20261213/MANIFESTO.json).
- CORREÇÃO: 572050CB helper, 57205376 Load e 572055CF Init são entradas distintas (SEH). Load -> base+34h helper; Init -> base+48h vtable 572126A0+14h -> 57204C4C. Magic/version coincidem com DSX/PE. Produtor base+64h e base+6Ch identificado; header 1+34, 35 registros previstos de 40 bytes (1400), sem execução.
- Próximo: 572030D7/5720306C, nome +0C, DISPIDs +10/+14, bloco +20; cruzar 34 comandos/19 Recordsets, rastrear caller VB6 de Load/Init, resolver 23 DSX e MethodLinks. Manter demais P0. 35/35 checks estáticos; 1470/0/0 VB6.

## Revisão P0 — parser de registros DSX
- [Relatório](revisoes/P0-dsx-record-parser-20261213/RELATORIO.md), [registros](revisoes/P0-dsx-record-parser-20261213/REGISTROS_DSX.csv), [parâmetros](revisoes/P0-dsx-record-parser-20261213/PARAMETROS_DSX.csv), [evidências](revisoes/P0-dsx-record-parser-20261213/EVIDENCIAS.json), [validação](revisoes/P0-dsx-record-parser-20261213/VALIDACAO.json), [BAS](revisoes/P0-dsx-record-parser-20261213/basDSXRecordParserP0.bas), [manifesto](revisoes/P0-dsx-record-parser-20261213/MANIFESTO.json).
- 572030D7/5720306C desmontados com objdump; 34 comandos, 79 parâmetros, 19 Recordsets; cursor 128h..3BFCh sem sobra; +0C/+10/+14/+20 do registro recuperados. 12/12 checks, 19 assinaturas. Correção documental da alegação objdump de P0-runtime anterior registrada no relatório.
- Próximo: 5720334A/57203627, metadata+30/+34/+3C, record+0/+4, receptor do EXE e 23 DSX, MethodLinks +6F8/+6FC. 1470/0/0, demais prioridades mantidas.
