# R62 — reconstrução do fluxo operacional e estados

Data: 2026-12-21  
Branch: `decompiler`  
Método: inspeção estática dos eventos de `frmSorteioRandomico.frm`, chamadas de `qryBINGO.bas` e inicialização de `basRotinasBingo.bas`.

## Limites

Nenhum executável foi executado e nenhuma procedure SQL foi chamada. O relatório não documenta o fluxo interno de autorização mensal nem credenciais. Os estados abaixo são uma abstração de engenharia para a migração, não uma afirmação de equivalência runtime.

## 1. Estado explícito identificado

O formulário declara três flags públicas:
- `Fl_AguardandoInicio`
- `Fl_RodadaEmAndamento`
- `Fl_SorteioEmAndamento`

Há ainda um sinalizador global de pausa/continuação, além de variáveis globais para relógio, próxima execução e identificação da rodada. Os nomes globais descompilados são endereços/índices internos; não devem virar API pública Python. Na migração, substituí-los por um objeto `RoundContext` tipado.

Na carga do formulário, o fonte inicializa o estado como aguardando seleção/início, rodada não iniciada e sorteio não iniciado; configura objetos ADO e comandos preparados; apresenta a tela em estado de espera. Os timers são declarados inicialmente desabilitados no designer.

## 2. Eventos e efeitos observáveis

| Evento | Evidência estática | Efeito a preservar |
|---|---|---|
| `Form_Load` | inicializa flags, comandos ADO e mensagens de espera | preparar contexto e serviços sem iniciar timers prematuramente |
| `cmdPlay` | testa se há rodada em andamento; altera flag de pausa e habilita controles | retomar somente uma rodada válida |
| `cmdPause` | marca pausa e troca disponibilidade de Play/Pause | pausar temporizadores/ações de forma coordenada |
| `cmdCancelar` | delega a rotina de controle da rodada | executar cancelamento transacional e atualizar estado após confirmação |
| `tmrIniSorteio` | desabilita timer no início do callback, verifica estado e compara horários | evitar reentrada; processar uma única transição por tick |
| `tmrSorteio` | controla temporização do sorteio e atualiza estado visual | separar relógio de apresentação da operação de sorteio |
| `tmrHora` | consulta/atualiza hora do servidor e trata próximo turno | manter fonte temporal explícita e sincronizada |
| `tmrRelogio` | incrementa relógio exibido | relógio de UI não pode ser fonte autoritativa |
| `Form_Unload` | verifica rodada ativa e desabilita timers | impedir fechamento inconsistente e cancelar tarefas |
| `cmdDt` | altera data/hora associada ao próximo sorteio sob condições | validar estado e persistir data com parâmetros |
| `cmdProgramaDia` | abre programação modal | tratar resultado como operação separada |

## 3. Máquina de estados proposta

Estados recomendados para o novo domínio:

- `AGUARDANDO_CONFIGURACAO`
- `PRONTO`
- `PREPARANDO_RODADA`
- `AGUARDANDO_HORARIO`
- `EM_CONTAGEM`
- `SORTEANDO`
- `PAUSADO`
- `CANCELANDO`
- `FINALIZANDO`
- `FINALIZADO`
- `ERRO`

Transições de alto nível:

| Origem | Evento | Destino proposto | Pré-condição |
|---|---|---|---|
| AGUARDANDO_CONFIGURACAO | configuração carregada | PRONTO | conexão e configuração válidas |
| PRONTO | iniciar | PREPARANDO_RODADA | autorização legítima e rodada selecionada |
| PREPARANDO_RODADA | servidor confirma | AGUARDANDO_HORARIO | identificador persistido |
| AGUARDANDO_HORARIO | horário alcançado | EM_CONTAGEM | rodada ainda ativa |
| EM_CONTAGEM | servidor confirma início | SORTEANDO | transação concluída |
| SORTEANDO | pausa solicitada | PAUSADO | servidor confirma pausa |
| PAUSADO | retomar | estado operacional anterior | servidor confirma retomada |
| estado operacional | cancelar | CANCELANDO | comando aceito pelo servidor |
| CANCELANDO | confirmação | FINALIZADO | estado persistido |
| SORTEANDO | conclusão do servidor | FINALIZANDO | retorno final válido |
| FINALIZANDO | persistência concluída | FINALIZADO | gravações concluídas |
| qualquer estado ativo | falha irrecuperável | ERRO | registrar correlação e permitir recuperação segura |

A tabela é uma proposta conservadora. O fonte VB6 possui mais caminhos e estados no banco; validar cada transição com as procedures e regras do servidor antes de habilitar em produção.

## 4. Contrato de `sp_SORTEIO`

O comando ADO de `qryBINGO` cria os parâmetros:
- Entrada: `ID_Rodada`, `BolaSorteada`, `Fl_Cancelar`.
- Saída: `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela`, `FimRodada`.

A assinatura acima é a direção indicada no código recuperado. A validação final ainda depende do script SQL da procedure e de confirmar tamanho, precisão, escala, nulabilidade e semântica dos parâmetros no SQL Server.

O novo repositório deve representar saída em um objeto de resultado imutável e tratar execução como operação de escrita/transação, não como consulta sem efeito.

## 5. Riscos técnicos concretos

1. **Reentrada de timers:** o legado desabilita timers no início de callbacks e os reabilita em ramos específicos. A migração precisa de cancelamento e prevenção de callbacks concorrentes.
2. **Relógio:** há leitura de hora do servidor e relógio local de exibição. Não usar relógio da estação para decidir eventos autoritativos.
3. **Estado dividido:** flags em formulário e globais podem divergir. Centralizar estado em um único controlador.
4. **Falha parcial:** várias operações persistem dados e atualizam UI. Usar transações e atualizar a interface somente após confirmação.
5. **Fechamento:** encerrar timers, tarefas assíncronas e conexões de forma ordenada.
6. **Dinheiro:** usar `Decimal`, nunca `float`, para valores de cartela, prêmio e rateios.
7. **SQL dinâmico:** substituir concatenação de valores por parâmetros tipados.
8. **Credenciais:** não copiar configurações embutidas ou valores legados para o novo código; rotacionar os segredos antigos.

## 6. Próximas verificações necessárias

- Obter scripts das procedures e comparar os parâmetros ADO com a definição SQL.
- Obter esquema de tabelas, constraints, índices e triggers.
- Mapear a sequência de chamadas das rotinas de início, pausa, retomada, cancelamento e finalização, validando seus retornos.
- Criar testes de contrato em base descartável com dados sintéticos.
- Substituir ActiveX por widgets Qt e testar encerramento seguro dos timers.

## Conclusão

R62 converteu evidências de eventos e flags do formulário em um modelo de estados explícito, identificou a assinatura ADO de `sp_SORTEIO` e registrou riscos de temporização, relógio, transação e fechamento. O modelo é uma especificação de migração, ainda não uma reprodução validada do comportamento de produção.
