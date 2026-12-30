# AUD-551 — Rastreabilidade entre auditoria MSVBVM60 e projetos VB6/C#/Python

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: b2912247cd0c9844d242c7ccbf0eab13037c9a97

## Objetivo

Identificar se os achados AUD-516 a AUD-550 fornecem evidência aplicável a módulos dos projetos de reconstrução VB6, C# e Python. A revisão é somente documental; não modificar código.

## Arquivos de rastreabilidade examinados

- reconstruction/sorteio_vb6/README.md
- reconstruction/sorteio_vb6/OBJECT_INVENTORY.md
- reconstruction/sorteio_vb6/cSorteioRandomicoState.cls
- reconstruction/sorteio_vb6/frmMain.frm
- reconstruction/sorteio_csharp/README.md
- reconstruction/sorteio_csharp/TRACEABILITY.md
- reconstruction/sorteio_python/README.md
- reconstruction/sorteio_python/TRACEABILITY.md
- reconstruction/sorteio_frame_4d0750/README.md
- reconstruction/sorteio_frame_4d0750/TRACEABILITY.md
- python_qt/ado_contracts.py
- python_qt/ado_inventory.py

Todos foram lidos na branch autorizada. Esta revisão não executou código nem abriu os projetos em IDE/build tools.

## 1. Separação dos domínios de evidência

Os relatórios AUD-516 a AUD-550 investigam o artefato histórico Ghidra de MSVBVM60.DLL, runtime VB6:
- MethCallEngine (RVA 0x103C99);
- ProcCallEngine (RVA 0xFD05D);
- flow 0x103CA2 → 0xFD06C;
- tabelas e metadados internos do projeto Ghidra.

Os projetos de reconstrução do aplicativo Sorteio contêm evidência estática de outro artefato/domínio:
- frame de despacho no executável Sorteio.exe, VA 0x004D0750;
- sequência de bolas e RNG VB6 em outras rotinas do executável/runtime;
- contratos ADO e procedures SQL identificados em callsites do cliente.

Não há, nos relatórios AUD-516–550, correlação de xrefs, callsites ou dados que conecte MethCallEngine/ProcCallEngine a uma classe, formulário, método ou regra de negócio específica do aplicativo Sorteio. Não tratar RVA da MSVBVM60.DLL como VA do Sorteio.exe.

## 2. Matriz por projeto

| Projeto/arquivo | Evidência atualmente documentada | Relação com AUD-516–550 | Decisão |
|---|---|---|---|
| VB6 frmMain.frm | Shell neutro sem regras ou controles | Nenhuma relação demonstrada | Não alterar |
| VB6 cSorteioRandomicoState.cls | DTO parcial: ID_Rodada, QtBolaSorteada, NBolaAtual; mapa estático AUD-328/AUD-369 | Nenhuma evidência nova sobre esses membros | Não alterar |
| VB6 OBJECT_INVENTORY.md | Inventário nominal de objetos decompilados, sem declarações/controles/eventos completos | Nenhuma relação demonstrada | Não criar formulários/classes adicionais |
| C# Frame40750Dispatch.cs | Classificador parcial DWORD para VA 0x004D0750 | AUD-516–550 analisam runtime MSVBVM60, não o frame do app | Não alterar |
| C# LegacyBallSequence.cs / LegacyVb6Random.cs | Sequência 1..90 e RNG com evidências AUD-370/376/378/379 | Nenhum novo dado sobre RNG ou sequência | Não alterar |
| C# Database adapters | Adaptadores tipados para procedures identificadas; execução SQL não realizada | AUD-516–550 não validam schema ou procedures do banco Sorteio | Não alterar |
| Python dispatch/sequence/RNG | Espelha fatias de comportamento com matrizes de evidência próprias | Nenhum novo dado funcional aplicável | Não alterar |
| Python ado_contracts.py / ado_inventory.py | Contratos/binders ADO extraídos estaticamente de callsites do cliente | AUD-516–550 não acrescentam parâmetros ou semântica ADO | Não alterar |
| reconstruction/sorteio_frame_4d0750 | C, C# e Python para despacho DWORD; efeitos dos ramos permanecem unknown | Sem correlação nova | Não alterar |

## 3. Evidência suficiente versus lacunas

### Evidência suficiente para preservar o estado atual
- A documentação VB6 afirma expressamente que frmMain é shell neutro e que cSorteioRandomicoState é DTO parcial.
- As matrizes C#/Python atribuem o classificador DWORD a instruções no VA 0x004D1845–0x004D1868 do executável Sorteio.
- As matrizes separam o comportamento comprovado dos destinos dos efeitos desconhecidos dos ramos.
- As implementações de sequência/RNG remetem a auditorias próprias e vetores determinísticos.
- Os adaptadores ADO remetem a parâmetros e callsites do cliente, sem executar SQL.

### Lacunas que impedem atualizações
- Não há ownership de 0xFD06C no banco Ghidra.
- MethCallEngine e ProcCallEngine continuam unavailable no relatório histórico.
- Não há pseudocódigo recuperado dessas duas funções.
- Não há correlação entre os endereços da MSVBVM60.DLL e os arquivos-fonte do aplicativo.
- A análise não revela novos controles, eventos, contratos COM, parâmetros ADO, tipos de campos, regras de negócio ou procedimentos SQL do aplicativo.

## 4. Decisão de atualização

Nenhum arquivo VB6, C# ou Python deve ser alterado com base em AUD-516 a AUD-550. Fazer isso misturaria a auditoria do runtime MSVBVM60 com a reconstrução do executável Sorteio e extrapolaria a evidência.

Os projetos permanecem nos estados documentados em seus próprios READMEs e TRACEABILITY:
- VB6: esqueleto isolado e DTO parcial;
- C#: reconstrução incremental de fatias documentadas;
- Python: reconstrução incremental de fatias documentadas;
- nenhuma equivalência integral alegada.

Uma futura atualização exige evidência específica do artefato de origem e correspondência direta com o módulo de destino. Para o VB6, isso pode incluir declarações/formularios originais ou contratos de eventos/COM comprovados. Para C#/Python, exige disassembly/callsite e testes de contrato pertinentes ao mesmo comportamento.

## 5. Segurança e integridade

Nenhum arquivo de código foi alterado. Nenhum build/teste foi executado nesta etapa. Nenhum executável Sorteio.exe foi iniciado. Nenhuma DLL/OCX/ActiveX foi carregada. Nenhum banco foi acessado. Nenhuma operação SQL/DML foi realizada. Nenhum DBHandle/ProgramDB foi instanciado. A branch main não foi modificada.

## Conclusão

A matriz de rastreabilidade existe e delimita claramente os projetos, mas os achados recentes sobre as funções internas de MSVBVM60 não fornecem evidência suficiente para atualizar VB6, C# ou Python. A decisão correta é preservar o código atual e manter HOLD para a recuperação das duas funções indisponíveis e para a semântica de 0xFD06C.

## Próxima etapa — AUD-552

Verificar se os relatórios e artefatos de auditoria do runtime MSVBVM60 contêm pseudocódigo, disassembly ou xrefs adicionais para MethCallEngine/ProcCallEngine além dos exports dos shards já examinados. Usar apenas evidências já preservadas no repositório; não reexecutar Ghidra, não carregar DLL e não fazer nova varredura remota onerosa. Se não houver material novo, registrar que o conjunto disponível está esgotado para esta linha de investigação.
