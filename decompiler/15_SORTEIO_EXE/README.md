# Sorteio.exe — desmontagem organizada por módulo e reconstrução incremental

Data: 2026-12-13. Branch de trabalho: decompiler. Binário original imutável: main/Sorteio/Sorteio.exe, blob Git 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, 909.312 bytes, SHA-256 registrado 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3. PE32 x86, ImageBase 0x00400000. .text RVA 0x1000, raw offset 0x1000, raw size 897024. O mapeamento VA-0x400000 vale para a seção .text deste arquivo, não genericamente para qualquer seção/PE.

## Status verificável

- 18 entradas do Project.vbp inventariadas; 15 com corpos nativos nos exports e três sem corpo (basCONST, basSORTEIO, Rotinas). A ausência de corpo nesses três arquivos não demonstra ausência de código no PE.
- 142 entradas de procedimento catalogadas, 98.933 endereços únicos dentro das faixas de seus procedimentos.
- 4.336 linhas de endereço fora da faixa do procedimento no export qryBINGO.bas foram excluídas da atribuição incorreta; os listings originais permanecem intactos.
- 394.579 bytes relidos e comparados, incluindo 142 registros de último endereço com somente um byte. 1.543 referências relativas E8/E9 relidas e verificadas.
- 98.933/98.933 registros e 1.543/1.543 referências concordam com o PE. Nenhuma divergência de byte na verificação após publicação.
- 16 contratos de acesso a dados; 27 parâmetros CreateParameter, com quatro copybacks de sp_SORTEIO e três de sp_AtuInfoRodada_Config identificados. Módulo/CSV comparados: concordância estática.
- Três módulos VB6 de referência novos: ADO offline, sequência/consumo sintético e formatação.
- Nenhum binário executado, nenhuma conexão SQL, nenhuma compilação VB6.

**Não confundir:** esta é uma cobertura integral do inventário dos 142 procedimentos exportados, com verificação dos bytes, não uma nova decodificação independente de toda a seção .text. Há dados, thunks e regiões não classificadas no PE. A extensão entre duas labels consecutivas (até 15 bytes) é uma faixa inferida, não o tamanho de instrução comprovado por decoder. Cada procedimento termina, para fins de índice, na próxima entrada conhecida; não é uma fronteira exata de função. Últimos endereços são marcados "?". Chamadas indiretas, IAT, callbacks e vtables requerem análise própria. A reconstrução dos corpos completos ainda não foi concluída.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| [00_INVENTARIO](00_INVENTARIO/) | MODULOS.csv, PROCEDIMENTOS_A.csv e PROCEDIMENTOS_B.csv: blob, nomes, endereços, linhas e contagens. Grupo A: 62 métodos; grupo B: 80. |
| [01_DESMONTAGEM](01_DESMONTAGEM/) | Dez PE_MAP_A/B com VA, hex, linha do listing, mnemônico exportado; dois XREF_REL32 com alvo calculado diretamente de E8/E9. |
| [02_CODIGO/ADO](02_CODIGO/ADO/) | basQryBingoContratos.bas, fonte novo com consulta offline dos comandos e parâmetros. |
| [02_CODIGO/SORTEIO](02_CODIGO/SORTEIO/) | basSequenciaSorteioRecuperada.bas, caminhos isolados de inicialização, troca e consumo da sequência; sem PRNG real ou ADO. |
| [02_CODIGO/ROTINAS](02_CODIGO/ROTINAS/) | basRotinasFormatacaoRecuperada.bas, caminhos normais de StrZero e padZero. |
| [03_CONTRATOS](03_CONTRATOS/) | COMANDOS_ADO.csv, PARAMETROS_ADO.csv. |
| [04_FERRAMENTAS](04_FERRAMENTAS/) | desmontar_pe.py, utilitário de reprodução com GNU objdump. |
| [05_TESTES](05_TESTES/) | Resultados das verificações dos mapas e contratos publicados. |

Os exports integrais com operandos e designers estão em [02_CODIGO_RECUPERADO](../02_CODIGO_RECUPERADO/); os mapas apontam para as linhas e blob SHA exatos ali. Não duplicar os dumps como se fossem fontes compiláveis. O Project.vbp original permanece intacto.

## Descobertas novas em qryBINGO

| VA | Comando real / contexto |
|---|---|
| 004A1DE0 | SELECT getDate() as Dt_Atual, Recordset.Open em 004A211A. |
| 004A25E0 | SELECT Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa ... WHERE ID_Rodada = ?; adInteger Input, Size 4, valor inicial Variant de arg_8. |
| 004A7190 | SELECT TOP 8 de Programacao com joins de descrição, Data > getDate() e Situacao <> 2; literal 2 verificado em 004A7401. |
| 004A7BA0 | SELECT StatusRodada por ID_Rodada e getDate() as Dt; adInteger Input, Size 4. |
| 004A8C20 | SELECT Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null; sem parâmetro observado. |
| 004AC310 | SELECT TOP 1 de Rodadas ORDER BY ID_Rodada DESC, com prêmios e tempos. |

O módulo também consolida os contratos corrigidos na revisão anterior, incluindo UPDATE Rodadas, UPDATE Programacao e sp_EfetivaCompraCartelas. Os slots +44 da matriz são candidatos, não todos identificados como Execute (há outros receptores COM). As 27 tuplas de CreateParameter foram verificadas nos pushes imediatos do PE e os nomes lidos das strings UTF-16LE; VARTYPE inicial vem do listing. A coluna command_type=0 é sentinela para Recordset.Open, não enumeração ADO confirmada.

## Módulos com atribuição inconsistente

- 004ACC40: contexto Main/basSORTEIO em 004ADA8C/004ADA9A, configuração de acesso a dados e consulta de CadFranquia. Embora exportado sob qryBINGO, o contexto aponta para a inicialização. Não reconstruir valores de conexão nem abrir conexão.
- 004ADD10: contexto StrZero/Rotinas; Format com String de "0", 004ADD9D e 004ADDB3.
- 004AE070: contexto CRIPTO/Rotinas; corpo ainda não traduzido.
- 004AE990: contexto fSQL/Rotinas; classificação de tipos e tratamento completo ainda pendentes.
- 004AF690: contexto padZero/Rotinas; argumento opcional, default False, Trim, Len, String e concatenação. True prefixa zeros, False sufixa, no caminho normal. O texto "0" foi lido no PE em 0041CCE8. Handlers não traduzidos; wrappers não são assinaturas originais.

