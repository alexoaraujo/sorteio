# AUD-569 — Suficiência da linha body ownership e paridade das reconstruções independentes

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 953ce7233d368e5e38cda87def80d715f45fb4f9

## Objetivo

Encerrar a repetição de análise estática da linha body ownership de MSVBVM60 e verificar uma frente independente que pode ser auditada com evidência já preservada: paridade do classificador de DWORD do frame 0x004D0750 entre C, C# e Python, sem executar o binário ou os projetos.

## Parte A — Critérios que podem mudar HOLD para body ownership

A linha Ghidra só deve reabrir quando houver uma destas novas evidências materiais:
1. autorização específica para recuperar bytes dos artefatos históricos Actions, com validação SHA-256 e custódia conforme AUD-556/557/558;
2. cópia descartável do projeto Ghidra com autorização específica para inspeção adicional e procedimento de segurança aprovado;
3. leitor de banco independente, validado contra formato/schema reais, sem upgrade/repair, com preservação dos registros brutos e revisão independente;
4. export adicional que contenha os registros Symbols, Function Data, SCOPE ADDRESSES, ADDRESS MAP, Program Data Map e metadados de overlays, gerado por processo autorizado que não viole a proibição de carregar a DLL.

Nenhuma dessas condições foi criada por esta etapa. A disponibilidade de artefatos por metadados não é autorização de download. Não há mais ganho em repetir a leitura dos mesmos fontes estáticos Ghidra 12.2 sem dados reais novos.

## Parte B — Paridade estática do classificador 0x004D0750

Arquivos examinados na branch autorizada:
- reconstruction/sorteio_frame_4d0750/include/frame_4d0750_dispatch.h
- reconstruction/sorteio_frame_4d0750/src/frame_4d0750_dispatch.c
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Frame40750Dispatch.cs
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/dispatch.py
- reconstruction/sorteio_python/tests/test_dispatch.py
- reconstruction/sorteio_frame_4d0750/README.md
- reconstruction/sorteio_frame_4d0750/TRACEABILITY.md

### Evidência de origem

A matriz AUD-359/360 e o disassembly dirigido documentam:
- DWORD igual a 3 → VA 0x004D1872;
- DWORD igual a 4 → VA 0x004D19D6;
- DWORD igual a 5 → VA 0x004D19E7;
- demais valores DWORD → VA 0x004D19F6.

### Resultado da revisão estática

| Propriedade | C | C# | Python |
|---|---|---|---|
| Tipo de entrada | uint32_t | uint | int validado como uint32 |
| 3 → 0x004D1872 | Sim | Sim | Sim |
| 4 → 0x004D19D6 | Sim | Sim | Sim |
| 5 → 0x004D19E7 | Sim | Sim | Sim |
| default → 0x004D19F6 | Sim | Sim | Sim |
| Efeitos dos blocos implementados | Não | Não | Não |
| Semântica de negócio inventada | Não | Não | Não |

O C usa constantes UINT32_C. O C# usa switch expression sobre uint. Python valida tipo/faixa e rejeita bool, não inteiro e valores fora de uint32; essa validação é proteção da API nova, não comportamento atribuído ao executável original.

O teste Python cobre os valores observados, ramo padrão, extremos uint32, rejeição de faixa e rejeição de tipos inadequados. Os testes não foram executados nesta auditoria.

Não foi localizado teste C# na árvore consultada nesta etapa. O README C# documenta modo --self-test, mas não foi executado. Nenhum build/teste foi realizado agora.

## Parte C — Estado VB6 e contratos ADO

Arquivos examinados:
- reconstruction/sorteio_vb6/frmMain.frm;
- reconstruction/sorteio_vb6/cSorteioRandomicoState.cls;
- reconstruction/sorteio_vb6/OBJECT_INVENTORY.md;
- python_qt/ado_contracts.py;
- python_qt/ado_inventory.py;
- TRACEABILITY.md dos projetos C# e Python.

VB6 permanece deliberadamente um shell frmMain e um DTO parcial com ID_Rodada, QtBolaSorteada e NBolaAtual. O inventário de objetos não contém declarações completas, controles ou eventos e não autoriza criar formulários vazios ou módulos inventados.

Os contratos ADO Python descrevem parâmetros/callsites extraídos estaticamente, sem conexão ou execução SQL. A linha MSVBVM60 de MethCallEngine/ProcCallEngine não acrescenta contratos COM, ADO ou semântica ao aplicativo.

## Decisão de atualização dos projetos

- C: paridade estática confirmada para o classificador.
- C#: paridade estática confirmada para o classificador; self-test documentado, não executado.
- Python: paridade estática confirmada e testes existentes cobrem casos essenciais; não executados.
- VB6: manter shell e DTO parcial; não criar objetos sem fonte/declarações.
- ADO: manter contratos existentes; não executar SQL nem acessar produção.

Nenhum arquivo de código foi alterado. A revisão confirma a implementação existente, mas não justifica nova mudança funcional.

## Decisão operacional

A investigação Ghidra de body ownership fica em HOLD aguardando evidência material nova. Não repetir buscas estáticas de mesmo escopo. A frente independente de despacho 0x004D0750 está consistente entre C/C#/Python no nível do classificador, sem equivalência funcional integral alegada.

## Segurança e integridade

Nenhum executável foi iniciado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum banco foi acessado. Nenhuma operação SQL/DML foi realizada. Nenhum workflow foi executado. Nenhum build/teste foi executado nesta etapa. Nenhum código VB6/C#/Python/C foi alterado. A branch main não foi modificada.

## Próxima etapa — AUD-570

Revisar os contratos ADO compartilhados em C# e Python e suas evidências de origem para identificar divergências documentais já conhecidas, especialmente tipos/tamanhos OUTPUT, sem conectar ao banco nem executar SQL. A frente ADO é independente da linha Ghidra e pode avançar com callsites e definições SQL preservadas.
