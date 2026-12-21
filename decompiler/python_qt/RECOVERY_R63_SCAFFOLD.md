# R63 — scaffold Python para domínio e orquestração

Data: 2026-12-21  
Branch: `decompiler`

## Arquivos adicionados

- `decompiler/python_qt/sorteio_domain.py`: enums de estado/evento, máquina de transições, contexto de rodada e tipos para comando/resultado.
- `decompiler/python_qt/ports.py`: portas abstratas para autorização, relógio e persistência.
- `decompiler/python_qt/ports_v2.py`: contratos de repositório necessários ao coordenador.
- `decompiler/python_qt/round_coordinator.py`: orquestração protegida por lock para preparar, pausar, retomar, cancelar e finalizar uma rodada.
- `decompiler/python_qt/tests/test_sorteio_domain.py`: testes unitários básicos para transições e Decimal.
- `decompiler/python_qt/README.md`: limites e próximos passos.

## Decisões de segurança e arquitetura

- A autorização legítima é dependência obrigatória (`AuthorizationPort`). O controlador chama a validação antes de preparar a rodada; não existe implementação local de bypass.
- Não foram incluídos credenciais, senha mensal, algoritmo de autorização, SQL executável ou lógica de sorteio.
- O repositório SQL é apenas interface. Nenhuma procedure é chamada e nenhum banco é acessado.
- O controlador é independente de Qt. A futura camada Qt deverá apenas encaminhar sinais/slots para o coordenador e usar QTimer cancelável.
- Valores monetários usam Decimal no domínio.

## Validação

Os arquivos foram publicados no GitHub, mas não foram executados no ambiente de CI nem testados contra SQL Server. A máquina de estados é um esqueleto de migração; suas transições devem ser reconciliadas com o comportamento do servidor e com testes em base descartável antes de uso real.

## Limitações conhecidas

O modelo atual representa um caminho feliz simplificado. Faltam: persistência de contexto após reinício, tratamento de timeout com resultado ambíguo, compensação/recuperação de falha parcial, outbox/idempotency key, mapeamento completo de status do servidor, e adaptação de timers Qt. Não classificar este scaffold como versão funcional.
