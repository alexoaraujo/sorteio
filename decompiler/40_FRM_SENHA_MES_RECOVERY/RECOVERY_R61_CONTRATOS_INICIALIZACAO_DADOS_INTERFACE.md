# R61 — contratos de inicialização, dados e interface do sorteio

Data da inspeção: 2026-12-21  
Branch analisada: `decompiler`  
Método: leitura estática dos fontes VB6/DSR e inventário de chamadas; nenhum executável ou comando SQL foi executado.

## Escopo e limites

Arquivos examinados: `Project.vbp`, `basRotinasBingo.bas`, `envJogoBingo.dsr`, `qryBINGO.bas`, `frmSorteioRandomico.frm`, `frmProgramacao.frm`, `frmConfigGeralRodada.frm` e `frmDtIniSorteio.frm`.

Este relatório não reproduz valores de configuração, credenciais, segredos embutidos nem detalhes que permitam derivar a autorização mensal. A análise é estática: não confirma comportamento do VB6 em execução, tipos efetivos de todos os Variants, contratos do servidor ou efeitos reais das procedures SQL.

## 1. Inicialização e configuração

- `Project.vbp` declara um executável VB6 com inicialização em `Sub Main`, versão do projeto 2.04.0 e dependência do runtime/controles ActiveX legados.
- `basRotinasBingo.bas` contém a rotina `Proc_5_0_485DD0`, responsável por preparar configuração de conexão e parâmetros de aplicação por meio de configurações persistidas.
- O fonte mostra material de autenticação/configuração legado. Os valores foram deliberadamente omitidos deste relatório. Considerar os valores antigos comprometidos: revogar/rotacionar credenciais e migrar para configuração externa protegida.
- `envJogoBingo.dsr` é um Data Environment. Seu inicializador lê/grava propriedades de conexão, incluindo Data Source, Initial Catalog e campos de autenticação. Isso indica que a configuração de conexão também atravessa o designer/data environment; não presumir que toda conexão venha de um único ponto.

## 2. Acesso a dados e contratos identificados

### `qryBINGO.bas`

A rotina `Proc_11_16_4ACC40` abre conexão ADO com provider SQLOLEDB, lê franquias ativas e, no fluxo de inicialização identificado anteriormente, chama o módulo de verificação mensal antes de mostrar `frmSorteioRandomico`. Essa chamada é parte do fluxo legado e não é detalhada aqui para não documentar um bypass de autorização.

Chamadas/procedures SQL identificadas por nome no código:

| Operação | Procedure/consulta | Evidência estática |
|---|---|---|
| Efetuar sorteio | `sp_SORTEIO` | parâmetros de entrada e saída construídos via ADO Command |
| Abrir rodada | `sp_NovaRodada` | comando preparado em rotina dedicada |
| Atualizar situação de programação | `sp_AtualizaSituacaoProgramacao` | chamada ADO |
| Finalizar rodada | `sp_FinalizaRodada` | chamada ADO |
| Atualizar informações/configuração | `sp_AtuInfoRodada_Config` | chamada ADO |
| Comprar cartelas | `sp_CompraCartelas` | chamada ADO |
| Atualizar status | `sp_AtuStatusRodada` | chamada ADO |
| Interromper rodada | `sp_InterrompeRodada` | chamada ADO |
| Reiniciar venda | `sp_RestartaVendaRodada` | chamada ADO |
| Atualizar tempo | `sp_AtuTempoRodada` | chamada ADO |
| Dados auxiliares | SELECTs em tabelas de rodada, pausa e programação | consultas montadas no módulo |

Para `sp_SORTEIO`, os nomes de parâmetros encontrados são: `ID_Rodada`, `BolaSorteada`, `Fl_Cancelar`, `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela` e `FimRodada`. O fonte marca os três últimos grupos como parâmetros de saída/retorno em parte da chamada. Tipos ADO e direção devem ser preservados em testes de contrato antes da substituição.

A rotina de data do servidor executa `Select getDate() as Dt_Atual`. Portanto, a aplicação distingue data/hora do servidor da hora local do cliente em pelo menos um caminho.

## 3. Tela de sorteio e ciclo de eventos

`frmSorteioRandomico.frm` contém timers distintos para:
- atualização de relógio (intervalo declarado de 1 segundo);
- inicialização/contagem para sorteio (1 segundo);
- temporização do sorteio (4 segundos);
- atualização periódica de hora (10 segundos).

