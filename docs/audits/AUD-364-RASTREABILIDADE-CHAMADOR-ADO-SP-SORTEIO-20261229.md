# AUD-364 — Rastreabilidade do chamador ADO de sp_SORTEIO

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** reconciliar a primeira fatia dos adaptadores C#/Python com evidência estática do cliente VB6.

## 1. Evidência do binder VB6

O inventário versionado em `python_qt/ado_inventory.py` declara:

- comando `sp_SORTEIO`;
- `CommandType=4` (ADO `adCmdStoredProc`);
- binder VA `0x0049EF10`;
- evidência apontada: `PARAMETROS_ADO.csv` e copyback dos quatro outputs.

Isto confirma que o cliente legado possui um caminho ADO de execução de procedure e que o binder faz retorno de quatro outputs. Não confirma, por si só, a ordem exata dos parâmetros, o tipo ADO de cada argumento, a origem dos valores nem a tela/evento que chama o binder.

O próprio `ado_inventory.py` importa `python_qt.ado_contracts`, mas esse módulo não está presente no caminho consultado da branch. O inventário, isoladamente, não é uma fonte executável nem suficiente para validar todos os parâmetros.

## 2. Assinatura SQL e adaptadores

A definição SQL exportada para `dbo.sp_SORTEIO` registra três entradas e quatro saídas:

| Parâmetro | Tipo SQL | Direção |
|---|---|---|
| @Id_Rodada | int | entrada |
| @BolaSorteada | tinyint | entrada |
| @Cancelar | int | entrada |
| @Cd_Jogada | int | saída |
| @Qt_JogadoresParaBater | int | saída |
| @Cartela | varchar(255) | saída |
| @FimRodada | smallint | saída |

Os adaptadores C# e Python chamam a procedure diretamente e declaram esses tipos/direções. Python faz a captura por variáveis T-SQL de saída em um único batch parametrizado. C# usa parâmetros ADO.NET tipados.

## 3. Limite de equivalência

A correspondência entre o inventário ADO e a assinatura SQL ainda não prova que os três valores de entrada enviados pelos novos CLIs são derivados das mesmas variáveis/controles que o VB6 usa. Também não prova que os novos CLIs reproduzem as mesmas condições de guarda, sequência de eventos, tratamento de erros ou política de transação do formulário original.

O binder VA `0x0049EF10` é um endereço do módulo VB6, não o endereço do frame `0x004D0750`. Não atribuir o binder ao frame 004D0750 sem xref/callgraph direto.

## 4. Estado do trabalho

- Contrato SQL tipado implementado nos dois projetos.
- Testes Python unitários/contratuais passaram em staging remoto, sem conexão SQL.
- Build C# executado em staging remoto com .NET SDK 10.0.405: sucesso, 0 avisos e 0 erros, compilando o target net8.0.
- Self-test C# executado com `DOTNET_ROLL_FORWARD=Major` porque o dispositivo tem apenas runtime .NET 10.0.16 instalado; resultado: `OK: 6 casos de classificação`. O target do projeto continua net8.0; o runtime .NET 8 ainda não está instalado no dispositivo.
- Python: repetição dos testes no staging remoto: 7/7 passaram.
- Nenhuma procedure executada; nenhuma gravação de banco realizada.
- A tentativa anterior de busca automatizada recursiva no staging remoto expirou; nenhum resultado dessa execução foi usado como evidência. A sessão remota voltou a responder e os builds/testes acima foram executados separadamente.

## 5. Próxima sequência

1. Recuperar `PARAMETROS_ADO.csv` e `ado_contracts.py` do artefato-fonte que originou `python_qt/ado_inventory.py`.
2. Localizar a chamada efetiva ao binder `0x0049EF10` e rastrear a origem dos três argumentos e quatro outputs.
3. Correlacionar o chamador com formulários/eventos e com o fluxo de controle do executável.
4. Executar build C# e self-test em ambiente isolado, quando o dispositivo remoto responder.
5. Só então iniciar integração em SQL Server de teste com esquema dbBingo e dados sintéticos.

## 6. Fontes internas

- `python_qt/ado_inventory.py` na branch de auditoria.
- DDL exportado de `dbo.sp_SORTEIO`, reconciliado em AUD-363.
- Adaptadores `reconstruction/sorteio_csharp` e `reconstruction/sorteio_python`.
- Relatório AUD-363.
