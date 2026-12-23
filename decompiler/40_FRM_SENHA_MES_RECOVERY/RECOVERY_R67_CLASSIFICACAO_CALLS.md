# R67 — classificação de chamadas diretas e indiretas em basSenhaMes

Data: 2026-12-23  
Fonte: `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`  
Blob da fonte: `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`  
Escopo: somente os sete procedimentos catalogados em R63.

## 1. Partição exata das instruções CALL

O listing contém **715 instruções CALL** nas sete fronteiras R63. A classificação textual/estática fechou a partição:

- **30** chamadas diretas internas para as sete entradas (R64);
- **606** chamadas diretas para outros alvos, distribuídas em **68 endereços únicos**;
- **79** chamadas indiretas por operando de memória.

A soma confere com as contagens de CALL por procedimento do inventário R63.

| Procedimento | Diretas internas | Diretas externas | Indiretas memória | Total CALL |
|---|---:|---:|---:|---:|
| `Proc_8_0_489B40` | 28 | 271 | 65 | 364 |
| `Proc_8_1_48D1E0` | 0 | 45 | 2 | 47 |
| `Proc_8_2_48D730` | 1 | 41 | 4 | 46 |
| `Proc_8_3_48DDD0` | 1 | 147 | 2 | 150 |
| `Proc_8_4_48F4B0` | 0 | 28 | 2 | 30 |
| `Proc_8_5_48F850` | 0 | 40 | 2 | 42 |
| `Proc_8_6_48FEA0` | 0 | 34 | 2 | 36 |
| **Total** | **30** | **606** | **79** | **715** |

As 79 indiretas observadas usam operando de memória no listing. Isso é compatível com dispatch por ponteiro/vtable, mas o destino efetivo não é provado apenas pelo operando. Não classificar automaticamente todas como COM.

## 2. Vinte alvos diretos externos mais frequentes

| Alvo | CALLs |
|---|---:|
| `004010A8` | 79 |
| `0040C690` | 61 |
| `0040104C` | 50 |
| `00401358` | 34 |
| `00401058` | 26 |
| `004012B8` | 23 |
| `00401040` | 21 |
| `004012C8` | 21 |
| `004013A8` | 20 |
| `0040126C` | 20 |
| `00401164` | 18 |
| `004010FC` | 15 |
| `00401034` | 14 |
| `004012DC` | 14 |
| `0040107C` | 14 |
| `00401268` | 11 |
| `00401364` | 10 |
| `004013B0` | 10 |
| `0040127C` | 9 |
| `0040103C` | 8 |

Os endereços são mantidos sem rótulos semânticos. O relatório não atribui nomes de função nem tipos aos alvos.

## 3. Sites das 79 chamadas indiretas