## Reproduzir a desmontagem linear integral

No checkout da branch, com Python 3 e GNU objdump disponíveis:

```bash
python decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/desmontar_pe.py --output /tmp/sorteio-native
```

O utilitário verifica SHA-256, lê PE32, gera PE_HEADERS.txt e TEXT_LINEAR.asm e uma desmontagem por entrada conhecida (142 arquivos), e verifica os mapas. A desmontagem linear pode interpretar dados como código; não é um CFG provado. Nesta sessão o objdump existe localmente, mas o checkout/binário do GitHub não está montado no ambiente de shell e a rede do shell não resolveu GitHub. A ferramenta foi publicada, **não executada** nesta sessão. A verificação de bytes publicada foi executada separadamente, pela leitura do blob via conector GitHub.

## Próximas etapas

1. Executar o utilitário, confrontar endereços, tamanhos e mnemônicos com um decoder independente; classificar código/dados e thunks.
2. Recuperar IAT e chamadas indiretas por receptor; construir CFG por rotina e verificar stack/ByRef, retornos e handlers.
3. Traduzir os 142 corpos por prioridade: consumidor/timer, binders, finalização, Main e configuração; manter cada módulo de referência separado do export.
4. Recuperar corpos T-SQL de fonte autorizada correspondente; o executável não revela as implementações de sp_SORTEIO/sp_FinalizaRodada. Não inventar DML de BolasRodada.
5. Compilar e testar em VM VB6 isolada com dados sintéticos. Nenhuma equivalência operacional demonstrada.


## Reconstrução incremental dos sete módulos — 13/12/2026

94 entradas distintas verificadas no [manifesto de progresso](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv). Não equivale a 94 corpos traduzidos. A revisão criou oito módulos VB6 adicionais de referência, sete relatórios de procedimentos e casos de regressão. Os 142 procedimentos da etapa anterior permanecem catalogados; esta revisão prioriza 94 deles.

| Grupo | Entradas | Evidências |
|---|---:|---|
| frmSorteioRandomico | 49 | [Eventos, timers e procedimentos](02_CODIGO/SORTEIO/PROCEDIMENTOS_RECONSTRUCAO.md) |
| qryBINGO | 16 | [Binders, erros e cache](02_CODIGO/ADO/BINDERS_CORPOS_E_ERROS.md) |
| Main/basSORTEIO | 1 | [Inicialização](02_CODIGO/INICIALIZACAO/MAIN_RECONSTRUCAO.md) |
| RotinasSQL | 3 | [Procedimentos](02_CODIGO/ROTINAS_SQL/PROCEDIMENTOS_RECONSTRUCAO.md) |
| Rotinas | 4 | [Funções auxiliares](02_CODIGO/ROTINAS/PROCEDIMENTOS_RECONSTRUCAO.md) |
| frmProgramacao | 19 | [Eventos e operações](02_CODIGO/PROGRAMACAO/PROCEDIMENTOS_RECONSTRUCAO.md) |
| envJogoBingo | 2 | [DataEnvironment](02_CODIGO/DATAENVIRONMENT/PROCEDIMENTOS_RECONSTRUCAO.md) |

Estado dos 94: 8 adaptadores de caminho normal, 5 caminhos normais sem corpo de negócio, 10 parciais, 4 contratos de slot, 12 somente contratos ADO, 55 rastreados sem tradução. Nenhum classificado como equivalência funcional completa. Os novos módulos são recuperações isoladas; os handlers, receptores COM e integração VB6 permanecem incompletos.

A atualização incremental é registrada em commits e no CSV; a ferramenta [progresso_reconstrucao.py](04_FERRAMENTAS/progresso_reconstrucao.py) calcula a situação lendo o manifesto e valida a presença dos arquivos:

```bash
python decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/progresso_reconstrucao.py
```

[Validação estrutural](05_TESTES/VALIDACAO_RECONSTRUCAO_20261213.json): 94 VAs únicas, nenhuma referência ausente. [Teste VB6](05_TESTES/basTesteReconstrucao.bas) criado mas não executado. A ferramenta Python foi publicada, não executada no checkout; a validação equivalente foi realizada pela releitura dos arquivos no GitHub. Não há automação rodando continuamente nem conexão de produção. Preservados main, exports, binários e Project.vbp.

A próxima revisão deve priorizar os 37 corpos de frmSorteioRandomico apenas rastreados (Form_Load, tmrHora, inicialização/finalização e premiação) e completar os binders pela distinção dos receptores, branches de cache, parâmetros ByRef e handlers. Os corpos T-SQL continuam ausentes.


## Revisão prioritária — fórmulas, COM, binders e finalização (13/12/2026)

Esta seção substitui as contagens e prioridades da revisão anterior. Os 94 endereços continuam no manifesto; o avanço é de tradução parcial, não de equivalência completa.

### Estado atualizado

| Classificação | Quantidade |
|---|---:|
| Adaptadores de caminho normal | 8 |
| Caminhos normais sem corpo de negócio | 5 |
| Reconstrução parcial | 24 |
| Contratos de slots COM | 4 |
| Contratos ADO | 11 |
| Aguardando tradução | 42 |
| **Total** | **94** |

No formulário `frmSorteioRandomico`, restam 24 procedimentos somente rastreados. Oito rotinas `CalcValores` foram elevadas para reconstrução parcial. Nenhum procedimento está certificado como equivalente ao original.

### 1. Oito rotinas CalcValores

- [basCalcValoresRecuperado.bas](02_CODIGO/SORTEIO/basCalcValoresRecuperado.bas): oito caminhos aritméticos isolados.
- [CALCVALORES_ANALISE.md](02_CODIGO/SORTEIO/CALCVALORES_ANALISE.md): percentuais, bases, pisos de prêmio garantido e semântica de Currency.
- [CONSTANTES_CALCVALORES.csv](03_CONTRATOS/CONSTANTES_CALCVALORES.csv): 56 instruções FMUL e respectivos DWORDs.
- [CALCVALORES_FLUXO.csv](03_CONTRATOS/CALCVALORES_FLUXO.csv): origem, resultado intermediário e campo final.
- [basTesteCalcValores.bas](05_TESTES/basTesteCalcValores.bas): asserts sintéticos criados, não executados em VB6.

