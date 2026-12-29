# AUD-285 — Referências de código ao bloco opaco 004185A8 e ao payload 004185AC

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes

## 1. Escopo

Continuação das pendências sobre a região adjacente à sequência UTF-16LE documentada na AUD-260. Foi feita nova varredura integral de referências DWORD absolutas para `004185A8` e `004185AC`, seguida de inspeção dos bytes nos sete locais referenciadores.

## 2. Delimitação física

Em `004185A4` há um registro textual curto:
- DWORD de comprimento `00000002`;
- dois bytes UTF-16LE `31 00` (texto `1`);
- terminador zero.

Em `004185A8` começa outro registro físico:
- DWORD `00000031` (49 decimal);
- payload de 49 bytes em `004185AC–004185DC`.

O payload não forma texto ANSI legível nem texto UTF-16LE no exame direto. A string `txtHr_IniSorteio` começa separadamente em `004185FC); não pertence aos 49 bytes iniciados em `004185AC`.

## 3. Referências DWORD absolutas encontradas

A varredura do arquivo encontrou cinco referências para o início do registro `004185A8`:

| Local referenciador | Valor apontado |
|---|---:|
| 0047EC7D | 004185A8 |
| 0047ECDB | 004185A8 |
| 00481FAB | 004185A8 |
| 0048FB05 | 004185A8 |
| 004D8C92 | 004185A8 |

Também foram encontradas duas referências para o início do payload, quatro bytes depois:

| Local referenciador | Valor apontado |
|---|---:|
| 0047A178 | 004185AC |
| 0047A4C8 | 004185AC |

Os contextos mostram que os endereços são incorporados como operandos imediatos em sequências de código e passados a chamadas indiretas por slots distintos. Os slots e seus destinos finais não foram resolvidos nesta etapa; não se atribui aos chamadores uma operação específica.

## 4. Relação com modVBGuard

O local `004D8C92` está dentro da janela do procedimento `modVBGuard.Proc_16_0_4D89D0`, conforme o inventário decompilado. Nesse contexto, os bytes incluem:

```text
68 A8 85 41 00
FF 15 84 10 40 00
```

Isto corresponde a passar o endereço `004185A8` como imediato e, em seguida, realizar uma chamada indireta pelo slot `00401084`. O conteúdo do slot não foi interpretado como destino linear, conforme os limites registrados na AUD-276.

A mesma rotina também referencia as regiões `00419C8C`, `00419C7C` e `00418F58`. A região `00418F58` começa com campos DWORD e contém o texto UTF-16LE `Empty` em `00418F60`; o ponteiro observado é para o início da estrutura, não diretamente para o texto.

## 5. Limites de interpretação

1. O DWORD `0x31` antecede exatamente 49 bytes de payload; isso delimita o bloco, mas não determina o tipo do campo.
2. O payload `004185AC–004185DC` é referenciado diretamente por dois locais adicionais, distintos dos cinco que apontam para o início do registro.
3. O início do registro é referenciado em cinco locais de código, incluindo `modVBGuard.Proc_16_0`.
4. A existência de referências e chamadas indiretas prova uso estrutural do endereço, não o significado do conteúdo nem o efeito da chamada.
5. A igualdade entre `0x31` em `004185A8` e `00418044+1C` permanece coincidência numérica sem semântica comum demonstrada.
6. A string `txtHr_IniSorteio` em `004185FC` continua separada do bloco e não foi usada para decodificar o payload.

## 6. Próxima sequência prioritária

- Comparar os sete contextos de referência para determinar se os dois formatos de ponteiro (`004185A8` e `004185AC`) alimentam o mesmo helper ou operações distintas.
- Inspecionar os slots indiretos efetivamente usados nesses contextos, mantendo a codificação estática separada de destinos runtime.
- Reexaminar a região `004185A8–00418620` com o mapeamento de referências, sem assumir string, GUID, senha ou recurso criptográfico.

## 7. Segurança e integridade

Somente leitura estática do binário versionado em `main`. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
