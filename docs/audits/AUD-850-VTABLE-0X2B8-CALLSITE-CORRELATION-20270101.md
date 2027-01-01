# AUD-850 — Inventário global de chamadas pelo slot nativo 0x2B8

## Objetivo
Expandir a evidência AUD-848/AUD-849 pesquisando o executável completo por instruções `call DWORD PTR [reg+0x2B8]`, sem atribuir um nome de método ao slot.

## Método
O pipeline executa `objdump -D -Mintel -j .text Sorteio/Sorteio.exe` e envia a saída ao inventário `tools/vb6_vtable_offset_callsite_inventory.py`. O parser exige uma instrução `call` e um operando indireto cujo deslocamento numérico seja exatamente `0x2B8`. Os contextos lineares próximos são preservados para triagem, não tratados como fluxo de controle.

## Interpretação
Cada ocorrência é evidência de uma chamada indireta usando deslocamento `0x2B8` no operando. O índice 174 é apenas o quociente matemático `0x2B8 / 4` sob a hipótese de entradas de vtable de quatro bytes; não identifica IID, interface nem membro.

A associação de cada endereço a rótulos do decompilador exige intervalos de procedimento confiáveis. Este inventário não promove correspondências textuais ou proximidade de endereços a prova de identidade. Em particular, não confirma que a chamada em `004DA9A3` seja `PrintForm`.

## Limitações
- `objdump -D` pode decodificar dados embutidos como instruções, mesmo com `-j .text`.
- Um deslocamento igual pode aparecer em interfaces diferentes.
- Não são inferidos nome de método, interface, assinatura, parâmetros, contrato HRESULT ou semântica VB6.
- O resultado negativo ou positivo é limitado ao conteúdo efetivamente decodificado no binário do commit executado.

## Artefatos
- `AUD-850-VTABLE-0X2B8-CALLSITES.csv`
- `AUD-850-VTABLE-0X2B8-CALLSITES.json`
