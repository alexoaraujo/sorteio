# AUD-598 — Inventário de workflows e risco de execução durante validação

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: fd7863421fff0a4ff365462390becccf41e99d3d

## Objetivo

Identificar workflows GitHub Actions presentes na branch autorizada e avaliar se algum pode ser usado para validar Python/C# sem executar runtime legado ou acessar banco.

## Inventário

A pasta .github/workflows contém um único arquivo:
- .github/workflows/REA-MSVBVM60-REV32-BH.yml
- blob SHA: 63d344ed01cb474ebcced408b112c0e06fec8e77

Não há workflow dedicado a pytest/unittest, dotnet build ou self-test C#.

## Triggers

O workflow existente é acionado por:
- workflow_dispatch;
- push na branch decompiler, limitado ao próprio workflow e dois scripts específicos.

Ele não é um workflow de teste da branch autorizada docs/aud-242-form-descriptor-20261228. Não há trigger de push para a branch de auditoria.

## Ações executadas pelo workflow

O job:
1. faz checkout explícito da branch decompiler;
2. instala Python 3.12 e JDK 25;
3. restaura o projeto Ghidra histórico;
4. instala Ghidra 12.2;
5. copia o projeto para project-work;
6. invoca analyzeHeadless com -process MSVBVM60.DLL e -noanalysis;
7. executa REV32BHReadback.java;
8. publica artefatos.

O argumento -noanalysis não evita abrir/processar o programa. O workflow carrega MSVBVM60.DLL no Ghidra. Isso viola as restrições atuais de não carregar DLL/runtime legado e não deve ser executado nesta linha de trabalho.

## Decisão

Não usar o workflow existente para validar Python/C#. Não disparar workflow_dispatch, não alterar trigger, não executar workflow na branch decompiler e não tentar adaptar esse workflow sem autorização específica.

A validação Python/C# deve ocorrer em staging isolado conforme AUD-595, por comandos diretos, depois de autorização operacional. Não há CI existente que execute esses testes com segurança.

## Segurança e integridade

Nenhum workflow foi disparado. Nenhuma DLL foi carregada. Nenhum Ghidra foi instalado/executado. Nenhum build/teste foi executado. Nenhuma conexão SQL foi aberta. Nenhum arquivo de workflow foi alterado.

## Próxima etapa — AUD-599

Consolidar o inventário de workflows, os comandos seguros de validação e a proibição de executar o único workflow existente. Registrar que a validação atual depende de staging manual autorizado, sem modificar workflows. Manter HOLD para execução.
