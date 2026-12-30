# AUD-706 — Semântica SQL de sorteio, cancelamento, prêmios e concorrência

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Fontes: work/full-schema-legacy-regressions-20261223, commit ca5f212fb0d9b95e4294bb74d9959f9de70c1786

## 1. Entrada e sequência

dbo.sp_SORTEIO calcula @BolaNum como COUNT(*) de BolasRodada para a rodada com Fl_Cancelada=0, acrescido de 1. A sequência deriva da contagem de bolas ativas, não de MAX(BolaNum)+1. A procedure lê StatusRodada da rodada e ramifica por @Cancelar=0 versus qualquer valor diferente de zero.

## 2. Inclusão de bola

Quando @Cancelar=0:
- atualiza Cartelas por join Cartelas.Cd_Cartela=IndiceBolas.Cd_Cartela e IndiceBolas.Num=@BolaSorteada;
- atualiza bitmap Sorteado com OR de Power(2, Pos-1);
- incrementa o contador de uma das três linhas, recalcula Qt_BolasLinhaProvavel e Qt_LinhasFechadas;
- insere BolasRodada com ID_Rodada, BolaNum calculado, BolaSorteada e Fl_Cancelada=0.

## 3. Cancelamento

Quando @Cancelar<>0:
- aplica XOR ao bitmap Sorteado;
- decrementa o contador da linha correspondente;
- recalcula Qt_BolasLinhaProvavel e Qt_LinhasFechadas;
- marca Fl_Cancelada=-1 na linha de BolasRodada correspondente à rodada e bola.

O ramo não exclui a linha de BolasRodada. Como @BolaNum é calculado antes do ramo pela contagem ativa, cancelamentos e chamadas concorrentes influenciam a sequência subsequente. Não presumir idempotência de cancelamento. R100 documenta erro de overflow tinyint em repetição de cancelamento no schema testado; não extrapolar para toda instalação sem conferir triggers/schema.

## 4. Avaliação de ganhadores e outputs

Após inclusão ou cancelamento, sp_SORTEIO chama sp_SORTEIO_Ganhadores passando ID_Rodada, @BolaNum e quatro outputs. A procedure filha:
- consulta StatusRodada e Qt_BolaMaxima;
- avalia prêmio Bingo quando StatusRodada=11 e Linha quando StatusRodada=10;
- grava ganhadores em GanhadoresRodada e atualiza Qt_BolasBingo/Qt_BolasLinha quando há vencedor;
- para Bingo, pode também registrar acumulado quando @BolaNum<=@Qt_BolaMaxima e zera Vl_Acumulado com UPDATE sem filtro WHERE;
- se um prêmio foi atingido, procura próxima jogada com Fl_Jogou=0 e Cd_Jogada<>255, ordenada por Ordem; se não houver, define FimRodada=-1, Cd_Jogada=255 e StatusRodada=255; se houver, atualiza StatusRodada para a próxima jogada;
- marca a jogada escolhida como Fl_Jogou=-1.

Os fallbacks de outputs estão registrados em AUD-704. O comportamento de Linha/Bingo não deve ser reimplementado nos adapters: a camada atual delega a regra ao SQL.

## 5. Concorrência e atomicidade

Os corpos versionados não mostram BEGIN TRAN/COMMIT explícitos nem serialização por chave de rodada. R99/R100 documentam reprodução de corrida em duas sessões na cópia descartável: duas chamadas simultâneas para bolas distintas produziram o mesmo BolaNum=1 em linhas ativas diferentes. Essa evidência é específica da combinação procedure/schema testada; não prova que toda implantação tenha o mesmo conjunto de triggers, índices ou isolamento.

Não introduzir lock, índice único, transação externa ou mudança de algoritmo no adapter sem decisão explícita de contrato. A correção de concorrência pode alterar comportamento legado e requer plano separado.

## 6. Efeito sobre a reconstrução

- C# e Python permanecem adapters de chamada; não duplicar cálculo de BolaNum, bitmap, contadores, vencedores, prêmios ou transição de status.
- Manter @Cancelar como SQL INT, não converter para bool sem prova de domínio de entrada.
- Manter @FimRodada SQL SMALLINT e conversão não-zero para bool na fronteira de domínio.
- Os testes offline verificam apenas mapeamento de parâmetros/outputs, não a semântica SQL ou concorrência.
- A proveniência dos corpos de procedures contra a origem dbBingo_Origem_2004 permanece aberta, conforme AUD-702.

## Fontes

- sp_SORTEIO: blob af78b61a4615bdac3428502ca7d1c13f6d5cc490.
- sp_SORTEIO_Ganhadores: blob b6dab9661aa2141b6ab7c4e8f392bbde166bb8e8.
- R99: decompiler/11_SQL/RECOVERY_R99_FULL_SCHEMA_LEGACY_REGRESSION_CONTRACTS.md.
- R100: decompiler/11_SQL/RECOVERY_R100_FULL_SCHEMA_SQLSERVER2022_CONCURRENCY_SMOKE.md.

Análise estática das fontes versionadas e leitura dos relatórios de testes existentes. Nenhum banco acessado ou modificado nesta etapa; nenhum binário/OCX/ActiveX executado.
