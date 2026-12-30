# AUD-428 — Referências estáticas aos globais ED3C/ED40 no MSVBVM60

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Objetivo

Dar continuidade ao rastreamento dos globais absolutos `0x6610ED3C` e `0x6610ED40`, identificados em AUD-426/AUD-427 como flags inicializadas por uma rotina que consulta `KERNEL32!GetVersion`.

## Método

Análise estática da cópia empacotada `D:\PROJETO-AUDITORIA\original\Loto\Decompiler\Sorteio\MSVBVM60.DLL`, sem carregar ou executar a DLL.

A primeira varredura por operandos Capstone em linear sweep desde o início da seção não encontrou referências. A inspeção dos bytes mostrou que o início da seção contém regiões que não podem ser assumidas como um único fluxo linear de instruções. O procedimento foi corrigido: localizar ocorrências dos DWORDs little-endian na seção executável e validar o contexto de cada ocorrência com desassemblagem local, conferindo limites e operandos das instruções.

## Referências confirmadas a ED3C

Foram validadas instruções que leem `[0x6610ED3C]` nos seguintes endereços:

| VA | Instrução |
|---|---|
| `0x660CCDEE` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660CD332` | `cmp dword ptr [0x6610ED3C], edi` |
| `0x660CD38A` | `cmp dword ptr [0x6610ED3C], edi` |
| `0x660CDA0D` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660CDB73` | `cmp dword ptr [0x6610ED3C], edi` |
| `0x660D1D04` | `cmp dword ptr [0x6610ED3C], ebx` |
| `0x660DD141` | `cmp dword ptr [0x6610ED3C], ebx` |
| `0x660DD1AC` | `cmp dword ptr [0x6610ED3C], ebx` |
| `0x660DF17D` | `cmp dword ptr [0x6610ED3C], 0` |
| `0x660E105E` | `cmp dword ptr [0x6610ED3C], edi` |
| `0x660E11EF` | `cmp dword ptr [0x6610ED3C], ebx` |
| `0x660E12F4` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660E13AA` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660E1460` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660E14FF` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660E1642` | `cmp dword ptr [0x6610ED3C], eax` |
| `0x660E16A1` | `cmp dword ptr [0x6610ED3C], eax` |
| `0x660E1702` | `cmp dword ptr [0x6610ED3C], esi` |
| `0x660E1794` | `cmp dword ptr [0x6610ED3C], edi` |
| `0x660E1C9A` | `cmp dword ptr [0x6610ED3C], edi` |
| `0x660E4009` | `mov eax, dword ptr [0x6610ED3C]` |

Esses endereços demonstram múltiplos pontos de leitura do global. A comparação, isoladamente, não identifica a semântica de cada rotina nem o efeito funcional de cada ramo. Em particular, não se deve chamar a flag de “modo de compatibilidade X” sem recuperar os contratos e fluxos consumidores.

## Referências a ED40

Na seção executável `.text`, foram confirmadas, nesta passagem:

- `0x66004F4D`: `mov dword ptr [0x6610ED40], 1` — escrita no ramo de comparação de versão já documentado em AUD-427.
- `0x6602035F` não é uma referência de memória: a ocorrência do padrão DWORD está dentro de bytes de instruções vizinhas.
- A ocorrência em `0x66004F26` também não constitui leitura de ED40; o contexto decodificado não apresenta esse endereço como operando de memória.

O write em `0x6602035F` não foi validado por esta passagem como instrução de escrita em ED40; o bloco de AUD-427 documenta a escrita real em `0x6602035E`/instrução iniciada em `0x66020359`, que deve ser consultada no relatório anterior. Não há, neste relatório, inventário conclusivo de todos os leitores de ED40.

## Falsos positivos e limites

A varredura por padrão binário encontrou ocorrências que não eram operandos de memória, incluindo DWORDs embutidos em imediatos e bytes de instruções de salto. Esses casos foram excluídos da lista de consumidores confirmados.

A desassemblagem local recupera a instrução que contém a referência, mas não reconstrói automaticamente limites de funções, chamadores, tabelas de inicialização ou significado dos ramos. Ainda é necessário:
1. delimitar as rotinas consumidoras e seus chamadores;
2. rastrear leituras de ED40 com a mesma validação de fronteiras;
3. localizar os escritores e leitores de TLS+0x44;
4. relacionar, sem pressupor equivalência, os callsites de `VirtualProtect` em `0x66004A9F` e `0x660E401F`.

## Segurança e escopo

Somente leitura estática de bytes e desassemblagem. Nenhum EXE/DLL foi carregado ou executado; nenhum banco acessado; nenhum SQL/DML executado; nenhuma alteração em `main`, merge ou promoção de branch.