As conversões Currency → Double → Currency acontecem a cada multiplicação; o acumulado usa soma Currency. As quatro rotinas garantidas aplicam o máximo entre o candidato e os mínimos de `Rodada_Config`. Dois produtos por rotina garantida são calculados mas não lidos novamente no corpo. O módulo é um adaptador offline, não um substituto do fonte original.

### 2. Receptores COM e timers

- [COM_VTABLE_SLOTS.md](02_CODIGO/SORTEIO/COM_VTABLE_SLOTS.md): métodos resolvidos por IID e slot.
- [COM_VTABLE_CALLS_TIMERS_ADO.csv](03_CONTRATOS/COM_VTABLE_CALLS_TIMERS_ADO.csv): 373 chamadas de timers e binders, 29 pares IID/slot.
- [COM_VTABLE_CALLS_FORM_FLOW.csv](03_CONTRATOS/COM_VTABLE_CALLS_FORM_FLOW.csv): 129 chamadas de Form_Load, IniciaRodada e FinalizarRodada; 38 pares, com duas chamadas à IID 0104BAD2… ainda sem método.
- [COM_VTABLE_SLOT_MAP.csv](03_CONTRATOS/COM_VTABLE_SLOT_MAP.csv) e [COM_VTABLE_SLOT_MAP_FORM_FLOW.csv](03_CONTRATOS/COM_VTABLE_SLOT_MAP_FORM_FLOW.csv): resumos por interface.

Resolvidos, entre outros: Timer.Enabled, Label.Caption, TextBox.Text, Recordset.BOF/EOF/MoveFirst/MoveNext/Open/Close, Fields.Item, Field.Value, Connection.Execute, Command.Execute/CreateParameter/Parameters, Parameter.Value, Err.Number/Raise e VBGlobal.Load. O slot +44 de `VBA._ErrObject` é **Err.Raise**, não Err.Clear.

### 3. Form_Load, IniciaRodada e FinalizarRodada

- [INICIA_FINALIZA_RODADA.md](02_CODIGO/SORTEIO/INICIA_FINALIZA_RODADA.md): sequência e VAs dos três procedimentos.
- [basContratosFormLoadRecuperado.bas](02_CODIGO/SORTEIO/basContratosFormLoadRecuperado.bas): três Commands e nove parâmetros criados no Form_Load.
- [FORM_LOAD_PARAMETROS.csv](03_CONTRATOS/FORM_LOAD_PARAMETROS.csv): tipos, direção, tamanhos e VAs dos parâmetros.
- [basEstadoFormularioRecuperado.bas](02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas): flags e gate de `sp_NovaRodada`.
- [basFinalizaRodadaClienteRecuperado.bas](02_CODIGO/SORTEIO/basFinalizaRodadaClienteRecuperado.bas): consulta de ganhadores e SQL de atualização de `Jogador.Premios`, sem executar SQL.
- [basFinalizaRodadaRecuperado.bas](02_CODIGO/ADO/basFinalizaRodadaRecuperado.bas): binder de `sp_FinalizaRodada`, com cache confirmado.

Na finalização, o cliente percorre GanhadoresRodada e executa um UPDATE de `Jogador.Premios` por ganhador. A fila `Rodada_EmailGanhador` é condicional a um membro tardio +3AC / DISPID 0x2F, ainda não identificado.

### 4. Binders, cache, ByRef e erros

- [BINDER_CACHE_AND_ERRORS.md](02_CODIGO/ADO/BINDER_CACHE_AND_ERRORS.md): execução e cache por binder.
- [COMANDOS_ADO.csv](03_CONTRATOS/COMANDOS_ADO.csv): separa corretamente Command.Execute de Err.Raise.
- [ADO_BYREF_COPYBACK.csv](03_CONTRATOS/ADO_BYREF_COPYBACK.csv): quatro outputs de `sp_SORTEIO` e três InputOutput de `sp_AtuInfoRodada_Config`.
- [basAdoCopybacksRecuperados.bas](02_CODIGO/ADO/basAdoCopybacksRecuperados.bas): conversões de saída isoladas.
- [BINDERS_CORPOS_E_ERROS.md](02_CODIGO/ADO/BINDERS_CORPOS_E_ERROS.md): contratos, métodos e handlers.

Cache de `sp_SORTEIO` e `sp_FinalizaRodada` confirmado por ramos de criação/reutilização. Nos demais comandos com dois Execute, o padrão é compatível com cache, mas o campo de cache ainda deve ser confirmado individualmente. O handler comum 004D89D0 permanece sem corpo recuperado.

### 5. Validação e limites

[VALIDACAO_REVISAO_PRIORITARIA.json](05_TESTES/VALIDACAO_REVISAO_PRIORITARIA.json) e [VALIDACAO_RECONSTRUCAO_20261213.json](05_TESTES/VALIDACAO_RECONSTRUCAO_20261213.json) registram as verificações estruturais. Os testes VB6 foram escritos, mas não compilados ou executados. Nenhum SQL foi executado e nenhuma conexão de produção foi aberta. O PE, exports e `Project.vbp` foram preservados.

### Próximas prioridades

1. Identificar a TypeLib da IID 0104BAD2… e o membro tardio +3AC / DISPID 0x2F.
2. Confirmar individualmente os offsets de cache dos binders restantes e concluir todos os contratos ByRef/handlers.
3. Traduzir os 24 procedimentos de `frmSorteioRandomico` ainda somente rastreados, priorizando eventos, timers e sequência de sorteio.
4. Concluir os demais procedimentos de `frmProgramacao`, `RotinasSQL`, `Rotinas` e DataEnvironment.
5. Recuperar os corpos T-SQL de fontes SQL/backup da mesma versão. O PE não contém os corpos das procedures do servidor.

A atualização é incremental por commits; não existe processo em segundo plano executando a desmontagem automaticamente.


## Retomada — cache ADO e VBGuard

