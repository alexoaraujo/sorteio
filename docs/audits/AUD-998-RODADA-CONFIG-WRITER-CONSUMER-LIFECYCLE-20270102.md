# AUD-998 - ciclo de vida de Rodada_Config: escritores e consumidores

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Sorteio.exe SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Form disassembly SHA-256: efa515e52cfeac4d65ccfc10812bf3650ec432f497cbcd666b3852ce06b2e1a4
Stored-procedure snapshot: dbBingo_module_definitions_20261224 (2026-12-24)

## 1. Resultado

AUD-998 reconcilia a tela de configura??o, sete stored procedures, o DDL e as auditorias nativas AUD-996/AUD-997. Rodada_Config funciona como uma tabela de estado/configura??o global:
- a tela frmConfigGeralRodada altera 13 campos;
- sp_AtuInfoRodada_Config copia par?metros da pr?xima Programacao para a configura??o;
- sp_SORTEIO_Ganhadores zera o acumulado ap?s o pagamento do pr?mio de 15 bolas;
- Proc_15_35 sincroniza o acumulado da rodada para a configura??o apenas em TipoRodada 2/3 (AUD-997);
- sp_NovaRodada consome a configura??o para inserir uma nova linha em Rodadas;
- sp_AtuConfigRodadaEmVenda consome a configura??o para atualizar a rodada corrente, mas n?o grava Vl_Acumulado na linha existente.

A aplica??o assume uma ?nica linha em Rodada_Config, mas o DDL n?o declara PRIMARY KEY nem UNIQUE e n?o foi localizado um INSERT para criar essa linha nos arquivos examinados.

## 2. Escritor manual: frmConfigGeralRodada

Procedimento nativo: cmdAtualizar_UnknownEvent_9, VA inicial 0047BCB0 e final 0047D3E0. O contexto de erro usa o nome cmdAtualizar_Click.

A consulta ? montada por BSTRs nativos e atualiza, nesta ordem:

1. Vl_Cartela
2. Vl_Serie
3. Vl_Linha
4. Vl_Bingo
5. Vl_Acumulado
6. Vl_SuperBingo
7. Qt_BolaMaxima
8. TipoSerie
9. Qt_CartJogador
10. Fl_ValorPremioFixo
11. TipoRodada
12. Fl_HabilitarPreVenda
13. Dt_ProxTurno

Os seis campos monet?rios passam por seis chamadas rtcReplace, normalizando a representa??o decimal. Dt_ProxTurno tem dois caminhos: NULL ou string de data/hora formatada com dd/mm/yyyy e hh:mm:ss.

Template simb?lico:

~~~sql
UPDATE Rodada_Config SET
  Vl_Cartela = <Currency>, Vl_Serie = <Currency>,
  Vl_Linha = <Currency>, Vl_Bingo = <Currency>,
  Vl_Acumulado = <Currency>, Vl_SuperBingo = <Currency>,
  Qt_BolaMaxima = <Scalar>, TipoSerie = <Scalar>,
  Qt_CartJogador = <Scalar>, Fl_ValorPremioFixo = <Scalar>,
  TipoRodada = <Scalar>, Fl_HabilitarPreVenda = <Scalar>,
  Dt_ProxTurno = NULL | '<dd/mm/yyyy> <hh:mm:ss>'
~~~

N?o h? fragmento WHERE no m?todo. A consulta usa o BSTR global 004DC094 e ? entregue a um objeto global 004DC0FC por chamada no endere?o 0047CF81, offset de vtable 0x714. O objeto/classe (descriptor 004151B0) permanece sem identidade resolvida; esta auditoria n?o o confunde com ADO Connection15.Execute. O m?todo cont?m mensagem de confirma??o para alterar a configura??o durante a venda e caminho de sucesso, mas o contrato interno do wrapper ainda est? em aberto.

## 3. Escritor de programa??o: sp_AtuInfoRodada_Config

A procedure escolhe TOP 1 em Programacao onde Data >= @Dt, ordenando por Data. Se a linha auxiliar n?o for NULL, atualiza Rodada_Config sem WHERE:
- Vl_Cartela
- Vl_Serie
- Vl_Linha
- Vl_Bingo
- Qt_BolaMaxima
- Qt_CartJogador
- TipoRodada
- TipoSerie
- Fl_HabilitarPreVenda