Os timers aparecem inicialmente desabilitados no formulário. Eventos de Play, Pause, Cancelar, programação e configuração habilitam/desabilitam controles e timers. O ciclo exato de estados precisa ser formalizado antes de reimplementar; não substituir a sequência por callbacks independentes sem uma máquina de estados explícita.

A tela também declara dependências ActiveX para painel/cartela e componentes de dados. Esses controles não são equivalentes a widgets Qt e exigem substituição visual/funcional.

## 4. Programação e configuração da rodada

### `frmProgramacao.frm`

- O carregamento prepara um comando ADO para inserir programação, com parâmetros nomeados: Data, Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, TipoRodada, Fl_HabilitarPreVenda e Situacao.
- Há uma operação de exclusão de registros da tabela `Programacao` dentro de um intervalo de datas, seguida por atualização da interface.
- Também existe consulta de estrutura/colunas para a tabela de programação.
- A presença de SQL montado por concatenação em alguns pontos exige revisão: usar parâmetros ADO/SQLAlchemy em todas as operações na migração e normalizar decimal/data com cultura invariável.

### `frmConfigGeralRodada.frm`

- A ação de atualização altera campos de configuração da rodada e executa SQL.
- Os valores monetários passam por conversões/normalização decimal legadas. Na migração, usar Decimal, nunca float binário, e validar escala/arredondamento contra o banco.
- Controles são desabilitados durante a atualização e reabilitados no caminho de retorno; a versão Qt deve manter isso também em falhas.

### `frmDtIniSorteio.frm`

É uma tela auxiliar de confirmação/seleção da data de início. Seu contrato deve ser representado como entrada validada e resultado explícito, sem depender de variáveis globais do formulário.

## 5. Arquitetura-alvo Python/Qt

Separação recomendada:

1. **Configuração** — carregar DSN/servidor/base/usuário/segredo de variáveis de ambiente ou cofre; nunca gravar senha em fonte, arquivo de projeto ou log.
2. **Repositório SQL** — camada única de conexão/transação, timeouts, parâmetros tipados e fechamento garantido de cursor/conexão.
3. **Serviços de domínio** — ProgramacaoService, RodadaService, SorteioService e ClockService. Preservar procedures existentes como contratos de servidor até haver especificação autorizada para substituí-las.
4. **Máquina de estados** — estados sugeridos: `ocioso`, `preparando`, `em_contagem`, `sorteando`, `pausando`, `pausado`, `cancelando`, `finalizado` e `erro`. Transições devem ser derivadas dos eventos e das regras do banco, não presumidas.
5. **Interface Qt** — telas e sinais/slots sem SQL embutido. Timers Qt devem apenas despachar eventos para o serviço/controlador.
6. **Auditoria** — logs estruturados sem credenciais, dados pessoais desnecessários ou conteúdo de autorização.

## 6. Matriz de testes sem Visual Basic 6

- Testes unitários de validação de datas, valores monetários, estados e transições.
- Testes de contrato com banco de homologação: parâmetros, tipos, direção, NULL, transações e resultados de cada procedure.
- Testes de falha: indisponibilidade do SQL Server, timeout, perda de conexão, procedure com erro e rollback.
- Testes de concorrência: duas telas/instâncias tentando iniciar ou finalizar a mesma rodada.
- Testes de interface: timers cancelados ao fechar tela; nenhum timer pode continuar atualizando objeto destruído.
- Testes de regressão com dados sintéticos e fixtures; não usar dados reais de jogadores.
- Testes de integração com a camada de dados simulada antes de qualquer homologação real.

## 7. Pendências objetivas

1. Obter scripts/versionamento das procedures SQL listadas e comparar parâmetros com as chamadas ADO.
2. Mapear todos os globals usados por `frmSorteioRandomico` e os pontos onde são inicializados.
3. Construir tabela completa de transições dos timers e eventos Play/Pause/Cancelar.
4. Inventariar os campos e constraints de Programacao, Rodadas, Rodada_Config e tabelas auxiliares.
5. Identificar e substituir os controles ActiveX por componentes Qt equivalentes.
6. Validar em homologação a semântica de datas, decimais e transações.

## Conclusão

R61 confirma que a aplicação depende de configuração compartilhada, ADO, procedures SQL e uma interface dirigida por timers/controles ActiveX. A reconstrução segura deve começar pela camada de dados e pelo modelo de estados, mantendo os contratos do servidor documentados e removendo segredos do código. Não há evidência nesta etapa de que uma reconstrução Qt esteja implementada ou validada em runtime.