- [16 gates de cache verificados no PE](03_CONTRATOS/ADO_CACHE_LAYOUT.csv) e [análise](02_CODIGO/ADO/BINDER_CACHE_AND_ERRORS.md).
- [VBGuard: retorno de ação, 004D89D0 e 004DA630](02_CODIGO/ADO/VBGUARD_RECONSTRUCAO.md).
- [Revisão do formulário principal](02_CODIGO/SORTEIO/REVISAO_PRIORITARIA_ESTADO.md), com cinco novos recortes de eventos.
- [Adaptadores de quatro binders](02_CODIGO/ADO/basBindersComandoRecuperados.bas), [cache offline](02_CODIGO/ADO/basAdoCacheRecuperado.bas) e [testes](05_TESTES/basTesteCacheVBGuard.bas).
- [Inventário atualizado](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv). Escopo original de 94 entradas mantido, VBGuard documentado separadamente. Não houve compilação VB6 nem execução de SQL.


## Revisão prioritária — agenda e retorno das consultas

- [Evidências e fluxo](02_CODIGO/SORTEIO/REVISAO_AGENDA_CONSULTAS.md): Form_Unload, VerRodadaJogoValido, ProxSorteio, ProximaProgramacao; 4 recortes novos e refinamentos do título de Form_Load e gate de email.
- [basAgendaEstadoRecuperado.bas](02_CODIGO/SORTEIO/basAgendaEstadoRecuperado.bas): modelo isolado dos recortes, sem executar sorteio ou SQL.
- [basBindersConsultaRecuperados.bas](02_CODIGO/ADO/basBindersConsultaRecuperados.bas): seis caminhos normais de consulta, com mock de fábrica, conexão e cache. rsPausa devolve Clone(-1); três consultas devolvem referência em cache; Dt_Servidor e VerStatusRodada extraem campos, com Date ByRef no segundo.
- [Janelas PE](05_TESTES/PE_EVENTOS_PROGRAMACAO_REVISAO.csv) e [validação](05_TESTES/VALIDACAO_AGENDA_CONSULTAS.json): 39 janelas, 94 VAs únicas, 10 entradas alteradas com referências verificadas. A releitura integral de todas as referências atingiu o limite de chamadas; a validação desta revisão é limitada às entradas alteradas.

Estado do manifesto: 31 parciais, 18 adaptadores de caminho normal, 5 caminhos sem corpo de negócio, 4 contratos de slot, 3 contratos ADO, 33 apenas rastreados. Formulário principal: 34/49 com algum nível de reconstrução, 15 apenas rastreados; nenhum certificado integral. Corrigidas as observações de cache obsoletas em COMANDOS_ADO.csv. O script de progresso agora aceita múltiplas fontes por linha e presença de VA em evidências tabulares.

A IID 0104BAD2... é provavelmente uma interface interna de Me; get/put Caption são candidatos fortes, não confirmados por TypeLib. O accessor +3AC / DISPID 0x2F é candidato ao chkEnviarEmail, não confirmado. Próxima revisão: resolver accessors/TypeLib Sheridan e concluir cmdDt_Click, cmdProgramacao_Click, LimpaTela e demais 15 entradas do formulário; recuperar os três contratos ADO ainda sem adaptador e validar os handlers em VM isolada. Não houve compilação VB6, execução do PE, SQL, envio de email ou alteração dos exports originais.


## Revisão prioritária — eventos visuais e binders auxiliares

[Relatório por VA](02_CODIGO/SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md): oito recortes adicionais do formulário principal (cmdDt_Click, cmdProgramacao_Click, LimpaTela, VerValoresVenda, AchaJogoRodadaAtual, MostraBilheteMaisAvancado, AchaQtJogadoresBaterLinhaBingo, VerHorarioSorteio) e três binders (004A3230, 004A5D70, 004A9530). Fontes: [eventos visuais](02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas) e [binders auxiliares](02_CODIGO/ADO/basBindersAuxiliaresRecuperados.bas).

- Correlação com TypeLibs próprias já recuperadas: Bilhete.Inicializa, Bilhete.NumerosCartela, Painel.ZeraPainel; 15 setters de Caption vazio e quatro controles indexados em LimpaTela. A identificação de outros accessors e a extração completa Sheridan continuam pendentes.
- Os dois eventos de data/programação usam o mesmo gate de +36/+38 e atualizam os parâmetros do Command +A4. O evento de programação tem fallback para o relógio global se o texto estiver vazio. Na compra, flags VT_BOOL na criação e VT_I2 (-1/0) no reuso; em UPDATE Programacao, ordem de atualização de parâmetros diferente da ordem de Append.
- [119 janelas de bytes PE](05_TESTES/PE_EVENTOS_VISUAIS_BINDERS.csv), uma posição candidata 004BCF98 excluída por ausência de label; [30 asserts VB6](05_TESTES/basTesteEventosVisuais.bas) criados, não executados. [Validação](05_TESTES/VALIDACAO_EVENTOS_VISUAIS_BINDERS.json): 94 VAs únicas, 11 referências alteradas conferidas sem ausência, formato de 119 janelas conferido. Não é verificação integral de todas as referências nem decodificação independente.
- Manifesto atual: 40 parciais, 20 adaptadores de caminho normal, 5 caminhos sem corpo de negócio, 4 contratos de slot, 25 apenas rastreados. Formulário: 42/49 com algum nível de reconstrução (35 parciais, 1 adaptador, 5 caminhos sem corpo, 1 contrato de slot); 7 somente rastreados. ADO: 13 adaptadores de caminho normal e 3 parciais; não há mais entrada classificada somente como contrato ADO.

Próxima prioridade no formulário: CancelarRodada (004B0730), cmdPause_Click (004B2140), cmdPlay_Click (004B2610), ProcessaPreReserva (004BE0F0), FinalizarVenda (004CD2C0), IniciarJogo (004CDC20) e classificar 004D7D70 (tabela de nomes ou método; não presumir corpo de negócio). Em paralelo, confirmar receptores Sheridan e handlers, e o Variant de retorno de 004A5D70. Não houve compilação VB6, execução do PE, alteração de banco, envio de email nem mudança de Project.vbp/exports. As fontes são adaptadores e recortes, não código original ou equivalência funcional certificada.


## Revisão prioritária — ciclo e metadados do formulário

[Relatório](02_CODIGO/SORTEIO/REVISAO_CICLO_METADADOS.md). As seis rotinas de ciclo (CancelarRodada, cmdPause_Click, cmdPlay_Click, ProcessaPreReserva, FinalizarVenda, IniciarJogo) receberam recortes offline; 004D7D70 foi identificado como rotina executável de registro de variáveis (nome analítico, não nome original do procedimento).

