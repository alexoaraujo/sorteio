# Port Python do Sorteio

Pacote inicial de domínio, isolado da interface Qt e do banco real.

- Programação: regras de intervalo, avanço temporal e inconsistência parcialmente traduzidas. O modelo também preserva `fl_habilitar_venda_antecipada: bool | None` como projeção nullable de `rsAcompProgramacao`; não é campo confirmado do formulário de edição.
- Substituição: somente em memória; não executa SQL.

- Compatibilidade temporal: a comparação `DateDiff("s")` conta fronteiras de segundo; o sentinela `CDate("00:00:00")` é a data OLE zero (30/12/1899), não qualquer meia-noite. Os testes cobrem essas distinções; a equivalência completa do runtime VB6 ainda depende de bancada diferencial.
- Bolas: Fisher–Yates descendente recuperado estaticamente.
- RNG Python: não equivale ao runtime VB6 Rnd/Randomize.
- Validação 15..90: usa parser prefixal compatível com os casos relevantes de VB6 Val (decimal, sinal, expoente, &H e &O); requer ampliar a suíte diferencial antes de certificação total.
- Persistência, ciclo de rodada, finalização e UI Qt ainda não integrados.

Testes: instalar pytest e executar `python -m pytest python_qt/tests -q`.

Não conectar ao banco de produção. Corpos T-SQL de sp_SORTEIO e sp_FinalizaRodada permanecem pendentes. Preservar a autorização mensal original.

## Ciclo de rodada

`round_state.py` implementa transições em memória para início, retomada, pausa pendente, conclusão do ciclo, interrupção confirmada e finalização. O inicializador de rodada é injetado; não há persistência, timer ou integração COM/OCX. O modelo conserva os flags independentes recuperados do formulário. Ver testes em `tests/test_round_state.py`.

## Serviço de programação e preferências

- `programacao_service.py`: geração de instantes com limite final inclusivo; confirmação explícita para cartela zerada quando TipoRodada != 0; atualização com ordem DELETE inclusivo seguida de INSERTs individuais.
- `repositories.py`: repositório em memória para testes, não é adaptador SQL Server.
- `settings.py`: porta injetável das preferências BINGO/ProgDiaria, com defaults de Form_Load e gravação dos oito campos observados em Form_Unload.
- A atualização não declara transação: o trecho VB6 recuperado não comprova BEGIN/COMMIT/ROLLBACK.
- Falha entre DELETE e INSERT pode deixar atualização parcial; o adaptador real deverá documentar/decidir isso após validação de requisitos e banco.
- `test_programacao_service.py` inclui falha sintética no segundo INSERT: confirma que a exceção é propagada e que o serviço/fake não oferece rollback. Isso documenta o limite atual, não prova o comportamento transacional do SQL Server.

## Interface PySide6

Execute `python -m pip install -r python_qt/requirements-qt.txt` e depois `python -m python_qt.qt.app`. A janela permite configurar o período e gerar uma prévia local. O botão de atualização do banco permanece desabilitado até que o adaptador SQL e seus contratos sejam recuperados e testados.

## Coordenação protegida e contrato ADO

- `sorteio_domain.py` modela eventos e estados da rodada sem dependência de Qt ou SQL.
- `round_coordinator.py` exige autorização legítima via `AuthorizationPort` e horário do servidor via `ClockPort` antes de preparar uma rodada. As operações externas são serializadas por lock.
- `ports.py` define interfaces abstratas; não há implementação SQL Server.
- `ado_contracts.py` documenta a assinatura estática observada de `sp_SORTEIO` (3 Input, 4 Output). A particularidade `Fl_Cancelar` = `adInteger` com origem Variant Boolean é mantida sem coerção presumida.
- `qt_timer_adapter.py` oferece ciclo de vida controlado de QTimers. Callbacks devem despachar trabalho não bloqueante; nenhum timer executa SQL diretamente.

Os testes usam autorização e repositório fakes com dados sintéticos. O contrato ADO não prova o corpo da procedure, atomicidade, conversões do provider ou idempotência. Timeout após escrita continua sendo resultado potencialmente ambíguo; não fazer retry automático sem chave de idempotência do servidor.

## Inventário ampliado de comandos ADO

`ado_inventory.py` registra dezesseis binders ADO (doze parametrizados e quatro consultas sem parâmetros) com contexto, texto real do comando, tipo ADO e direção recuperados em `PARAMETROS_ADO.csv` e `ADO_AUXILIARES_PARAMETROS.csv`. Inclui as consultas parametrizadas `rsPausa` e `VerStatusRodada`, e os UPDATEs de Programacao e Rodadas como `adCmdText`, não stored procedures. O contexto VB6 `sp_CompraCartelas` executa o texto `sp_EfetivaCompraCartelas`. A assinatura de `sp_AtuInfoRodada_Config` preserva a direção `adParamInputOutput` observada nos três parâmetros; não deve ser normalizada para Input.

