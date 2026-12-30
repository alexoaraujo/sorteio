# Sorteio Qt — shell de auditoria

Aplicação gráfica independente baseada em **PySide6 / Qt 6**.

## Instalação

Em ambiente Python 3.10+:

    python -m pip install -e .
    python -m sorteio_qt

Ou, após instalar o pacote:

    sorteio-qt

## Escopo atual

- Janela Qt com abas de visão geral, evidências e validação.
- Interface explicitamente identificada como shell de auditoria.
- Não pretende reconstruir o designer VB6 original.
- Não contém controles de sorteio inferidos, timers ou chamadas COM.
- Não importa os adapters SQL e não abre conexão com banco.
- Não executa procedures nem altera dados.

O inventário ADO existente em `ado_contracts.py` e `ado_inventory.py` permanece separado da camada gráfica. A aplicação poderá receber componentes de domínio somente após evidência independente dos controles e contratos originais.

## Testes da interface

Após instalar o pacote em ambiente virtual:

    python -m unittest discover -s tests -v

Os testes usam `QT_QPA_PLATFORM=offscreen`, verificam as três abas documentadas e inspecionam o módulo da janela para impedir imports diretos dos adapters SQL. AUD-628 registra 10/10 testes aprovados com Python 3.14.7 e PySide6 6.12.1. A aba Validação também exibe as versões Python, PySide6 e Qt carregadas no processo, por meio de diagnóstico local sem rede ou banco. A execução foi feita com PYTHONPATH apontando para a raiz do repositório e para este diretório.

## Limitações

PySide6 é dependência opcional desta aplicação e não foi adicionado às dependências do pacote headless `reconstruction/sorteio_python`. A interface requer instalação própria. A instalação editável, compilação de bytecode e suíte de testes offscreen foram executadas com sucesso em AUD-628.


## Integração com a reconstrução headless

A aplicação Qt permanece uma camada de apresentação separada. O pacote reconstruction/sorteio_python contém domínio, compatibilidade VB6 e adapters; a GUI não deve importar diretamente repositories nem abrir conexão. Integrações futuras devem ocorrer por serviços de aplicação sem efeitos colaterais na inicialização, mantendo a confirmação explícita para qualquer operação que grave. Os testes estruturais Qt (10/10) e a suíte Python headless com guardas CLI (63/63) foram executados com sucesso em AUD-628.
