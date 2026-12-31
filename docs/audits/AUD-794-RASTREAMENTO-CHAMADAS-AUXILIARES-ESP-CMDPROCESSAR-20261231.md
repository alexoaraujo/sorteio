# AUD-794 — Rastreamento estático das chamadas auxiliares e limites do ESP em cmdProcessar — 2026-12-31

## Objetivo

Avançar a reconstrução dos 15 callsites de `__vbaLateIdCallLd` em `frmProgramacao.frm / cmdProcessar_UnknownEvent_9`, verificando o bloco completo disponível no PE map e corrigindo a interpretação dos inventários de importação.

## Fontes e integridade

Branch de evidência: `audit/dbbingo-origem-2004-20261215`.

- `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`, blob `9ba3bf684baa6ad6703d36af49556887785a3179`, 303.598 bytes.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_HELPERS_RUNTIME.csv`, blob `4aa584b1316c23b5acc3541e60ca01005d1fe8ac`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_CALL_FLOW_SHAPES.csv`, blob `d013ca66423783f896026f3be7dcb11530fafb7d`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_OLEAUT32_IMPORTS.csv`, blob `0f000febafd72d98c739616d0d52766fb29a202a`.

Os três inventários CSV foram relidos diretamente da branch de evidência. Os hashes coincidem com AUD-793.

## 1. Contexto da rotina e prólogo

O PE map identifica a rotina em `00494DD0`. O prólogo disponível é:

```asm
00494DD0 55             push ebp
00494DD1 8BEC           mov ebp, esp
00494DD3 83EC18         sub esp, 0x18
00494DD6 6896C64000     push 0x0040C696
```

O frame local inicial reserva 0x18 bytes, mas a rotina usa posteriormente locais endereçados por EBP até regiões como `[ebp-0x104]`. Isso indica que o trecho do PE map contém apenas janelas/intervalos de desmontagem e que o prólogo exibido não deve ser tratado como descrição completa do frame. Não se calcula um ESP global definitivo apenas a partir desse prólogo.

## 2. Padrão de chamada observado nos 15 pontos

A inspeção direta dos 15 endereços confirma um padrão local recorrente:

1. chamada indireta de vtable do controle (slot variável);
2. preparação de um argumento/local e chamada IAT `004010FC`;
3. preparação de outro argumento/local e chamada IAT `004011D4` (`__vbaLateIdCallLd`);
4. instrução `add esp, 0x10` após a chamada LateId.

Exemplo em `00494E79`:

```asm
00494E63 FF909C030000  call [eax+0x39C]
00494E69 50            push eax
00494E6A 8D55BC        lea edx, [ebp-0x44]
00494E6D 52            push edx
00494E6E FF15FC104000  call [0x004010FC]
00494E74 50            push eax
00494E75 8D45A8        lea eax, [ebp-0x58]
00494E78 50            push eax
00494E79 FF15D4114000  call [0x004011D4]
00494E7F 83C410        add esp, 0x10
```

O mesmo padrão de duas chamadas auxiliares com dois argumentos explícitos em cada chamada aparece nos 15 callsites. O `add esp, 0x10` é limpeza agregada de 16 bytes após as duas chamadas; não significa que `__vbaLateIdCallLd` receba quatro argumentos. Cada callsite precisa ser analisado com os valores e locais vivos no contexto.

## 3. Correção de escopo do inventário OLEAUT32

O arquivo `DE_OLEAUT32_IMPORTS.csv` lista endereços na faixa `660019xx`, pertencentes à tabela/importação do módulo OLEAUT32 no contexto de runtime. Ele não é o inventário completo da IAT do executável Sorteio.exe.

Consequentemente, a ausência de `004010FC` ou `0040126C` nesse CSV não permite concluir nada sobre a identidade desses slots da IAT do executável. A busca anterior nesses endereços dentro desse arquivo não era um teste válido de identificação da importação do executável. A identidade de `004010FC` e `0040126C` permanece **não identificada** até obter a import directory/thunk table do próprio PE Sorteio.exe ou um inventário de imports que registre VA do executável.

## 4. Identificação confirmada e pendências

- `004011D4` → ordinal 283, runtime `66108B65`, `__vbaLateIdCallLd`: confirmado pelo `DE_LATE_HELPERS_RUNTIME.csv`.
- `004010FC`: slot chamado imediatamente antes do LateId nos 15 blocos; import/name/ordinal ainda não confirmados.
- `0040126C`: não identificado por evidência de import table nesta auditoria.
- As chamadas de vtable anteriores permanecem separadas das chamadas auxiliares; seus imediatos (incluindo `0x2E`) não são atribuídos como DISPID do LateId.
- Os dois ponteiros locais passados ao wrapper LateId não podem ser rotulados como DISPPARAMS/VARIANT específicos sem recuperar a semântica da chamada auxiliar anterior e o contrato completo do wrapper.

## 5. Estado da matriz de 15 callsites

| Controle | Callsite | IAT LateId | Slot vtable | Membro/DISPID |
|---|---:|---:|---:|---|
| txtDt_Inicio | 00494E79 | 004011D4 | 039C | Pendente |
| txtHr_Inicio | 00494EB8 | 004011D4 | 0384 | Pendente |
| txtDt_Fim | 00494F48 | 004011D4 | 03A0 | Pendente |
| txtHr_Fim | 00494F87 | 004011D4 | 0388 | Pendente |
| cboTipoRodada | 004950B0 | 004011D4 | 036C | Pendente |
| txtVl_Cartela | 004950EF | 004011D4 | 035C | Pendente |
| txtVl_Cartela | 00495852 | 004011D4 | 035C | Pendente |
| txtVl_Serie | 00495954 | 004011D4 | 0364 | Pendente |
| txtVl_Linha | 00495A56 | 004011D4 | 0368 | Pendente |
| txtVl_Bingo | 00495B58 | 004011D4 | 0374 | Pendente |
| txtQt_BolaMaxima | 00495C5A | 004011D4 | 0360 | Pendente |
| cboTipoSerie | 00495D5C | 004011D4 | 0370 | Pendente |
| txtQt_CartJogador | 00495E5E | 004011D4 | 0378 | Pendente |
| cboTipoRodada | 00495F60 | 004011D4 | 036C | Pendente |
| txtIntervalo | 00496304 | 004011D4 | 0380 | Pendente |

## 6. Próxima etapa

AUD-795 deve obter a tabela de imports do próprio PE Sorteio.exe, por uma fonte estática verificável (artefato de extração PE ou dump binário em bytes), e documentar o mapeamento RVA/VA/IAT para `004010FC` e `0040126C`. Em paralelo, deve recuperar a definição e os efeitos da rotina chamada por `004010FC`, pois ela é o elo entre a chamada de controle e a estrutura passada a `__vbaLateIdCallLd`.

## Salvaguardas

- Análise exclusivamente estática; nenhum EXE/DLL/OCX/TypeLib foi carregado ou executado.
- Nenhuma ativação COM, conexão ou escrita em banco.
- Nenhuma credencial foi consultada ou reconstruída.
- Nenhum merge realizado.
- Nenhum nome de import, membro, DISPID ou argumento sem prova foi promovido a fato.

## Conclusão

AUD-794 confirma o padrão local de duas chamadas auxiliares consecutivas antes da limpeza agregada de 16 bytes e corrige uma limitação metodológica: `DE_OLEAUT32_IMPORTS.csv` não é a tabela de imports do executável. A identidade dos slots `004010FC` e `0040126C`, assim como o membro/DISPID dos 15 callsites, permanece pendente.


## Aditivo de resolução — AUD-795 (2026-12-31)

A pendência de identidade da IAT foi resolvida posteriormente pela leitura direta da Import Directory/FirstThunk do executável `Sorteio/Sorteio.exe` (Git blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`):

- `004010FC` = `MSVBVM60.DLL!__vbaObjSet`.
- `004011D4` = `MSVBVM60.DLL!__vbaLateIdCallLd`.
- `0040126C` = `MSVBVM60.DLL!__vbaVarCat`.

A sequência de cada callsite passa, portanto, por `__vbaObjSet` imediatamente antes de `__vbaLateIdCallLd`. Isso resolve a identidade do helper, mas não o receptor COM, o DISPID, os argumentos de Invoke nem o membro invocado. Ver AUD-795 e `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` para evidência direta.
