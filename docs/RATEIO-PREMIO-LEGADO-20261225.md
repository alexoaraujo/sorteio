# Precisão e rateio de premiações — auditoria legada (2026-12-25)

## Evidência de esquema e dados
Consulta read-only em `dbBingo_Origem_2004`:
- `Rodadas.Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo` e `GanhadoresRodada.Vl_Premio` são SQL `money` (19,4).
- 358.721 linhas em `GanhadoresRodada`.
- 103.476 valores de `Vl_Premio` têm fração menor que um centavo.
- `Fl_Cancelada` estava NULL em todas as linhas de ganhadores consultadas.
- Distribuição de `Cd_Jogada`: 10=177.193; 11=180.676; 12=2; 90=30; 91=820.
- Código 91 aparece em 820 linhas de 817 rodadas; nenhuma procedure/trigger SQL encontrada contém simultaneamente referência a `GanhadoresRodada` e o literal 91. Origem não identificada.
- `Rodada_Jogadas` contém ações 10, 11 e 255; 484.623 grupos por rodada/Ordem, sem duplicidade dentro da rodada. Existem 507 ações com `Fl_Jogou=0`.
- `Rodadas.StatusRodada` observados: 0, 1, 10, 11, 254 e 255. Estado 254 aparece com `Fl_Interrompida=-1` e 0; não é sinônimo universal de interrompida.

## Semântica de divisão confirmada
- 1.0000 / 3 = 0.3333; três cotas somam 0.9999.
- 2.0000 / 3 = 0.6666; 1.0000 / 6 = 0.1666; 1.0000 / 7 = 0.1428.
- O resíduo não é redistribuído na procedure legada. A reconstrução deve preservar a precisão de quatro casas e truncar a cota, salvo decisão explícita de negócio.

## Código 12 e 91
- `tr_CompraMeta` cria `Cd_Jogada=12` ao transitar de `StatusRodada=11` para estado diferente de 254 quando `Qt_BolasBingo <= Qt_BolaMaxima`; replica ganhadores da jogada 11 usando `Rodada_Config.Vl_Acumulado`.
- `sp_RestartaVendaRodada` retorna status para 1, limpa `Fl_Interrompida` e reabre ações 10 e 12.
- Código 91 permanece sem origem identificada; não atribuir significado sem rastrear cliente VB6, dados externos ou SQL dinâmico.
- 90 é inserido explicitamente como acumulado; 90 e 91 não aparecem como ações de `Rodada_Jogadas` na amostra.

## Helper isolado
- `prize_allocation.py` usa `Decimal` e trunca a cota para quatro casas (`ROUND_DOWN`, em direção a zero), sem redistribuir o resto.
- `legacy_money_share` rejeita divisor zero/negativo; `legacy_money_split` expõe a sobra não distribuída.
- `test_prize_allocation.py`: 7/7 testes aprovados.
- Sem integração com ledger, pagamento ou PIX; liquidação em centavos fica para a fase final.

## Segurança
Consultas read-only; nenhuma escrita nos bancos originais e nenhum executável legado alterado.

## Confirmação adicional de truncamento e busca no cliente
- SQL Server também confirmou divisão negativa em direção a zero: -1.0000/3 = -0.3333 e -2.0000/3 = -0.6666.
- Busca no `frmSorteioRandomico.frm` encontrou consulta de leitura que seleciona `Gan.Cd_Jogada` e `Gan.Vl_Premio` por rodada; não encontrou atribuição explícita do código 91 no trecho pesquisado. A origem do código 91 continua aberta.
