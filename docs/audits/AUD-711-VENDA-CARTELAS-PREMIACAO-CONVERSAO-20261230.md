# AUD-711 — Venda de cartelas, premiação e conversão de saldo

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Branch de evidências SQL: work/full-schema-legacy-regressions-20261223  
HEAD da branch de evidências consultado: ca5f212fb0d9b95e4294bb74d9959f9de70c1786  
HEAD da branch de registro antes da escrita: 692794bb85b1d086275890e790293540cb92b593

## 1. Escopo e proveniência

A branch autorizada de documentação não contém arquivos SQL nem trigger_test_coverage.json. Os corpos abaixo foram lidos na branch de evidências indicada, sem executá-los. O cabeçalho de cada trigger registra extração read-only de dbBingo_Origem_2004 em 2026-12-23 e SHA-256 original.

| Artefato | Blob SHA |
|---|---|
| tr_AtualizaVendidas.sql | 64413fd37c824ef3bec5d347801e3eedf4aa41c7 |
| tr_Premiacao.sql | 2f17cc08d1211d49b81c83b0c408ef4de632af5d |
| tr_SacaPremiacao.sql | 781bd4c466f74442391af6fa35cdad3a2341f138 |
| dbo.sp_Creditos.StoredProcedure.sql | 452573ab4192188736cb96e56f1cdc01f08c6fad |
| dbo.sp_BonusCompraConversao.StoredProcedure.sql | 11d207d05d86a658b040e25b6bc34ac0b5b3fcfe |
| run_sql2008r2_downstream_sales_prize_triggers_smoke.ps1 | cbd3c6771299a182ae7a493167af8bef5c4c1f19 |
| trigger_test_coverage.json | ad78ef0a4c079f832f2d1bef8fc168da0b4396fa |

## 2. Venda — tr_AtualizaVendidas

Trigger FOR INSERT em CartelasVendidas. Extrai de Inserted os escalares Chave, UltimoJogador, UltimaQtVendida e Fl_VendaAntecipada. Obtém a última cartela da linha anterior por Chave descendente, calcula faixa circular de cartelas de 1 a 24000 e atualiza Cartelas.Cd_Jogador. Depois grava UltimaCartela, insere Rodada_Jogadores, recalcula jogadores distintos e atualiza Rodadas.Qt_Jogadores, Qt_Cartelas, CartInicial e CartFinal.

A rodada é selecionada pela maior ID_Rodada existente, não por Inserted.ID_Rodada, embora a tabela de venda possua coluna ID_Rodada. Isso é uma dependência importante a validar no callsite e no fluxo de venda; não corrigir por inferência. A trigger usa variáveis escalares para Inserted, logo não há processamento demonstrado de inserções multi-row. O comentário do próprio corpo registra que falta validar compra acima da quantidade ainda disponível.

Se Fl_VendaAntecipada=0, debita @Qt de Jogador.Creditos e insere ContaCorrente com Cd_TipoMovimento=11, TipoMovimento='D', Qt_Cartela=-@Qt e Qt_CartelaMinRodada=1. Se venda antecipada, o débito é omitido porque, segundo o comentário histórico, já teria ocorrido anteriormente. O teste versionado cobre apenas venda normal de uma cartela, um jogador e uma rodada sintética; não cobre faixa circular, overflow de quantidade, venda antecipada ou múltiplos registros.

## 3. Premiação — tr_Premiacao

Trigger FOR INSERT em PremiosGanhos. Lê Vl_Premio e Cd_Jogador de Inserted, arredonda o prêmio com Round(valor, 2), converte para money e soma em Jogador.Premios. O teste histórico documenta 12,345 → 12,35 e soma do saldo. O corpo também usa variáveis escalares, sem lógica demonstrada para múltiplas linhas inseridas.

## 4. Saque e conversão — tr_SacaPremiacao

Trigger FOR INSERT em LogContaPremiacao. Inicializa @Fl_HabilitarBonusIR=0 e @Fl_DescontaIR=-1, lê um registro de Inserted, recupera Jogador.Premios e PremioLiquido. Se Vl_Solicitado supera o saldo, limita ao saldo; no ramo habilitado de desconto, calcula imposto de 30% e ajusta Valor líquido. Para @Valor > 0:

