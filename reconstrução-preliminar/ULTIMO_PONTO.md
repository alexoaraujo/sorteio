# ÚLTIMO PONTO — branch reconstruir

13/12/2026. Revisão P0.05–P0.07. Base analisada: 6185168990e8ca12802b39c0423b8bff8f62b6f3. Snapshot V6 histórico preservado.

- [Relatório IDispatch/DSX](evidencias/REVISAO_MSDERUN_IDISPATCH_DSX_20261213.md)
- [Validação estática](evidencias/VALIDACAO_MSDERUN_IDISPATCH_DSX_20261213.json)
- 7/7 destinos de 57212740 confirmados; GetIDsOfNames 57202900, Invoke 57202A92. 10 chamadas rel32 verificadas. Pesquisa de registros de 28h em base+64, contagem base+6C; IDs +10/+14, nome +0C.
- 34/34 IDs de comando e 19/19 de Recordset elegíveis ao ramo >=1000; 11/34 comandos e 32 sites previamente corroborados, 23 pendentes (11 com Recordset, 12 sem). Nenhum novo site certificado.
- Próximo: produtor da tabela em Load/Init e parser DSX; correlacionar registros reais, seguir 5720334A/57203627 e 57201465, resolver +6F8/+6FC. Depois ampliar sites DSX por def-use. Não executar SQL nem alterar originais.
- 1470 avaliações VB6 previstas; 0 executadas e 0 VAs certificadas. Corpos de negócio e T-SQL não recuperados por esta revisão.
