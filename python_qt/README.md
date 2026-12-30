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

## Limitações

PySide6 é dependência opcional desta aplicação e não foi adicionado às dependências do pacote headless `reconstruction/sorteio_python`. A interface requer instalação própria. A validação de execução/build Qt deve ser registrada separadamente quando executada em ambiente com PySide6 e Qt 6 disponíveis.