- TipoOperacao=1 (conversão em cartelas): calcula quantidade pela cotação Rodada_Config.Vl_Cartela (fallback 0,5), chama sp_Creditos com ID 3, marca o log como status 2, contém ramo condicional de bônus extra 30% (flag local inicializada em 0, portanto ramo não habilitado nesse corpo) e chama sp_BonusCompraConversao com tipo 1.
- TipoOperacao=4 (pagamento de débito): marca o log como status 2.
- Ambos os caminhos positivos atualizam Jogador.Premios e PremioLiquido subtraindo os valores calculados.

Se @Valor não for positivo, marca status 3 e usuário de baixa 9999. O teste anterior só exercitou TipoOperacao=4, reduzindo saldo de 12,35 para 2,35. O caminho de conversão TipoOperacao=1 não foi testado.

## 5. Procedures auxiliares

### sp_Creditos

Assinatura observada: (@Cd_Jogador int, @Qt int, @Valor float, @ID tinyint, @Obs varchar(255), @Cd_Usuario char(4)). O corpo implementa vários tipos de movimentação. Para a conversão, ID 3 insere ContaCorrente como Cd_TipoMovimento=3, descrição 'Conversão de Prêmio', movimento de crédito, e atualiza Jogador.Creditos += @Qt. Para ID 9, registra 'Bonificação por Conversão em Cartelas' com Cd_TipoMovimento=9 e também soma @Qt aos créditos. O valor monetário e quantidade de cartelas são parâmetros distintos.

### sp_BonusCompraConversao

Assinatura observada: (@Tipo tinyint, @Cd_Jogador int, @Valor money, @Cd_Usuario char(4)), com tipo 0 para compra e 1 para conversão. O corpo define flag local de bonificação como -1, procura Bonificacao ativa por tipo, janela de data e faixa de valor. Quando Bonus > 0, calcula quantidade de cartelas a partir de @Valor * @Bonificacao / 100 / 0.5 e chama sp_Creditos com ID 8 (compra) ou 9 (conversão). @Txt é declarado como varchar sem comprimento explícito; não normalizar esse detalhe nem assumir texto integral sem teste do engine/contrato.

## 6. Reconciliação VB6/ADO e limites

Em frmSorteioRandomico.frm recuperado, Form_Load (VA 004B4F50) prepara um comando ADO sp_Creditos no campo +0xA8, define CommandType=4 e CommandText e cria seis parâmetros nomeados; ver AUD-714 para VAs, tipos numéricos, direções e tamanhos. A ocorrência adicional em Proc_15_48_4D7D70 (VA 004D7D70) é, separadamente, um literal no vetor de descritores/propriedades. A preparação ADO de sp_Creditos não demonstra Execute, valores finais, callsite nem transação. Em contraste, o binder e dois callsites de sp_EfetivaCompraCartelas foram localizados; ver AUD-715. Não foi encontrada referência textual a sp_BonusCompraConversao no formulário examinado. Os nomes dos parâmetros SQL não provam o callsite efetivo.

## 7. Plano de validação pendente

1. Para sp_EfetivaCompraCartelas, os dois callsites VB6 (004BE95A e 004BF158) e o binder ADO (004A5D70) estão documentados em AUD-715; falta validar os handlers/valores completos e a equivalência do corpo SQL do snapshot com a origem.
2. Para sp_Creditos, localizar o Execute/callsite que consome o comando preparado no Form_Load e as atribuições finais dos seis parâmetros.
3. Identificar a cadeia que insere LogContaPremiacao e a chamada a sp_BonusCompraConversao, com executor COM/ADO, transação e valores/direções.
3. Validar tr_SacaPremiacao.TipoOperacao=1 em cópia descartável, incluindo cotação, limites, arredondamento e bônus ativo/inativo.
4. Testar inserções multi-row e limites da faixa circular somente em ambiente de teste isolado, sem tocar na origem.
5. Só então decidir se algum adapter C#/Python é justificável. Até lá, manter adapters sem operações de venda/conversão e sem lógica de negócio duplicada.

## 8. Integridade e execução

Esta etapa foi leitura estática de fontes versionadas e auditoria de proveniência. Não houve acesso a banco, execução de SQL/PowerShell, execução de binários VB6, carga de DLL/OCX/ActiveX, alteração de Registry, build ou teste. main e decompiler não foram modificadas. Nenhuma alteração funcional foi feita nos adapters.
