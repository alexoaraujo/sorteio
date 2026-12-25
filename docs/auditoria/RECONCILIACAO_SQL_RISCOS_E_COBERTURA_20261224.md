# Reconciliação SQL e riscos adicionais — 2026-12-24

## Escopo e método

Leitura estática de scripts individuais, snapshots agregados, CSV ADO e export VB6. Nenhuma procedure foi executada nesta etapa; nenhum banco, executável ou trigger foi alterado.

## 1. Reconciliação dos snapshots

Foram lidos integralmente os corpos de `sp_SORTEIO`, `sp_SORTEIO_Ganhadores`, `sp_EfetivaCompraCartelas` e `sp_Creditos` nos scripts individuais. Os corpos de `sp_SORTEIO`, `sp_EfetivaCompraCartelas` e `sp_Creditos` foram comparados com os trechos correspondentes em `schema_dbBingo_2004.sql` e `schema_dbBingo.sql`: os textos dos corpos coincidem nos trechos completos lidos, incluindo assinaturas e instruções.

Os agregados continuam sendo snapshots distintos: 431.178 bytes/5.668 linhas para `schema_dbBingo_2004.sql`, contra 176.456 bytes/2.032 linhas para `schema_dbBingo.sql`. A ordem e o conjunto dos objetos seguintes divergem. Os scripts individuais exibem carimbo de script 16/12/2026 15:51:05; os agregados incluem carimbos de 15:31 e 15:34. Não foi calculado SHA-256 comparativo nesta etapa. Portanto, a conclusão é equivalência textual dos corpos lidos, não identidade byte a byte nem definição de uma origem canônica.

## 2. Contrato ADO de `sp_SORTEIO`

O CSV `SP_SORTEIO_ADO_PARAMETERS.csv` registra três Inputs e quatro Outputs:
- Inputs: `ID_Rodada` adInteger, `BolaSorteada` adUnsignedTinyInt, `Fl_Cancelar` adInteger.
- Outputs: `Cd_Jogada` adInteger, `Qt_JogadoresParaBater` adInteger, `Cartela` adVarChar(255), `FimRodada` adInteger.

O copyback x86 dos quatro Outputs está documentado. A lacuna relevante é `Fl_Cancelar`: o cliente cria o parâmetro como adInteger, mas o valor inicial é VT_BOOL; a procedure recebe `@Cancelar int`. A conversão real pelo provider ADO/SQL não foi reproduzida.

## 3. `sp_EfetivaCompraCartelas`: dois defeitos potenciais confirmados estaticamente

No ramo de venda normal com disponibilidade insuficiente, a procedure faz `@Qt = @Qt_Disponivel` e depois `@Qt_Faltante = @Qt - @Qt_Disponivel`, que resulta sempre em zero.

O ramo de pré-venda repete a mesma sequência após calcular a disponibilidade remanescente de 24.000 unidades; a subtração também resulta em zero.

Há ainda um loop de espera: `WHILE @StatusRodada = 0` consulta continuamente o status da rodada mais recente. Quando o tempo passa de um minuto, executa `CONTINUE`, que reinicia o loop e não encerra a espera. Não há `WAITFOR`, backoff ou `BREAK` no corpo lido. Se o status permanecer zero, pode ocorrer espera sem limite e consumo elevado de CPU.

Esses pontos são hipóteses de defeito funcional/performance confirmadas no código, mas ainda não foram reproduzidas em fixture. Não foram corrigidos; é preciso confirmar regras, triggers e consumidores de `Qt_Faltante` e testar em banco descartável.

## 4. `sp_Creditos`: transação e evidência do cliente

A procedure grava em `ContaCorrente`, opcionalmente em `Ocorrencias`, e atualiza `Jogador.Creditos`. Não há `BEGIN TRANSACTION`, `COMMIT` ou `ROLLBACK` explícitos no corpo. Isso não prova falta de atomicidade global: o chamador ADO, uma trigger ou uma transação externa pode fornecer o contexto.

Correção de proveniência: foi localizada a construção de um `ADODB.Command` com `CommandText="sp_Creditos"` no `Form_Load` de `frmSorteioRandomico.frm`, com seis parâmetros Input: `Cd_Jogador`, `Qt`, `Valor`, `ID`, `Obs`, `Cd_Usuario`. Há referências ao objeto global que recebe o Command. A execução efetiva e todos os call sites ainda não foram fechados; não afirmar uso runtime apenas pela criação do comando.

## 5. Cobertura e sincronização

Evidência histórica preservada:
- O teste de corrida reproduziu a duplicação de `BolaNum=1` em duas sessões no SQL Server 2022 descartável.
- Um wrapper de teste com transação externa e applock exclusivo por rodada serializou a procedure legada inalterada no SQL Server 2022 e no SQL Server 2008 R2 SP3, em cópias descartáveis.
- Em SQL Server 2008 R2 SP3, o writer legado com quatro triggers de sorteio produziu sequência 1/2 e atualizou contadores de cartão; testes rollback-only caracterizaram ramos protegidos separadamente.
- Sete triggers relacionados a sorteio/vendas/prêmios têm algum teste comportamental. `tr_SacaPremiacao TipoOperacao=1` permanece sem teste; 24 dos 31 triggers não têm cobertura comportamental.
- Seis triggers referenciam objetos externos de `dbVideoBingo`, exigindo fixture externa compatível.

O wrapper é somente candidato validado nos cenários isolados; não foi aplicado em produção. O conjunto completo de triggers ainda não foi validado integrado.

## Próximos gates

1. Calcular SHA-256 de cada arquivo e comparar automaticamente os corpos extraídos com os snapshots agregados, preservando metadados e proveniência.
2. Fechar os call sites de `sp_Creditos`, os comandos ADO e o contexto transacional.
3. Criar fixtures descartáveis para insuficiência de cartelas e status zero; medir `Qt_Faltante` e o loop de espera.
4. Cobrir `TipoOperacao=1`, os ramos restantes e os 24 triggers sem teste, incluindo dependências externas em bases descartáveis.
5. Revalidar wrapper + procedure + conjunto completo de triggers em cópia isolada antes de qualquer decisão de arquitetura.

## Estado desta continuidade

Nenhuma execução SQL foi realizada nesta etapa. Nenhum banco original, procedure, trigger, executável ou registro foi modificado. O PR #27 permanece draft; nenhuma mesclagem ou promoção foi realizada.
