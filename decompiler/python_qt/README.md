# Protótipo Python/Qt — migração do Sorteio

Este pacote separa o domínio e a orquestração das telas VB6. É uma base de engenharia e testes, não um substituto homologado do executável legado.

## Estrutura

- `sorteio_domain.py`: estados, eventos, transições e tipos do domínio.
- `ports.py`: contratos canônicos de autorização, relógio, repositório da rodada, programação e política monetária.
- `ports_v2.py`: reexportação temporária para compatibilidade; novas dependências devem importar de `ports.py`.
- `round_coordinator.py`: coordenação de estados e chamadas abstratas ao repositório.
- `ado_contracts.py`: inventário estático dos parâmetros ADO conhecidos.
- `qt_timer_adapter.py`: adaptador opcional de temporizadores PySide6.
- `tests/`: testes unitários sem SQL Server, COM, VB6 ou credenciais.

## Executar testes

Na raiz do repositório, com Python 3.11:

```bash
PYTHONPATH=decompiler python -m unittest discover -s decompiler/python_qt/tests -v
python -m compileall -q decompiler/python_qt
```

PySide6 não é necessário para os testes de domínio. A execução de timers/GUI requer instalação e homologação separadas.

## Limites e segurança

- Não contém senha mensal, algoritmo de autorização, credenciais ou mecanismo para ignorar validação.
- A autorização é uma dependência obrigatória e deve ser implementada por serviço legítimo independente.
- Não conecta ao SQL Server e não executa procedures.
- Não implementa a regra aleatória do sorteio nem reproduz integralmente o comportamento VB6.
- O contrato ADO é evidência estática; validar contra a definição SQL correspondente antes de escrever um adaptador.
- Não usar em produção antes de testes de integração em ambiente descartável, revisão transacional, recuperação após falha e homologação funcional.

## Próximas dependências

1. Scripts oficiais das procedures e esquema da base correspondente.
2. Política transacional, idempotência e recuperação de chamadas com resultado ambíguo.
3. Adaptador SQL parametrizado em homologação isolada.
4. Substituição dos controles ActiveX por widgets Qt.
5. Testes de integração com dados sintéticos e autorização válida.
