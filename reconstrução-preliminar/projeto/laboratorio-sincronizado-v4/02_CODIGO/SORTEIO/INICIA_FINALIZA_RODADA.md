# Fluxo de inicialização e finalização da rodada

Esta nota consolida os recortes recuperados dos procedimentos `Form_Load` (004B4F50), `IniciaRodada` (004BA3C0) e `FinalizarRodada` (004D1D50). É reconstrução parcial, não equivalência integral.

## Form_Load — 004B4F50

1. Chama `ConfiguraFormSQL` (004B4FE0).
2. Inicializa flags do formulário: +34 e +3A recebem -1; +36, +38, +6C e +74 recebem zero (escritas de Integer).
3. Lê `VBGlobal.get_App` (+14), depois `App.Major` (+B8), `App.Minor` (+C0) e `App.Revision` (+C8). Os valores são usados no restante do fluxo de inicialização; a comparação completa de versão não foi traduzida.
4. Cria três Commands e nove parâmetros. A matriz com tipos, direção, tamanho, Variant inicial e VAs está em [FORM_LOAD_PARAMETROS.csv](../../03_CONTRATOS/FORM_LOAD_PARAMETROS.csv):
   - +B4: `INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)`, um parâmetro ID_Rodada.
   - +A8: `sp_Creditos`, seis parâmetros.
   - +A4: `UPDATE Rodadas SET Dt_IniSorteio = ? WHERE ID_Rodada = ?`, dois parâmetros.
5. O Command +B4 é reutilizado em FinalizarRodada para enfileirar a rodada para o fluxo de email.

As chamadas aos slots +50 e +54 da IID `0104BAD2-9AB4-4207-9093-899F473E8B02` permanecem sem TypeLib identificada. Não as rotular como DataEnvironment ou conexão ADO sem resolver o GUID.

## IniciaRodada — 004BA3C0

1. Limpa +34 e copia os dados da programação para o estado do formulário: ID_Programacao em +5C, Cd_Rodada em +64, Dt_IniSorteio em +44 e a cópia da data em +4C.
2. O argumento Integer `arg_C` controla um desvio: se não zero, pula a criação de uma nova rodada. Se zero, consulta o slot +7C0; somente quando o retorno é verdadeiro chama `sp_NovaRodada` (004A11E0). O significado de negócio do slot +7C0 ainda não está resolvido.
3. Depois, marca +36 e chama `rsInfoRodadaAtual` (004AC310) para recuperar a rodada atual.
4. Copia ID_Rodada para +70, Dt_IniRodada para +3C, Cd_Rodada para +74 e TipoRodada para +78. O contador +9C é zerado no fluxo subsequente.
5. No ramo sem registro/erro, restaura +3A=-1 e zera +36, +38 e +6C antes de sair do caminho de inicialização.

O gate de chamada a `sp_NovaRodada` está isolado em `basEstadoFormularioRecuperado.bas` (`DeveChamarSpNovaRodada`). A função não chama o banco.

## FinalizarRodada — 004D1D50

1. Atualiza a mensagem de finalização, desabilita o timer de sorteio e chama o binder `sp_FinalizaRodada` (004D1F3F).
2. Abre um Recordset de ganhadores com dados de jogador e de configuração de email. A sequência inclui Recordset.Open (+A0), EOF (+50), Fields (+54), Fields.Item (+28), Field.Value (+34), MoveNext (+90) e Close (+80).
3. Para cada ganhador, lê `Vl_Premio` e `Cd_Jogador`, formata o prêmio com `#0.00`, troca o separador decimal local por ponto e executa:
   `UPDATE Jogador SET Premios = Premios + <valor> WHERE Cd_Jogador = <código>`.
   O Execute ocorre em 004D284F. A atualização é feita registro a registro; não há evidência suficiente para afirmar transação atômica ou idempotência.
4. Depois do loop, avalia uma chamada tardia no membro +3AC (DISPID 0x2F). Se o retorno não for zero, reutiliza o Command +B4 criado no Form_Load, atribui `Parameters("ID_Rodada").Value` e executa o INSERT em `Rodada_EmailGanhador` (004D2A01–004D2C0B). O tipo/nome do membro +3AC ainda não foi identificado; portanto, a condição de fila de email permanece sem rótulo funcional.
5. Zera +36 e +38 em 004D2C78 e 004D2C88.

O código isolado de montagem do UPDATE e o contrato da fila estão em [basFinalizaRodadaClienteRecuperado.bas](basFinalizaRodadaClienteRecuperado.bas). Ele não executa SQL. O binder de stored procedure está em [basFinalizaRodadaRecuperado.bas](../ADO/basFinalizaRodadaRecuperado.bas).

## Evidências e limites

- [COM_VTABLE_CALLS_FORM_FLOW.csv](../../03_CONTRATOS/COM_VTABLE_CALLS_FORM_FLOW.csv): 129 chamadas COM resolvidas nos três procedimentos; duas chamadas à IID 0104BAD2… ainda sem método.
- [COM_VTABLE_SLOTS.md](COM_VTABLE_SLOTS.md): método por IID/slot, incluindo os timers e o ADO.
- [ADO_BYREF_COPYBACK.csv](../../03_CONTRATOS/ADO_BYREF_COPYBACK.csv): sete copybacks de saída.
- O corpo T-SQL de `sp_FinalizaRodada`, `sp_NovaRodada` e `sp_Creditos` não foi recuperado. O código do serviço de email também não foi recuperado.
- Os módulos VB6 são adaptadores isolados; não foram integrados ao `Project.vbp`, compilados ou executados contra o banco.


## Refinamento da revisão de agenda

O receptor da IID 0104BAD2... nos dois slots +50/+54 é o próprio Me; o primeiro lê BSTR, o segundo grava o texto acrescido de " (Major.Minor.Revision)". Caption é candidato forte, não método de TypeLib comprovado. O receptor +3AC / DISPID 0x2F é candidato ao chkEnviarEmail (único SSCheck no designer), ainda sem confirmação binária do accessor. Ver [evidências](REVISAO_AGENDA_CONSULTAS.md).


## Validação de contratos e interface Sheridan

[614 funções](../../03_CONTRATOS/SHERIDAN_TYPELIB_MEMBROS.csv) e [247 propriedades](../../03_CONTRATOS/SHERIDAN_DATAWIDGETS_VARIAVEIS.csv) recuperadas das TypeLibs; ISSCheck.Value=0x2F e _DSSDBCombo.Text/Value/Bookmark/DataSourceList confirmados no catálogo. A ligação dos accessors +3AC/+3A0 aos controles específicos continua candidata. [Suíte](../../06_EQUIVALENCIA/basEquivFluxoFormulario.bas) prepara 11 verificações dos contratos Form_Load e recortes IniciaRodada/FinalizarRodada; ainda não executadas. Corpos completos pendentes.
