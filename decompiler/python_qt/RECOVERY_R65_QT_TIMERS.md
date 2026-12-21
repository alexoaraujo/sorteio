# R65 — camada de temporizadores Qt e ciclo de vida

Data: 2026-12-21  
Branch: `decompiler`

## Artefato criado

`decompiler/python_qt/qt_timer_adapter.py` implementa um adaptador opcional PySide6 com quatro timers:
- relógio visual: 1.000 ms;
- agenda/contagem: 1.000 ms;
- tick de sorteio: 4.000 ms;
- atualização temporal/servidor: 10.000 ms.

Os intervalos reproduzem os valores declarados no formulário VB6 analisado, mas não provam equivalência de agenda ou timing real. O adaptador só dispara callbacks fornecidos pela aplicação; não executa SQL, não gera bolas e não implementa regras de negócio.

## Regras de integração

1. Os callbacks devem ser curtos e não bloqueantes. Operações SQL devem ser executadas em worker/thread apropriada, devolvendo resultado ao thread da UI.
2. A UI deve habilitar/desabilitar timers a partir do estado do `RoundCoordinator`, não de flags globais paralelas.
3. Em Pause, Cancel, erro e fechamento, parar os timers pertinentes e impedir callback pendente de alterar uma tela destruída.
4. Ao encerrar a janela, chamar `shutdown()`; ele para, desconecta e agenda remoção dos timers.
5. Não usar timer local como fonte autoritativa de horário; consultar relógio do servidor por serviço assíncrono e validar o timestamp retornado.

## Limitações

PySide6 não foi instalado nem executado neste ambiente. O adaptador foi publicado como código-fonte, sem validação de runtime. A aplicação ainda precisa de uma janela Qt, workers, sinais de resultado e testes de ciclo de vida.

## Próxima etapa

R66: criar testes de contrato para os parâmetros ADO e um modelo de falhas/timeouts com idempotência, sem inventar corpo de procedure. A implementação SQL concreta continua bloqueada até obtenção do T-SQL/backup correspondente.
