# Mapa de dependências — reconstrução preliminar

```text
Sorteio.exe
  ├── MSVBVM60.DLL (runtime VB6)
  ├── ADO / DataEnvironment (strings identificadas)
  ├── conBingo (identificador de conexão)
  ├── SQL Server (strings SQL e RPC embutidos)
  │    ├── tabelas Rodadas / BolasRodada / Cartelas / Jogador / ...
  │    └── dbo.sp_* (procedures referenciadas)
  ├── ctrlCartela15.ocx (controle ActiveX próprio)
  ├── ctrlPainel.ocx (controle ActiveX próprio)
  └── componentes de terceiros listados em INVENTARIO_BINARIOS.md

AlteraConfig.exe
  ├── MSVBVM60.DLL
  └── META.INI (chaves de configuração identificadas)
       └── parâmetros de conexão SQL Server (valores omitidos)
```

## Evidência

- Imports PE dos executáveis e OCXs.
- Strings de ADO, DataEnvironment, conBingo, SQL e nomes dos controles.
- Inventário dos componentes redistribuíveis.

## Limitações

O grafo é uma visão de dependências prováveis. A presença de um nome ou import não prova a execução em tempo de execução. A relação exata de cada formulário, módulo, controle e procedure deve ser confirmada por análise de xrefs e fluxo de chamadas.