- [26 nomes e tipos nativos](03_CONTRATOS/FORM_VARIAVEIS_NATIVAS.csv), conferidos por BSTR, deslocamento e imediato no PE, e [catálogo VB6](02_CODIGO/SORTEIO/basMetadadosFormularioRecuperado.bas). Os flags +34/+36/+38/+3A/+6C são Boolean por VARTYPE 0x400B; os rótulos anteriores F34/F36 etc. continuam como nomes analíticos de adaptadores, não identificações originais. O campo +84 é referência ao descritor de array BSTR, não prova do endereço de dados.
- [Nove referências diretas a 004DC038](03_CONTRATOS/GLOBAL_004DC038_XREF.csv): todas escritas __vbaVarMove. Consumo indireto não resolvido. A hipótese de retorno default Empty do binder 004A5D70 permanece não certificada, pois não se concluiu a inicialização de frame/aliases.
- [Fonte de ciclo](02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas), [26 instruções Debug.Assert](05_TESTES/basTesteCicloMetadados.bas) criadas e não executadas, [validação](05_TESTES/VALIDACAO_CICLO_METADADOS.json): 94 VAs únicas, 7 referências alteradas presentes, 26 offsets únicos e catálogo/CSV coincidentes. A checagem é estática e restrita às novas referências.
- Manifesto: 47 parciais, 20 adaptadores de caminho normal, 5 caminhos sem corpo de negócio, 4 contratos de slot, 18 somente rastreados. Formulário: 49/49 com algum nível de recuperação (42 parciais, 1 adaptador, 5 caminhos sem corpo, 1 contrato de slot). ADO: 16/16 (13 adaptadores, 3 parciais). Não implica equivalência completa, nem 49 corpos integrais.

Próxima prioridade: 15 entradas ainda apenas rastreadas em frmProgramacao, ConfiguraFormSQL e VersaoModulo em RotinasSQL, CRIPTO em Rotinas; cruzar a revisão em paralelo de programação e DataEnvironment antes de duplicar trabalho. Além disso, confirmar a interface Sheridan, handlers e ABI/retorno ADO, consumidor indireto do global e compilar/testar os modelos em ambiente isolado. Não houve execução do PE, compilação VB6, SQL, mudança de Project.vbp ou dos binários/exports nesta revisão.


## Revisão prioritária — programação e rotinas auxiliares

[Relatório consolidado](02_CODIGO/PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md). As três branches existentes foram listadas; a revisão paralela de programação já estava em decompiler, e quatro recortes existentes foram incorporados ao manifesto sem duplicação ou merge indiscriminado. O relatório de DataEnvironment da branch de auditoria permanece referência histórica; DSX e comandos recuperados existem em 02_CODIGO_RECUPERADO. Nenhum corpo SQL servidor novo.

- 11 novos recortes/contratos de frmProgramacao e 4 consolidações anteriores, mais 3 rotinas auxiliares parciais. Fontes: [programação](02_CODIGO/PROGRAMACAO/basProgramacaoEstadoRecuperado.bas), [configuração/versão](02_CODIGO/ROTINAS_SQL/basConfiguracaoVersaoRecuperado.bas), [hex ASCII](02_CODIGO/ROTINAS/basHexLegadoRecuperado.bas).
- [Quatro campos nativos de programação](03_CONTRATOS/PROGRAMACAO_VARIAVEIS_NATIVAS.csv), confirmados por leitura de BSTR, deslocamento e VARTYPE no PE. Limites Double 15 e 90 também verificados; a comparação de intervalo de programação usa 420 segundos (7 minutos) no listing. Habilitar: 4 setters com NOT do Boolean e 18 com o Boolean original.
- [Validação](05_TESTES/VALIDACAO_PROGRAMACAO_AUXILIARES.json): 94 VAs únicas, 18 referências alteradas sem ausência e catálogo dos quatro campos consistente. [30 asserts VB6](05_TESTES/basTesteProgramacaoAuxiliares.bas) criados, não executados.
- Manifesto atualizado: 63 parciais, 20 adaptadores de caminho normal, 5 caminhos sem corpo de negócio, 6 contratos de slot, 0 apenas rastreados. Cobertura inicial 94/94, incluindo frmProgramacao 19/19, mas nenhum procedimento certificado integralmente equivalente. A cobertura é apenas do conjunto prioritário de 94, não de todo o PE.

Próxima fase: consolidar os recortes em uma árvore VB6 de teste separada do VBP original; validar assinaturas/ByRef, handlers, locale e aritmética Currency, extrair e resolver TypeLib Sheridan e parâmetros DSX, completar os 63 corpos parciais e seis contratos COM. Priorizar os fluxos de programação, Form_Load, inicialização e finalização da rodada, três binders ADO parciais, e busca de fontes SQL servidor. Não houve compilação VB6, execução do PE, SQL ou gravação no registro, nem alteração dos binários, exports originais ou Project.vbp. A validação desta etapa foi estática e restrita às referências alteradas.


## Fase de equivalência funcional — bancada inicial

[06_EQUIVALENCIA](06_EQUIVALENCIA/README.md): projeto VB6 separado com 18 módulos recuperados, dois módulos de teste e uma classe mock; oito suítes, 192 sites de verificação, 242 avaliações previstas. Substituição de Debug.Assert apenas nas cópias dos testes; originais preservados. [Validação da bancada](06_EQUIVALENCIA/VALIDACAO_HARNESS.json) conferiu referências e contagens; [modelo Currency](06_EQUIVALENCIA/VALIDACAO_MODELO_CURRENCY.json) executou 64 vetores e 320 comparações, zero divergências no modelo decimal, 14 vetores com pontos médios a verificar em runtime. Não é execução VB6 nem equivalência com PE. O manifesto mantém 63 parciais, 20 adaptadores de caminho normal, cinco caminhos sem corpo de negócio e seis contratos COM. A próxima prioridade são copybacks, retornos e handlers dos três binders parciais, mocks ADO, interfaces Sheridan/DSX e testes diferenciais em VM isolada. Nenhuma alteração de binários, exports ou Project.vbp original.


## Revisão de equivalência — manifesto completo (142)