N?o atualiza Vl_Acumulado, Vl_SuperBingo nem Fl_ValorPremioFixo. Portanto, a atualiza??o de programa??o renova os pisos de Linha/Bingo e par?metros de venda, mas preserva o acumulado.

## 4. Reset do acumulado: sp_SORTEIO_Ganhadores

Quando StatusRodada = 11 (BINGO), se existir cartela com Qt_BolasTotal = 15 e @BolaNum <= @Qt_BolaMaxima:
- calcula a parcela do acumulado a partir de Rodadas.Vl_Acumulado;
- insere ganhadores com Cd_Jogada = 90;
- executa UPDATE Rodada_Config SET Vl_Acumulado = 0.

O reset n?o tem WHERE e ocorre no ramo de pagamento do acumulado de 15 bolas. N?o ? um reset gen?rico para toda rodada.

## 5. Consumidores: cria??o e atualiza??o de Rodadas

### sp_NovaRodada

L? os par?metros de Rodada_Config sem TOP nem WHERE e insere uma nova linha em Rodadas, incluindo Vl_Acumulado. Para TipoRodada 0 (Teste) zera Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado e Qt_BolaMaxima. Para TipoRodada 1 (Especial) zera Vl_Cartela, Vl_Acumulado e Qt_BolaMaxima.

### sp_AtuConfigRodadaEmVenda

Tamb?m l? Rodada_Config sem TOP nem WHERE e atualiza a ?ltima linha de Rodadas. Atualiza Vl_Cartela, Vl_Linha, Vl_Bingo, Fl_ValorPremioFixo, Qt_CartJogador, TipoRodada e Qt_BolaMaxima.

A procedure declara e l? @Vl_Acumulado e aplica zero para TipoRodada 0/1, mas a lista SET do UPDATE Rodadas n?o cont?m Vl_Acumulado. Portanto, essa procedure n?o persiste o acumulado na linha existente.

## 6. Outros consumidores e escritores

- sp_CompraMeta e sp_EfetivaCompraCartelas leem Qt_CartJogador de Rodada_Config sem filtro.
- sp_InterrompeRodada define Fl_HabilitarPreVenda = 0 sem WHERE.
- AUD-996 demonstra que os oito builders leem A/AL, LI e BI de Rodada_Config.
- AUD-997 demonstra o escritor Proc_15_35: Rodadas.Vl_Acumulado -> Rodada_Config.Vl_Acumulado, condicionado a TipoRodada 2/3.
- A tela de configura??o pode definir manualmente Vl_Acumulado, inclusive para tipos que n?o passam pelo escritor condicional Proc_15_35.

## 7. Modelo de singleton e integridade

No snapshot DDL:
- Rodada_Config n?o tem PRIMARY KEY;
- Rodada_Config n?o tem UNIQUE;
- Vl_Acumulado, Vl_Linha e Vl_Bingo s?o nullable e sem DEFAULT;
- os escritores descobertos atualizam sem WHERE;
- sp_NovaRodada e sp_AtuConfigRodadaEmVenda leem a tabela sem TOP/WHERE;
- os consumidores de Qt_CartJogador tamb?m leem sem filtro.

Esses padr?es indicam uma invariante de aplica??o: deve existir uma ?nica linha de Rodada_Config. A invariante n?o ? imposta pelo esquema. Se houver v?rias linhas, updates sem WHERE alteram todas, enquanto SELECTs de atribui??o de vari?veis sem TOP/ORDER BY podem produzir valores n?o determin?sticos. Se n?o houver linha, updates afetam zero linhas e SELECTs deixam vari?veis sem valor.

Nenhum INSERT INTO Rodada_Config aparece nas sete procedures extra?das. A busca local sobre 34 branches remotas tamb?m n?o encontrou INSERT literal para essa tabela; a busca de SQLs do workspace n?o encontrou seed expl?cito. A cria??o inicial da linha continua sem evid?ncia: pode ser seed externo/manual, backup restaurado ou outro mecanismo n?o inclu?do no conjunto examinado.

