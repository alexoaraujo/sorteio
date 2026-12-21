# R67 — revisão estrutural do protótipo Python/Qt

Data: 2026-12-21  
Branch: `decompiler`

## Revisão realizada

- Conferida a separação entre domínio, portas de infraestrutura, coordenador e temporizadores Qt.
- Corrigidos imports do coordenador/portas para imports relativos ao pacote.
- Adicionadas pré-condições em Pause, Resume e Cancel antes de chamar o repositório, evitando efeitos externos quando o estado local não permite a operação.
- Mantida a autorização legítima como dependência obrigatória antes da preparação da rodada.
- Mantida a ausência deliberada de implementação SQL, segredo, algoritmo de autorização e gerador de bolas.

## Estrutura atual

| Arquivo | Responsabilidade |
|---|---|
| `sorteio_domain.py` | estados, eventos, contexto, tipos e transições |
| `ports.py` / `ports_v2.py` | interfaces abstratas para infraestrutura |
| `round_coordinator.py` | orquestração protegida por lock |
| `qt_timer_adapter.py` | ciclo de vida dos QTimers |
| `ado_contracts.py` | assinatura ADO estática de sp_SORTEIO |
| `tests/test_sorteio_domain.py` | testes básicos de estado e Decimal |
| `tests/test_ado_contracts.py` | testes da assinatura ADO |
| `README.md` | limites e instruções |

## Limitações detectadas

1. Os testes ainda não foram executados. Não há evidência de CI verde.
2. O coordenador não possui persistência de recuperação após reinício.
3. Timeout depois de uma escrita pode deixar resultado ambíguo; falta chave de idempotência fornecida/aceita pelo servidor.
4. As transições propostas ainda não foram validadas contra os corpos T-SQL.
5. O temporizador Qt foi publicado, mas PySide6 não foi instalado nem testado.
6. O adaptador SQL real permanece bloqueado pela ausência das procedures e do banco operacional consultável.

## Critério de aceite para sair de protótipo

- importar todos os módulos como pacote;
- executar a suíte de testes em Python 3.10+;
- validar cada transição com fixtures;
- executar testes de contrato em cópia descartável;
- demonstrar atomicidade/idempotência das procedures;
- validar autorização legítima e relógio de servidor;
- realizar teste de stress de timers e fechamento da janela;
- homologar com dados sintéticos antes de qualquer produção.

## Resultado

**R67: protótipo estrutural publicado; execução e equivalência funcional ainda não validadas.** Não anunciar como aplicação pronta nem substituir o executável legado neste estágio.