[Relatório atual](06_EQUIVALENCIA/REVISAO_ADO_VBGUARD_DSX_142.md). As contagens de 94 entradas das seções anteriores são históricas. [Manifesto](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv): 142/142 indexados, 65 parciais, 20 adaptadores, cinco sem corpo de negócio, seis contratos COM e 46 rastreados sem tradução. [Validação](05_TESTES/VALIDACAO_MANIFESTO_142.json) confirma igualdade do conjunto de VAs e caminhos existentes. [Bancada atual](06_EQUIVALENCIA/VALIDACAO_HARNESS_ADO_FLUXO.json): 21 fontes recuperadas, quatro BAS da bancada, cinco classes, 11 suítes e 282 avaliações previstas; zero executadas em VB6. Extraídos 614 registros de funções e 247 propriedades Sheridan, e candidatos de referência dos 34 comandos DSX. Os sete copybacks, 14 tuplas de parâmetros, 16 chamadas VBGuard e 32 argumentos Resume foram revistos; equivalência funcional e retorno Variant de 004A5D70 permanecem não certificados.


## Revisão — runtime, Recordset e DSX

[Relatório atual](06_EQUIVALENCIA/REVISAO_RUNTIME_RECORDSET_DSX.md): inicialização de 368 bytes por __vbaChkstk e seleção de entrada atual/próxima por __vbaResume desmontadas a partir de MSVBVM60.DLL; retorno normal Empty de 004A5D70 é inferência estática forte, ainda não certificada. [79 registros DSX](03_CONTRATOS/DSX_PARAMETROS_REGISTROS.csv), todos relidos sem divergência; corrigido RETURN_VALUE de sp_AtuConfigRodadaEmVenda no catálogo de comandos. [Bancada atual](06_EQUIVALENCIA/VALIDACAO_HARNESS_RECORDSET.json): 29 BAS, oito classes, 14 suítes, 260 sites, 314 avaliações previstas; nenhuma execução VB6. [Evidências](05_TESTES/VALIDACAO_EVIDENCIAS_142.json): todos os 142 endereços constam nos 16 relatórios apontados. Status do manifesto inalterados. Sem compilador VB6/Wine no ambiente atual; fontes SQL e equivalência integral pendentes.


## Revisão — formulários auxiliares

[Relatório dos 21 procedimentos](02_CODIGO/FORMULARIOS_AUX/REVISAO_FORMULARIOS_AUX.md): frmDtIniSorteio 4/4, frmSelecConfig 5/5, frmConfigGeralRodada 12/12 abordados. Novos módulos basDtIniRecuperado.bas, basSelecConfigRecuperado.bas e basConfigGeralRecuperado.bas são recortes offline (14 entradas parciais e sete contratos). [Seis novos descritores](03_CONTRATOS/FORMULARIOS_AUX_VARIAVEIS.csv) validados diretamente no PE; 36 campos nativos acumulados. Constante Double 120 confirmada no Form_Load da data inicial. O manifesto mantém 142 endereços: 79 parciais, 20 adaptadores de caminho normal, cinco caminhos sem corpo, 13 contratos COM e 25 somente rastreados (117/142 abordados). [Bancada atual](06_EQUIVALENCIA/VALIDACAO_FORMULARIOS_AUX.json): 26 fontes recuperadas e sete BAS da bancada (33 BAS), oito classes, 15 suítes, 288 sites, 342 avaliações previstas. A validação estrutural confere os 21 endereços alterados em fonte e relatório, referências e contagens; não compila nem executa VB6. Próxima etapa: quatro rotinas basRotinasBingo, oito entradas VBGuard, frmFundo/frmImgBola e demais rastreados; resolver os contratos COM (13, não os seis históricos), correlação DSX e fluxos principais. Compilação, SQL servidor e equivalência diferencial permanecem pendentes. Os exports e Project.vbp original não foram alterados.


## Revisão — formulários visuais e diagnóstico VBGuard

Cinco recortes adicionais (00485D00, 00489790, 00489A70, 004D9580, 004D96F0) com evidências dos listings; 84 parciais, 20 adaptadores, cinco sem corpo, 13 contratos, 20 rastreados. Bancada: 35 BAS, oito classes, 16 suítes, 304 sites e 358 avaliações previstas. Nenhuma compilação ou execução VB6/PE; sem certificação. A suíte usa fixtures, não WinAPI ou COM. Delimitadores nativos de 004D96F0 e getters ainda pendentes. [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_VISUAIS_DIAGNOSTICO.md) e [validação incremental](06_EQUIVALENCIA/VALIDACAO_VISUAIS_DIAGNOSTICO.json). Próxima prioridade: quatro rotinas basRotinasBingo, seis entradas restantes de frmVBGuard e resolução dos contratos COM/SQL.


## Revisão — basRotinasBingo e delimitadores VBGuard

Quatro entradas abordadas (00485DD0, 00486EA0, 004872C0, 00487650), mais complemento de 004D96F0. Manifesto 142: 88 parciais, 20 adaptadores, cinco sem corpo, 13 contratos, 16 rastreados (126 abordados). Bancada: 37 BAS, oito classes, 17 suítes, 327 sites, 381 avaliações previstas. Tabela de saltos e 14 BSTR confirmados diretamente no PE; sem compilação, execução VB6 ou certificação. Recortes offline sem registro, credenciais operacionais, SQL ou COM real. [Relatório](02_CODIGO/ROTINAS/REVISAO_ROTINAS_BINGO.md), [validação](06_EQUIVALENCIA/VALIDACAO_ROTINAS_BINGO.json) e [último ponto](ULTIMO_PONTO.md). Próxima revisão: seis entradas restantes de frmVBGuard, depois contratos COM e testes diferenciais.


## Revisão — frmVBGuard

Seis entradas abordadas: 004D9B60, 004DA2B0, 004DA760, 004DA8A0, 004DA960, 004DA9F0. Cinco recortes parciais e um contrato COM. Manifesto 142: 93 parciais, 20 adaptadores, cinco sem corpo, 14 contratos, dez rastreados (132 abordados). Bancada: 39 BAS, oito classes, 18 suítes, 350 sites e 404 avaliações previstas. 16 BSTRs e 11 recortes de bytes conferidos diretamente no PE. Nenhuma compilação, execução VB6/PE, envio MAPI, impressão, escrita em arquivo de log ou COM real. [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_FRM_VBGUARD.md), [validação](06_EQUIVALENCIA/VALIDACAO_FRM_VBGUARD.json) e [último ponto](ULTIMO_PONTO.md). Próxima revisão: getters COM de 004D96F0, resolução de interfaces e inventário estrutural das dez entradas restantes, sem recuperação de segredos ou bypass de autenticação.