## 8. Linhagem do acumulado

- Configura??o manual: frmConfigGeralRodada grava Vl_Acumulado.
- Nova rodada: sp_NovaRodada copia Rodada_Config.Vl_Acumulado para Rodadas.Vl_Acumulado, exceto tipos 0/1, que s?o zerados.
- Sincroniza??o: Proc_15_35 copia Rodadas.Vl_Acumulado para Rodada_Config.Vl_Acumulado somente para tipos 2/3.
- Pagamento do acumulado: sp_SORTEIO_Ganhadores zera Rodada_Config.Vl_Acumulado ap?s pagar o pr?mio de 15 bolas.
- Programa??o: sp_AtuInfoRodada_Config atualiza pisos e par?metros de venda, mas n?o altera Vl_Acumulado.

O ciclo ? compat?vel com um acumulado global persistido em Rodada_Config e propagado para Rodadas na cria??o. A sequ?ncia temporal exata entre o escritor Proc_15_35 e todos os builders n?o foi provada.

## 9. Proveni?ncia dos artefatos

- Fixture SQL: AUD-998-RODADA-CONFIG-STORED-PROCEDURE-REFERENCE-20270102.sql.
- Manifesto: AUD-998-RODADA-CONFIG-SOURCE-MANIFEST-20270102.json.
- O manifesto fixa os hashes dos sete m?dulos extra?dos do snapshot dbBingo_module_definitions_20261224 e o SHA do schema_Procedures_dbBingo.sql.
- Script: tools/vb6_rodada_config_writer_consumer_audit.py.
- Testes: tools/tests/test_vb6_rodada_config_writer_consumer_audit.py.
- Sa?da: AUD-998-RODADA-CONFIG-WRITER-CONSUMER-LIFECYCLE-20270102.json.

## 10. Limites

- As procedures s?o artefatos de snapshot 2026-12-24, n?o consulta ao banco em execu??o.
- O wrapper do formul?rio em 0047CF81 ainda n?o foi identificado.
- O n?mero real de linhas em Rodada_Config n?o foi consultado.
- O mecanismo de seed inicial da linha n?o foi encontrado.
- Nenhuma procedure foi executada, nenhum SQL foi executado e nenhum banco foi conectado.

## Errata de identidade do receiver (AUD-999)

A observacao na secao 2 que deixava sem identidade o objeto global `004DC0FC` / descriptor `004151B0` foi supersedida por AUD-999. O cruzamento do callsite `0047CF81` (slot `+0x714`, `AtuInfoRodada`) com `004ADA39` (slot `+0x2B0`, `Show`) identifica com alta confianca o objeto global como a instancia de `frmSorteioRandomico`. A atribuicao anterior a `Cartela15.ctrlCartela15` em AUD-243/AUD-894 e rebaixada como nao sustentada para esse global; a identidade do controle filho Bilhete e uma questao separada.

O call a `AtuInfoRodada` apos a montagem do UPDATE SQL-like nao e `Connection.Execute` e nao recebe o BSTR como argumento explicito. Portanto, ele comprova o refresh da instancia de formulario, nao a execucao/persistencia do UPDATE.

## Errata de execucao SQL e refresh do formulario (AUD-1000)

A consulta SQL do handler `cmdAtualizar_UnknownEvent_9` nao e executada pelo objeto global `004DC0FC` no slot `+0x714`. AUD-955/AUD-956 e AUD-1000 demonstram que o BSTR final e escrito no global `004DC094` por `__vbaStrMove` em `0047CB21`, usando o valor produzido por `__vbaStrVarMove` em `0047CB14` e passado a `ADODB.Connection.Execute` no callsite `0047CC08`, receiver global `004DC0A8`, slot `+0x40`. A chamada `0047CF81` no objeto global `004DC0FC` e o refresh `AtuInfoRodada` da instancia `frmSorteioRandomico`, posterior ao Execute. O UPDATE nao tem WHERE e afeta todas as linhas existentes; nao cria a linha singleton.