O inventário não contém os corpos T-SQL. As assinaturas são evidência do cliente ADO, não uma implementação de banco.

O mesmo inventário mantém a tabela `ADO_CALL_SITES` com VAs dos pontos `Command.Execute`, `Connection.Execute`, `Recordset.Open` e tratamento de erro quando recuperados. Esses endereços servem para rastreabilidade estática; não são endereços executáveis no port Python.

## Auditoria de consumo dos Recordsets

`ADO_RECORDSET_CONSUMER_AUDIT.md` registra o comportamento recuperado dos seis wrappers de consulta: conversão NULL para -1 em `VerStatusRodada`, clonagem de `rsPausa`, retornos em cache, requery e ausência de verificações EOF nos wrappers de data/status. O tratamento nos chamadores finais permanece parcialmente desconhecido; nenhum default foi inventado para campos NULL ou Recordsets vazios.


### Conversões de resultados ADO

`ado_results.py` isola a conversão observada em `VerStatusRodada`: SQL NULL vira o sentinela legado `-1`, enquanto inteiros são preservados. A função aceita apenas o shape `int | None` esperado do adaptador SQL; não pretende reproduzir todas as coerções de `CLng` do VB6. Testes sintéticos em `tests/test_ado_results.py` cobrem NULL, inteiros e rejeição de bool/float/string. O mesmo módulo distingue `EmptyRecordset` de `RecordsetRow` com campos individualmente nullable; campo ausente gera `KeyError`, sem ser confundido com SQL NULL. Esse modelo não define o que o consumidor deve fazer diante de EOF.


### Projeção de pausa ADO

`ado_results.pause_row_values` separa resultado vazio de linha presente para `rsPausa`. Em EOF retorna `None`; em linha presente preserva os valores brutos de `UsuPausa` e `Dt_Pausa`, inclusive SQL NULL. Não executa `CStr`/`CDate` e não decide a política de erro ou a mutação de argumentos ByRef; essas coerções permanecem pendentes da reconstrução integral de `RodadaEmPausa`.


### Projeção bruta da rodada de maior identificador

`ado_results.current_round_row_values` representa as nove colunas de `rsInfoRodadaAtual` sem coerção nem defaults. Um Recordset vazio resulta em `None`; NULLs individuais e tipos originais são preservados. A projeção não afirma que o maior `ID_Rodada` seja uma rodada ativa e não resolve a política do consumidor VB6. Testes sintéticos cobrem EOF, NULL e campo ausente.


## Controles ActiveX próprios

`ACTIVE_X_CONTROL_AUDIT.md` registra os contratos TypeLib e o comportamento visual estático recuperado de `ctrlCartela15.ocx` (Bilhete) e `ctrlPainel.ocx` (painel de 90 bolas). A camada Qt foi implementada em `qt/active_x_widgets.py` e composta em `qt/sorteio_controls.py`, com testes offscreen no CI. Isso valida o port visual estrutural em Linux, mas não substitui a comparação dinâmica com os OCXs originais em Windows x86; a auditoria separa comportamento visual de regras de premiação.


## Estado puro dos controles ActiveX

`active_x_state.py` fornece modelos sem dependências Qt/COM: `TicketState` preserva o vetor BSTR de quinze strings, decodifica os 15 bits e o limiar visual 4/5; `BallPanelState` mantém bolas marcadas, atual/anterior e reset. `qt/active_x_widgets.py` renderiza o Painel e o Bilhete com as geometrias recuperadas em twips e conversão pela DPI lógica; a paleta do Bilhete é injetada até a validação dos OLE_COLOR persistidos. Testes em `tests/test_active_x_state.py` e `tests/test_active_x_widgets.py`.


### Compatibilidade DateAdd("n")

O VB6 usa `DateAdd("n", Number, Date)` no avanço da programação. A especificação MS-VBAL determina que um `Number` não inteiro seja arredondado ao intervalo inteiro mais próximo; por isso `proximo_horario` não pode somar frações de minuto diretamente. O Python agora arredonda o intervalo antes de aplicar `timedelta`. Os casos de frações acima/abaixo de meio minuto têm testes; empate exato em meio intervalo permanece pendente de comparação diferencial com o runtime VB6. Fonte: https://learn.microsoft.com/en-us/openspecs/microsoft_general_purpose_programming_languages/ms-vbal/4fd0361f-289b-4395-9623-beae29e39ffc.


### Geometria recuperada dos ActiveX

`active_x_layout.py` mantém em twips as geometrias extraídas dos formulários-fonte: 90 células do Painel em grade 10×9 e 15 células do Bilhete em grade 5×3. `active_x_widgets.py` converte esses retângulos pela DPI lógica da janela e instancia os widgets PySide6. Os testes estáticos validam a geometria; o workflow Qt smoke instancia ambos offscreen. A paleta do Bilhete continua injetada e a equivalência de cores exige validação Windows.


### Máscara visual da cartela

