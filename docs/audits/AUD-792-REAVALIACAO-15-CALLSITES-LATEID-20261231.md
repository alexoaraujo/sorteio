# AUD-792 — Reavaliação dos 15 callsites LateId e separação das chamadas intermediárias — 2026-12-31

## Objetivo

Aplicar o mapeamento de `IDispatch::Invoke` às 15 ocorrências de `FF 15 D4 11 40 00` em `cmdProcessar`, distinguindo os argumentos empilhados para chamadas intermediárias de vtable dos argumentos passados ao helper LateId.

## Fontes

- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- Arquivo: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`.
- Blob SHA: `9ba3bf684baa6ad6703d36af49556887785a3179`.
- IAT do helper: `004011D4`, bytes `FF 15 D4 11 40 00`.
- IAT auxiliar imediatamente anterior em cada sequência: `004010FC`, bytes `FF 15 FC 10 40 00`.
- Método auxiliar subsequente observado em alguns fluxos: `0040126C`, bytes `FF 15 6C 12 40 00`.

A fonte é um PE map estático, não uma execução do programa.

## 1. Inventário dos callsites

Os 15 endereços e suas instruções são:

| Callsite | Bytes | Controle/slot conforme correlação AUD-785 |
|---|---|---|
| 00494E79 | FF15D4114000 | txtDt_Inicio / 039C |
| 00494EB8 | FF15D4114000 | txtHr_Inicio / 0384 |
| 00494F48 | FF15D4114000 | txtDt_Fim / 03A0 |
| 00494F87 | FF15D4114000 | txtHr_Fim / 0388 |
| 004950B0 | FF15D4114000 | cboTipoRodada / 036C |
| 004950EF | FF15D4114000 | txtVl_Cartela / 035C |
| 00495852 | FF15D4114000 | txtVl_Cartela / 035C |
| 00495954 | FF15D4114000 | txtVl_Serie / 0364 |
| 00495A56 | FF15D4114000 | txtVl_Linha / 0368 |
| 00495B58 | FF15D4114000 | txtVl_Bingo / 0374 |
| 00495C5A | FF15D4114000 | txtQt_BolaMaxima / 0360 |
| 00495D5C | FF15D4114000 | cboTipoSerie / 0370 |
| 00495E5E | FF15D4114000 | txtQt_CartJogador / 0378 |
| 00495F60 | FF15D4114000 | cboTipoRodada / 036C |
| 00496304 | FF15D4114000 | txtIntervalo / 0380 |

Total: 15/15 localizados no PE map.

## 2. Padrão local observado

Nos trechos ao redor de cada chamada LateId, o padrão é composto por:
1. Uma chamada indireta de vtable no objeto do controle, com deslocamento de slot que varia por tipo de controle.
2. Preparação de temporários/argumentos em stack locals.
3. Chamada a IAT `004010FC`.
4. Empilhamento de dois endereços/valores locais.
5. Chamada a IAT `004011D4` (`__vbaLateIdCallLd`).
6. Ajuste de pilha `add esp, 0x10` após o conjunto de chamadas, compatível com limpeza dos argumentos acumulados nas duas chamadas auxiliares de dois argumentos.

A leitura do fluxo não autoriza atribuir automaticamente os pushes que precedem a chamada de vtable ao DISPID do Invoke. Esses pushes pertencem à chamada indireta anterior, não à chamada IAT LateId.

## 3. Caso dos combos

Nos três callsites de combo:
- `004950B0`: `push 0`, `push 0x2E`, depois `call [edx+0x36C]`;
- `00495D5C`: `push 0`, `push 0x2E`, depois `call [edx+0x370]`;
- `00495F60`: `push 0`, `push 0x2E`, depois `call [edx+0x36C]`.

O valor `0x2E` é consumido pela chamada indireta de vtable imediatamente anterior ao LateId. Não é empilhado diretamente como argumento da chamada `004011D4`. A coincidência numérica com o DISPID Value encontrado na TypeLib de `_DSSDBCombo` não estabelece associação entre essa propriedade e o LateId.

## 4. Outros tipos de controle

Os controles numéricos, data e hora também apresentam pushes antes de suas chamadas de vtable. Esses valores pertencem à chamada intermediária e não podem ser promovidos a DISPIDs de `IDispatch::Invoke` sem análise do contrato de cada método de vtable.

Os temporários locais encaminhados ao helper são distintos dos argumentos consumidos pela chamada de vtable. O PE map mostra endereços de locais como `[ebp-44]`, `[ebp-58]`, `[ebp-48]`, `[ebp-78]` e outros conforme o bloco. A identidade de cada local deve ser rastreada em todo o intervalo de procedimento antes de atribuir-lhe um tipo Automation.

## 5. Correção de escopo sobre AUD-791

AUD-791 apresentou uma correspondência posicional entre parâmetros de `66108B65`, `66107922` e `660D8DBC`. A aplicação dessa correspondência aos callsites deve permanecer **provisória** até que se reconstrua a convenção completa de chamada e o layout de pilha real do wrapper a partir do chamador e do prólogo/epílogo.

Em particular, o PE map mostra dois argumentos explícitos imediatamente associados à chamada IAT `004011D4` e limpeza agregada de `0x10` bytes ao final do bloco que contém duas chamadas auxiliares. Portanto, não é seguro tratar os seis valores encaminhados internamente pelo wrapper como seis argumentos explícitos diretamente empilhados no callsite sem reconstruir a pilha viva no ponto exato da chamada.

Esta auditoria não altera o fato de que `660D8DBC` chama o slot `IDispatch::Invoke`; ela restringe a atribuição dos valores de cada callsite até o def-use completo.

## 6. Conclusões

**Confirmado:**
- Os 15 callsites IAT `004011D4` estão presentes no PE map e associados aos controles/slots listados.
- Cada bloco possui uma chamada intermediária de vtable anterior ao LateId.
- Nos três combos, `0x2E` é argumento da chamada intermediária, não um argumento diretamente empilhado para a chamada IAT LateId.
- Os argumentos explícitos visíveis imediatamente antes da chamada LateId são dois valores/endereços locais.
- Não há prova suficiente para identificar os 15 DISPIDs ou membros com base somente nesses pushes.

**Pendente:**
- Recuperar o protótipo exato do helper LateId a partir de símbolos/contratos estáticos e do chamador.
- Reconstruir o estado integral da pilha em cada callsite, inclusive argumentos pré-existentes e convenção de limpeza.
- Definir os tipos dos temporários passados por `004010FC` e `004011D4`.
- Rastrear o conteúdo das estruturas VARIANT/DISPPARAMS em cada bloco.
- Identificar o DISPID e o `wFlags` efetivos por chamada.

## 7. Próxima etapa — AUD-793

1. Extrair do disassembly da runtime a entrada e o epílogo completos de `66108B65`, `66107922`, `660E42A2`, `660D8DBC), e os callers conhecidos.
2. Reconstruir a pilha a partir do ESP no início e fim de cada chamada no PE map, incluindo o estado antes do primeiro push do bloco.
3. Identificar as rotinas associadas às IATs `004010FC`, `004011D4`, `0040126C` usando tabela de imports e referências estáticas.
4. Rastrear os locais que contêm VARIANT e DISPPARAMS até o `Invoke`.
5. Atualizar AUD-791 se a reconstrução confirmar ou corrigir o mapeamento posicional.

## Salvaguardas

- Análise estática de PE map e desmontagem textual apenas.
- Nenhum EXE/DLL/OCX/TypeLib foi carregado ou executado.
- Nenhuma ativação COM ou conexão/escrita de banco.
- Nenhuma credencial consultada ou exposta.
- Nenhum merge realizado.
- Nenhum membro, DISPID ou `invkind` inferido por coincidência numérica.

## Conclusão

AUD-792 confirma a separação essencial entre a chamada intermediária de vtable e a chamada LateId em todos os 15 blocos. O valor `0x2E` dos combos não pode ser usado como prova do DISPID do LateId. O próximo passo é reconstruir a pilha viva e o contrato dos helpers de temporários antes de concluir qualquer semântica.


## Aditivo supersedente — AUD-797

AUD-797 superseding addendum: The earlier assignment of immediate 0x2E to the preceding vtable call is corrected. Stack balance shows the two staged values remain on the stack through the vtable call and __vbaObjSet; they become LateId wrapper args 3 and 4. The wrapper forwards arg3 as DISPID to IDispatch::Invoke. Consequently 0x2E identifies _DSSDBCombo.Value, while DISPID 0 identifies ITDBNumber/ITDBDate/ITDBTime.Value. See AUD-797.