| CALL site | Procedimento | Operando indireto |
|---|---|---|
| 00489CDE | `Proc_8_0_489B40` | `[edx+0000002Ch]` |
| 00489D37 | `Proc_8_0_489B40` | `[ecx+000000F0h]` |
| 00489D96 | `Proc_8_0_489B40` | `[eax+0000004Ch]` |
| 00489DEF | `Proc_8_0_489B40` | `[edx+0000005Ch]` |
| 00489EE4 | `Proc_8_0_489B40` | `[edx+000000A0h]` |
| 00489F88 | `Proc_8_0_489B40` | `[edx+00000034h]` |
| 00489FDF | `Proc_8_0_489B40` | `[edx+00000050h]` |
| 0048A0DE | `Proc_8_0_489B40` | `[eax+00000078h]` |
| 0048A1BB | `Proc_8_0_489B40` | `[edx+00000100h]` |
| 0048A236 | `Proc_8_0_489B40` | `[edx+00000054h]` |
| 0048A2D6 | `Proc_8_0_489B40` | `[eax+00000028h]` |
| 0048A386 | `Proc_8_0_489B40` | `[ecx+00000054h]` |
| 0048A426 | `Proc_8_0_489B40` | `[edx+00000028h]` |
| 0048A4BF | `Proc_8_0_489B40` | `[ecx+00000054h]` |
| 0048A55F | `Proc_8_0_489B40` | `[edx+00000028h]` |
| 0048A89B | `Proc_8_0_489B40` | `[edx+00000054h]` |
| 0048A93B | `Proc_8_0_489B40` | `[eax+00000028h]` |
| 0048AA91 | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048AAFB | `Proc_8_0_489B40` | `[eax+00000054h]` |
| 0048AB9B | `Proc_8_0_489B40` | `[ecx+00000028h]` |
| 0048ABF8 | `Proc_8_0_489B40` | `[edx+00000034h]` |
| 0048ACF2 | `Proc_8_0_489B40` | `[ecx+00000100h]` |
| 0048ADC1 | `Proc_8_0_489B40` | `[eax+00000054h]` |
| 0048AE61 | `Proc_8_0_489B40` | `[ecx+00000028h]` |
| 0048AEC1 | `Proc_8_0_489B40` | `[edx+00000034h]` |
| 0048AFDC | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048B0C4 | `Proc_8_0_489B40` | `[ecx+00000054h]` |
| 0048B164 | `Proc_8_0_489B40` | `[edx+00000028h]` |
| 0048B1C4 | `Proc_8_0_489B40` | `[eax+00000034h]` |
| 0048B2DF | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048B406 | `Proc_8_0_489B40` | `[eax+000000ACh]` |
| 0048B479 | `Proc_8_0_489B40` | `[eax+00000054h]` |
| 0048B519 | `Proc_8_0_489B40` | `[ecx+00000028h]` |
| 0048B59D | `Proc_8_0_489B40` | `[edx+00000054h]` |
| 0048B63D | `Proc_8_0_489B40` | `[eax+00000028h]` |
| 0048B8BE | `Proc_8_0_489B40` | `[edx+00000100h]` |
| 0048B928 | `Proc_8_0_489B40` | `[edx+00000054h]` |
| 0048B9C8 | `Proc_8_0_489B40` | `[eax+00000028h]` |
| 0048BA25 | `Proc_8_0_489B40` | `[ecx+00000034h]` |
| 0048BB1F | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048BBEE | `Proc_8_0_489B40` | `[edx+00000054h]` |
| 0048BC8E | `Proc_8_0_489B40` | `[eax+00000028h]` |
| 0048BCEE | `Proc_8_0_489B40` | `[ecx+00000034h]` |
| 0048BE09 | `Proc_8_0_489B40` | `[ecx+00000100h]` |
| 0048BEF1 | `Proc_8_0_489B40` | `[edx+00000054h]` |
| 0048BF91 | `Proc_8_0_489B40` | `[eax+00000028h]` |
| 0048BFF1 | `Proc_8_0_489B40` | `[ecx+00000034h]` |
| 0048C10C | `Proc_8_0_489B40` | `[ecx+00000100h]` |
| 0048C233 | `Proc_8_0_489B40` | `[ecx+000000ACh]` |
| 0048C4EF | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048C559 | `Proc_8_0_489B40` | `[eax+00000054h]` |
| 0048C5F9 | `Proc_8_0_489B40` | `[ecx+00000028h]` |
| 0048C656 | `Proc_8_0_489B40` | `[edx+00000034h]` |
| 0048C750 | `Proc_8_0_489B40` | `[ecx+00000100h]` |
| 0048C81F | `Proc_8_0_489B40` | `[eax+00000054h]` |
| 0048C8BF | `Proc_8_0_489B40` | `[ecx+00000028h]` |
| 0048C91F | `Proc_8_0_489B40` | `[edx+00000034h]` |
| 0048CA3A | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048CB22 | `Proc_8_0_489B40` | `[ecx+00000054h]` |
| 0048CBC2 | `Proc_8_0_489B40` | `[edx+00000028h]` |
| 0048CC22 | `Proc_8_0_489B40` | `[eax+00000034h]` |
| 0048CD3D | `Proc_8_0_489B40` | `[eax+00000100h]` |
| 0048CE64 | `Proc_8_0_489B40` | `[eax+000000ACh]` |
| 0048CFF3 | `Proc_8_0_489B40` | `[edx+0000001Ch]` |
| 0048D060 | `Proc_8_0_489B40` | `[eax+00000044h]` |
| 0048D59C | `Proc_8_1_48D1E0` | `[ecx+0000001Ch]` |
| 0048D606 | `Proc_8_1_48D1E0` | `[edx+00000044h]` |
| 0048D845 | `Proc_8_2_48D730` | `[eax+000006FCh]` |
| 0048D965 | `Proc_8_2_48D730` | `[ecx+000002B0h]` |
| 0048DC1B | `Proc_8_2_48D730` | `[edx+0000001Ch]` |
| 0048DC85 | `Proc_8_2_48D730` | `[eax+00000044h]` |
| 0048F256 | `Proc_8_3_48DDD0` | `[eax+0000001Ch]` |
| 0048F2C9 | `Proc_8_3_48DDD0` | `[ecx+00000044h]` |
| 0048F6B8 | `Proc_8_4_48F4B0` | `[eax+0000001Ch]` |
| 0048F71F | `Proc_8_4_48F4B0` | `[ecx+00000044h]` |
| 0048FCF3 | `Proc_8_5_48F850` | `[edx+0000001Ch]` |
| 0048FD60 | `Proc_8_5_48F850` | `[eax+00000044h]` |
| 00490135 | `Proc_8_6_48FEA0` | `[eax+0000001Ch]` |
| 0049019C | `Proc_8_6_48FEA0` | `[ecx+00000044h]` |

## 4. Limites

1. A partição cobre instruções CALL textuais dentro das sete fronteiras do listing; não cobre chamadas indiretas calculadas fora dessas fronteiras nem callers externos.
2. Os 606 alvos diretos externos não foram individualmente desassemblados nem nomeados nesta revisão.
3. Os 79 operandos indiretos não provam a tabela/objeto de destino em runtime; para isso seriam necessários xrefs de dados, layout de vtable/dispatch e callers.
4. Nenhuma assinatura VB6 de alto nível, tipo de parâmetro, subtipo Variant ou semântica foi inferida.
5. Nenhuma lógica de autorização, fórmula, credencial ou automação foi implementada.

## 5. Próximo gate

- Cruzar os 79 operandos indiretos com referências de dados e tabelas de dispatch no binário correspondente.
- Resolver os 68 alvos diretos mais frequentes com função owner e xrefs, começando pelos alvos de maior fan-in.
- Recuperar callers externos e completar a fronteira do módulo.
- Manter a reconstrução em nível estrutural e documentar separadamente qualquer inferência.

## 6. Resultado

R67 fecha a contabilidade de CALLs dentro dos sete procedimentos: **715 = 30 internos + 606 diretos externos + 79 indiretos de memória**. Isso completa a classificação estrutural de chamadas do listing, mas não fecha destinos de dispatch indireto nem assinaturas de alto nível.