## Revisão — COM VBGuard e inventário estrutural

004D96F0: VBGlobal.App e App.LegalCopyright identificados via IID e vtable de referência; duas leituras independentes modeladas. _App.Path/EXEName, _TextBox.Text, _CommandButton.Enabled/ToolTipText confirmados por referência; _Form.PrintForm compatível, IID custom e três accessors específicos pendentes. Mapa de membros é parcial (vazio significa não mapeado, não ausência do membro). Dez entradas remanescentes com inventário estrutural, mantidas rastreadas sem tradução. Manifesto 142, 132 abordados; 93 parciais, 20 adaptadores, 14 contratos, cinco sem corpo, dez rastreados. Bancada 41 BAS, oito classes, 19 suítes, 365 sites, 419 avaliações previstas. Nenhuma execução VB6/COM/PE ou certificação. [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_COM_VBGUARD.md), [inventário](00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv), [validação](06_EQUIVALENCIA/VALIDACAO_COM_VBGUARD.json), [último ponto](ULTIMO_PONTO.md).


## Revisão — ObjectInfo, controles e COM

ObjectInfo frmVBGuard 0040E73C, OptionalObjectInfo 0040E774, 10 ControlInfo em 0040E7F8. +304 cmdEmail, +30C TxtCondErro, +314 TxtErro identificados; +2B8 PrintForm fortemente corroborado pelo prefixo Form, sem vtable viva. IID padrão C27D95D3... em 00422BAC, distinto de D49C70ED... em 00422B7C (papel exato pendente). Sheridan: +3AC chkEnviarEmail, +3A0 cboProgramacao; True OLE DBGrid +38C grd, cinco DISPIDs extraídos de todg6.ocx. 15 registros de controle, 13 pares selecionados de chamada tardia (12 nomeados, um pendente). Bancada: 43 BAS, oito classes, 20 suítes, 389 sites, 443 avaliações previstas. Baseline 49 fontes conferidas por estrutura/atributos, normalizados oito comentários não ASCII. Sem compilação VB6, execução PE, COM, impressão ou certificação. Manifesto 142, 132 abordados (93 parciais, 20 adaptadores, 14 contratos, cinco sem corpo, dez rastreados estruturais). [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_OBJECTINFO_COM.md), [ControlInfo](03_CONTRATOS/OBJECTINFO_CONTROLES.csv), [DISPIDs](03_CONTRATOS/COM_DISPIDS_CONTROLES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_OBJECTINFO_COM.json), [último ponto](ULTIMO_PONTO.md).


## Revisão — ControlInfo integral e contratos dos timers

122 registros (43 Programacao, 69 SorteioRandomico, 10 VBGuard), 119 getters únicos por formulário. 306 candidatos de callsite, 305 com padrão léxico arg_8, 152 pares tardios, 35 nomes candidatos únicos, 117 pendentes/ambíguos. _Timer IID 0042050C, +5C Enabled.put associado a 15 chamadas selecionadas. 8001000D aparece em 54 atribuições; Enabled do extender é hipótese, não confirmação; IID 0104BAD2... localizado em 004196DC/0042C0A1. TrueDB 183 registros (55 funcs, 128 vars) raw e campos decodificados. Manifesto 142/132 abordados, dez rastreados estruturais; 44 BAS, oito classes, 21 suítes, 505 sites, 559 avaliações previstas. Sem compilação, execução VB6/PE, COM ou certificação. [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md), [ControlInfo completo](03_CONTRATOS/OBJECTINFO_CONTROLES_COMPLETO.csv), [calls](03_CONTRATOS/ACCESSORS_CALLS_COMPLETO.csv), [pares](03_CONTRATOS/COM_LATEID_CORRELACAO.csv), [TrueDB](03_CONTRATOS/TRUE_DB_GRID_MEMBROS_DECODE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_CONTROLINFO_COMPLETO.json), [último ponto](ULTIMO_PONTO.md).


## Revisão — TDB inputs, Habilitar e extender

131 TypeInfos e 999 registros MSFT de tidate6/titime6/tinumb6, 331 funções principais. 59 novas associações nominais, 94/152 nomeadas; 58 pendentes (54 ID 8001000D, quatro 80011000). Habilitar 0049E0A0: 22 atribuições, quatro VT_BOOL de NOT(arg_C), 18 VT_BYREF|VT_BOOL de arg_C. 004BBFC0: cboProgramacao, VT_BOOL True. Enabled/SetFocus são hipóteses de extender sem ID exato comprovado. Manifesto 142, 132 abordados; oito evidências refinadas sem alteração de status. Bancada 45 BAS, oito classes, 22 suítes, 544 sites, 598 avaliações previstas. Sem compilação, execução VB6/PE, COM, SQL ou certificação. [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md), [TypeInfos](03_CONTRATOS/TDB_INPUT_TYPEINFOS.csv), [membros](03_CONTRATOS/TDB_INPUT_MEMBROS.csv), [pares V2](03_CONTRATOS/COM_LATEID_CORRELACAO_V2.csv), [Habilitar](03_CONTRATOS/HABILITAR_0049E0A0.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TDB_INPUTS_EXTENDER.json), [último ponto](ULTIMO_PONTO.md).


## Revisão — valores de _Timer.Enabled.put

21 chamadas (15 anteriores + seis adicionais), 12 False e nove True, nove procedimentos; receptor, argumento e HRESULT rastreados ao listing. 004D0A2D excluído. Ordem de VA, não CFG. 58 pares extender e dois IIDs continuam pendentes. Manifesto 142/132 abordados, 47 BAS, oito classes, 23 suítes, 567 sites, 621 avaliações previstas, zero executadas/certificadas. [Relatório](02_CODIGO/SORTEIO/REVISAO_TIMER_VALORES.md), [CSV](03_CONTRATOS/TIMER_ENABLED_VALORES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_VALORES.json), [último ponto](ULTIMO_PONTO.md).


