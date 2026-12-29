# AUD-361 — Expansão da reconstrução para C# e Python

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Escopo:** reconstrução estática parcial do frame VA `0x004D0750`.

## Objetivo

Corrigir a representação do operando de controle e criar dois projetos independentes, um em C# e outro em Python, mantendo a rastreabilidade para o disassembly da AUD-360.

## Correção na base C

O protótipo e a implementação foram atualizados de `int32_t` para `uint32_t`. O operando observado é DWORD; a mudança explicita o domínio de 32 bits sem sinal. Os valores comparados (3, 4 e 5) e os quatro destinos permanecem idênticos.

## Projeto C#

Criado `reconstruction/sorteio_csharp/`: projeto executável .NET 8, enumeração com nomes neutros baseados nos endereços, classificador `uint`, opção `--self-test` com seis casos (incluindo `uint.MaxValue`), README e matriz de rastreabilidade.

## Projeto Python

Criado `reconstruction/sorteio_python/`: pacote instalável via `pyproject.toml`, módulo com enumeração e classificador, validação de intervalo DWORD (0 a `0xFFFFFFFF`), testes `unittest` para valores explícitos, caso padrão, limites e tipos inválidos, README e matriz de rastreabilidade.

A validação de argumentos Python é uma proteção da nova API, não uma afirmação sobre o executável VB6 original.

## Tabela comum implementada

| DWORD | Destino VA |
|---:|---:|
| 3 | `004D1872` |
| 4 | `004D19D6` |
| 5 | `004D19E7` |
| outro | `004D19F6` |

## Limites técnicos

Não foram inventados nomes de negócio para o DWORD, slots COM `+0x1C`/`+0x44`, helpers IAT, HRESULT ou estruturas de argumentos. Os efeitos dos blocos continuam fora das três implementações. Os testes e builds **não foram executados** nesta sequência; foram apenas adicionados como artefatos. Nenhum binário original foi executado, nenhum banco acessado, nenhum ActiveX registrado/carregado e nenhum deploy realizado.

## Estado Git

Todos os arquivos foram gravados na branch de auditoria. `main` não foi modificada nem promovida nesta sequência. O histórico anterior de main contém o evento transitório documentado na AUD-359; esta auditoria não o apaga nem o reescreve.

## Próxima prioridade

Resolver por evidência PE/Ghidra os imports IAT ainda não nomeados (`0040107C`, `004010A8`, `004010E0`, `0040104C`, `00401288`) e aprofundar os contratos dos slots antes de expandir o código nas três linguagens.