A auditoria nativa confirmou que os bits 0..14 da máscara Integer correspondem, em ordem, aos 15 Labels 11..15, 21..25 e 31..35. Cada grupo de cinco é considerado armado quando contém pelo menos quatro bits ativos. `TicketState` agora expõe `selected_positions`, `armed_groups` e `armed_positions`; isso representa somente o estado visual recuperado, não uma regra de premiação. Testes cobrem a ordem dos bits, limiar 4/5 e máscara Integer assinada.


### Transições de destaque do painel

`BallPanelState` agora preserva o conjunto de bolas destacadas e diferencia a última bola das anteriores. `mark(n)` move o ponteiro de última bola e registra n; `unmark(n)` restaura apenas aquela célula sem mover o ponteiro; `reset()` limpa o conjunto e o ponteiro, mantendo os captions 01..90. Isso acompanha os caminhos True/False de `ctrlPainel.Bola` e `ZeraPainel`; as cores reais continuam configuráveis pela camada visual.


### Composição espacial do formulário de sorteio

`qt/sorteio_controls.py` posiciona Painel e Bilhete no host com as coordenadas externas recuperadas de `frmSorteioRandomico.frm` (8265×5775 twips). A conversão usa DPI lógica X/Y. A superfície oferece atualização explícita dos estados dos dois controles; não implementa persistência, temporizadores, autorização nem sequência de sorteio. O teste `tests/test_sorteio_controls_surface.py` valida dimensões e posições em 96 DPI, e o smoke Qt do CI instancia a superfície.


### Validação da fronteira de persistência do coordenador

`RoundCoordinator.start()` agora valida o identificador devolvido por `prepare_round()` antes de publicar `round_id` ou avançar a máquina de estados: somente `int` positivo (Boolean explicitamente rejeitado) é aceito. Falha no contrato coloca o fluxo em ERROR e não deixa ID inválido disponível para sorteios subsequentes. Testes cobrem ID zero e Boolean. A validação é local e não executa SQL.


O workflow `python-qt-tests.yml` agora instala pytest no job Qt e executa diretamente `test_active_x_widgets.py` e `test_sorteio_controls_surface.py` com `QT_QPA_PLATFORM=offscreen`. Assim, geometria, renderização de estado e composição são assertions automatizadas no CI, além do smoke de instanciação.

### Contrato estrito do resultado de sorteio

`RoundCoordinator.execute_draw()` exige que o repositório retorne uma instância de `DrawResult` e que `round_finished` seja Boolean estrito. Shape incorreto ou flag numérica leva a `ERROR` antes de qualquer finalização; falha de execução também leva a `ERROR` e não chama `finalize_round`. Os testes `test_repository_must_return_draw_result`, `test_draw_finished_flag_must_be_strict_boolean` e `test_draw_repository_failure_moves_to_error_without_finalization` cobrem esses limites. Isso valida a fronteira Python, não as coerções do provider ADO nem o comportamento da procedure.

### Invariantes de `DrawResult`

`DrawResult` agora valida seus campos na criação: `play_id` deve ser `None` ou inteiro positivo (Boolean não é aceito como inteiro); `players_to_complete` deve ser inteiro não negativo; `card_reference` deve ser texto ou `None`; `round_finished` deve ser Boolean estrito. Os testes cobrem valores negativos, Boolean disfarçado de inteiro, tipo inválido de referência e flag numérica, além do caso opcional válido. A validação impede que resultados estruturalmente inválidos atravessem a fronteira do domínio antes do coordenador.

### Validação de entrada antes da fronteira de infraestrutura

O coordenador constrói e valida `DrawCommand` antes de entrar no tratamento de falhas do repositório. Uma bola fora do domínio (1..90) é rejeitada sem chamar o repositório e sem mover uma rodada ativa para `ERROR`; falhas efetivas de execução do repositório continuam levando a `ERROR`. O teste `test_invalid_ball_is_rejected_without_poisoning_active_round` cobre essa separação. Isso é uma regra local do domínio e não altera o contrato ADO nem pressupõe o corpo de `sp_SORTEIO`.


### Publicação visual após confirmação do sorteio

`qt/sorteio_draw_controller.py` conecta o caso de uso do `RoundCoordinator` à superfície Qt sem acessar o repositório diretamente. O método `draw()` delega a execução ao coordenador, exige um `DrawResult` e só então marca a bola no painel. Exceções de validação, autorização ou infraestrutura são propagadas sem alteração visual. Isso fecha uma fronteira de apresentação testável, mas não liga timers, não implementa o algoritmo RNG e não substitui a confirmação ADO/SQL. O teste `tests/test_sorteio_draw_controller.py` verifica ordem de publicação, falha sem mutação e rejeição de retorno incompatível; foi incluído no job Qt offscreen.

Os testes do controlador também percorrem o `RoundCoordinator` real com relógio, autorização e repositório fakes: confirmam que o painel só marca a bola após o retorno bem-sucedido do caso de uso e permanece inalterado quando a operação ADO simulada falha. Esses testes são de integração em memória; não substituem SQL Server ou o provider ADO.