## Revisão — projeções de fluxo Timer e IIDs

21 setters, nove procedimentos, 20 projeções distintas de sequência até corte normal (sem prova de satisfatibilidade/efeitos de chamadas); quatro alternativas em 004B8C80. 004D0750 usa var_2C ByRef de sp_SORTEIO; Form_Unload ignora setters se rodada ativa e vbNo. IIDs relidos do PE, 00422B7C = D49C70ED-68CA-4721-9266-53697EED70A8, duplicado 00423FA5; identidades e 58 aliases pendentes. Manifesto 142/132 abordados, 49 BAS, oito classes, 24 suítes, 607 sites, 661 avaliações previstas, zero executadas/certificadas. [Relatório](02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md), [CSV](03_CONTRATOS/TIMER_FLUXOS.csv), [IIDs](03_CONTRATOS/IID_PENDENTES_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_FLUXOS.json).


## Revisão — produtores de predicados e DefaultIIDs

Dez GUIObjectInfo ligados à ObjectTable, GUID de GUI coincide 10/10; dois IIDs anteriormente pendentes resolvidos como DefaultIIDs de frmSorteioRandomico/frmVBGuard, cinco chamadas Form correlacionadas. Cadeia Qt e ID_Rodada resolvida, sete argumentos ByRef em 004D13CF e FimRodada -> var_2C -> Timer. Comparações <1/<2 são candidatas fortes, ABI ainda não verificada; aliases Enabled/SetFocus internos seguem 58 pendências, IDs públicos diferem por 3000h. Manifesto 142/132 abordados, 51 BAS, oito classes, 25 suítes, 650 sites, 704 avaliações previstas. [Relatório](02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md), [GUI](03_CONTRATOS/GUI_DEFAULT_IIDS.csv), [args](03_CONTRATOS/SP_SORTEIO_CALL_004D13CF.csv), [slots](03_CONTRATOS/FORM_IID_SLOTS_RESOLVIDOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_PREDICADOS_ADO_IIDS.json).


## Revisão — MethodLinkTable e runtime

81 links em três formulários, 75 JMP (49 frmSorteioRandomico, 7 frmVBGuard, 19 frmProgramacao), seis não JMP preservados. +75C IniciaRodada, +768 ProcessaPreReserva, +7B0 FinalizarRodada, seis call sites; saída arg_10 de IniciaRodada e teste em três de quatro chamadores. Seis helpers confirmados como imports por nome; runtime e ABI semântica ainda pendentes, fixture independente não compilada. 58 aliases pendentes. 142/132 abordados, 53 BAS, oito classes, 26 suítes, 717 sites, 771 avaliações previstas, zero executadas. [Relatório](02_CODIGO/SORTEIO/REVISAO_METHODLINKS_RUNTIME.md), [links](03_CONTRATOS/FORM_METHODLINKS.csv), [calls](03_CONTRATOS/FORM_SLOT_CALLS_PRIORITARIOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_METHODLINKS_RUNTIME.json).


## Revisão — agenda, MethodLinkTable e cobertura por arquivo

122 links, 104 JMP, 18 acessos (14 de 2 bytes, 2 de 4, 2 de 8), dez objetos visuais; 16 chamadas de agenda. [Relatório](02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md), [cobertura dos 18 arquivos](00_INVENTARIO/COBERTURA_ARQUIVOS.csv). 132/142 abordados; 113/142 parciais/adaptadores, zero certificados. 55 BAS, oito classes, 27 suítes, 762 sites, 816 avaliações previstas, zero executadas. ABI/58 aliases pendentes.


## Revisão — propriedades públicas, agenda e UI

9 PubVarDesc, 18 acessores nomeados, cinco objetos com base de slot ancorada, quatro FuncTypeDesc corroborados; +730/+770 resolvidos, oito arestas, 19 Caption vazios e dez de venda. 004D64C0 separa ajuste de horário de legenda e binder 004A3230. [Relatório](02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md), [propriedades](03_CONTRATOS/FORM_PUBLIC_PROPERTIES.csv), [MethodLinks V3](03_CONTRATOS/FORM_METHODLINKS_V3.csv). 57 BAS, oito classes, 28 suítes, 829 sites, 883 avaliações previstas, zero executadas. Cobertura 132/142, 113 parciais/adaptadores. ABI e 58 aliases pendentes.


## Revisão — venda, interfaces visuais e DSX

122 MethodLinks; 7 bases corroboradas, 3 candidatas; cinco novas âncoras por assinatura/callsite. _Label.Refresh +1C8 (17 sites, 12 procedimentos); 10 operações complementares de LimpaTela, índices 1..4. DataEnvironment: 21 registros ControlInfo, 18 pares comando/recordset no DSX, incluindo 052F/0534 e 0434/04FF; 16 comandos restantes e parâmetros complexos pendentes. [Relatório](02_CODIGO/SORTEIO/REVISAO_VENDA_VISUAL_DSX.md), [DSX](03_CONTRATOS/DSX_RECORDSET_COMMANDS.csv), [declarações](02_CODIGO/FORMULARIOS_AUX/DECLARACOES_PUBLICAS_CONSOLIDACAO.md). 59 BAS, 8 classes, 29 suítes, 890 sites, 944 avaliações previstas, zero executadas. 132/142 abordados; 113 traduções parciais/adaptadores; 58 aliases pendentes.


## Revisão — catálogo DSX completo

34/34 comandos localizados (19 com recordset, 15 sem recordset declarado), 79 descritores de parâmetros, 33 limites internos verificados e fim do último parâmetro em EOF; 15 calls corroborados (9 comandos distintos), não cobertura integral de callsites. [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DSX_COMPLETO.md), [comandos](03_CONTRATOS/DSX_COMANDOS_COMPLETO.csv), [parâmetros](03_CONTRATOS/DSX_PARAMETROS_COMPLETO.csv), [calls](03_CONTRATOS/DSX_CALLS_CORROBORADOS.csv). Campos raw de tamanho e flags ainda sem prova de semântica completa. 61 BAS, 8 classes, 30 suítes, 1021 sites, 1075 avaliações previstas, 0 executadas. 132/142 abordados; 113 traduções parciais/adaptadores; 3 bases candidatas, 58 aliases pendentes.
