# AUD-625 — Base inicial da aplicação Python com Qt
Data: 2026-12-30

## Objetivo
Criar uma camada gráfica independente em Python/Qt, sem misturar a interface com o pacote headless de reconstrução, o inventário ADO ou os adapters SQL.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `06bc26deb8865ac1419c07d669933cfca9719aa4`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Implementação adicionada
Diretório `python_qt/`:
- `pyproject.toml`: PySide6 `>=6.7,<7`, Python `>=3.10`, entry point `sorteio-qt`. Blob `75a4a976a1bbfcc9d943a75bc84569aaa39abfb7`.
- `sorteio_qt/__init__.py`: versão `0.1.0`. Blob `330708a96ec1fbe5fd5c2491f595c53a82bc5a35`.
- `sorteio_qt/__main__.py`: cria QApplication e MainWindow. Blob `91f726b22f1ec461c3764a6f29a73c362055a0c8`.
- `sorteio_qt/window.py`: janela principal e três abas (Visão geral, Evidências, Validação). Blob `4d0103aa6c709e539a8c47afdcb99244b57ebfb7`.
- `README.md`: instalação, escopo e limitações. Blob `9ae4cb154c8ad7ef63dc623bba6668a88c485845`.

As cinco gravações foram feitas sequencialmente, sempre na branch autorizada. O último commit da implementação Qt é `b28125e3894f5c107ed57aac17026a4ff307e863`. Os arquivos foram relidos por GitHub e os hashes/contagens confirmados.

## Decisões de arquitetura
- PySide6 é dependência opcional e isolada; não foi adicionada ao pacote headless `reconstruction/sorteio_python`.
- O inventário `ado_contracts.py`/`ado_inventory.py` permanece separado.
- A janela não importa nem instancia `SorteioRepository` ou `RoundLifecycleRepository`.
- Não existem botões para executar sorteio, cancelar rodada ou gravar dados.
- A interface declara que não é o designer VB6 original. Os controles, timers, eventos e semânticas COM não recuperados não foram inventados.
- O shell apresenta o estado documentado da auditoria; não executa automaticamente testes nem SQL.

## Validação
Readback GitHub dos cinco arquivos de implementação confirmado. **Não foi possível executar instalação, importação ou inicialização da GUI nesta etapa**, pois a quota operacional do Desktop Commander está esgotada. PySide6/Qt não foi validado em runtime. Não declarar build ou teste Qt aprovado.

## Segurança
Nenhuma conexão SQL/Neon foi aberta; nenhuma procedure ou DML foi executado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhum Registry ou workflow foi alterado. Nenhum código de produção Python/C#/VB6 foi modificado nesta etapa; foram adicionados apenas arquivos do shell gráfico.

## Próximos passos
1. Em ambiente com quota disponível, instalar `python_qt` em ambiente virtual isolado e executar `python -m compileall -q sorteio_qt`.
2. Executar testes de importação e inicialização Qt em modo offscreen, sem conexão SQL.
3. Criar testes automatizados para a composição das três abas e a ausência de adapters SQL no grafo de imports.
4. Só adicionar widgets de negócio após recuperar designer, propriedades, eventos e contratos independentes do VB6.

## Conclusão
Existe agora uma base executável planejada para aplicação Python com PySide6, mas a execução real ainda não foi verificada. A separação entre GUI, inventário ADO e adapters SQL foi mantida; o shell é somente de auditoria e não reivindica paridade visual ou funcional com o VB6.
