# AUD-793 — Matriz de evidência IAT e limites de identificação dos argumentos — 2026-12-31

## Objetivo

Consolidar a leitura dos contratos auxiliares e separar o que os inventários de runtime provam daquilo que ainda exige reconstrução do stack frame para os 15 callsites de `cmdProcessar`.

## Fontes

- `PE_MAP_A_3.txt`, blob `9ba3bf684baa6ad6703d36af49556887785a3179`.
- `DE_LATE_HELPERS_RUNTIME.csv`, blob `4aa584b1316c23b5acc3541e60ca01005d1fe8ac`.
- `DE_LATE_CALL_FLOW_SHAPES.csv`, blob `d013ca66423783f896026f3be7dcb11530fafb7d`.
- `DE_OLEAUT32_IMPORTS.csv`, blob `0f000febafd72d98c739616d0d52766fb29a202a`.
- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.

## 1. Identificação de IAT

O inventário `DE_LATE_HELPERS_RUNTIME.csv` confirma:

| IAT | Ordinal | Endereço runtime | Nome |
|---|---:|---|---|
| 00401044 | 282 | 66108BB4 | `__vbaLateIdCall` |
| 004011D4 | 283 | 66108B65 | `__vbaLateIdCallLd` |
| 0040133C | 293 | 66108C8D | `__vbaLateMemCallLd` |

O mesmo CSV registra prefixos de bytes e alvos internos para os helpers. O inventário `DE_OLEAUT32_IMPORTS.csv` foi pesquisado pelos endereços IAT `004010FC`, `004011D4` e `0040126C`; não houve correspondência textual nesses endereços. Portanto, não se atribui nome à IAT `004010FC` com base nesse arquivo.

## 2. Reconfirmação do inventário de 15 callsites

Os 15 endereços de `cmdProcessar_UnknownEvent_9` continuam confirmados como chamadas a IAT `004011D4`. O PE map mostra, antes delas, chamadas indiretas a slots de vtable diferentes por controle. A evidência permanece compatível com a separação feita em AUD-792: os pushes imediatamente anteriores à chamada de vtable são argumentos dessa chamada intermediária, não prova direta de DISPID da chamada LateId.

## 3. Evidência comparativa em outros procedimentos

`DE_LATE_CALL_FLOW_SHAPES.csv` contém outras ocorrências do mesmo helper em `cmdAtualizar`, `Form_Load`, `Form_Unload`, `cmdVisualizar` e outros procedimentos. O CSV usa classificações como `direct_me_control_shape` e `chained_variant`. Essas classificações são descritores estruturais do fluxo, não identificadores semânticos definitivos.

Há exemplos em que o campo candidato de DISPID é `00000000`, `0000002E`, `00000044` ou outros valores, e alguns candidatos são associados a nomes TypeLib com status `new_unique_name_candidate` ou `prior_candidate`. Tais status são explicitamente candidatos e não devem ser convertidos em confirmações para os 15 callsites de `cmdProcessar`.

## 4. Matriz consolidada para cmdProcessar

| Controle | Slot | Callsite | Situação do membro |
|---|---:|---:|---|
| txtDt_Inicio | 039C | 00494E79 | Pendente |
| txtHr_Inicio | 0384 | 00494EB8 | Pendente |
| txtDt_Fim | 03A0 | 00494F48 | Pendente |
| txtHr_Fim | 0388 | 00494F87 | Pendente |
| cboTipoRodada | 036C | 004950B0 | Pendente |
| txtVl_Cartela | 035C | 004950EF | Pendente |
| txtVl_Cartela | 035C | 00495852 | Pendente |
| txtVl_Serie | 0364 | 00495954 | Pendente |
| txtVl_Linha | 0368 | 00495A56 | Pendente |
| txtVl_Bingo | 0374 | 00495B58 | Pendente |
| txtQt_BolaMaxima | 0360 | 00495C5A | Pendente |
| cboTipoSerie | 0370 | 00495D5C | Pendente |
| txtQt_CartJogador | 0378 | 00495E5E | Pendente |
| cboTipoRodada | 036C | 00495F60 | Pendente |
| txtIntervalo | 0380 | 00496304 | Pendente |

Estado para os 15: callsite e controle/slot identificados; membro/DISPID/argumentos de Invoke ainda não confirmados.

## 5. Consequência para AUD-791

A análise do caller demonstra que não se deve usar a sequência de pushes da chamada intermediária para preencher a coluna DISPID da chamada LateId. A correspondência de argumentos apresentada em AUD-791 é um mapeamento interno posicional proposto e permanece sujeita a confirmação do contrato de chamada e do stack frame real. Nenhuma atribuição semântica nova é promovida nesta auditoria.

## 6. Próxima etapa — AUD-794

1. Obter o artefato de disassembly em formato consultável e extrair o intervalo completo de cada rotina runtime, com offsets de entrada, prólogo, acesso a parâmetros e epílogo.
2. Recuperar as importações completas do executável e associar IAT `004010FC` e `0040126C` por evidência de import descriptor/thunk, sem inferir pelo padrão de uso.
3. Reconstruir o ESP em cada callsite de `cmdProcessar`, incluindo valores vivos anteriores ao trecho exibido.
4. Fazer def-use dos endereços locais que são passados antes/depois de cada chamada auxiliar.
5. Só então preencher DISPID, wFlags, DISPPARAMS e membro por callsite.

## Salvaguardas

- Análise somente estática.
- Nenhum executável, DLL, OCX ou TypeLib foi carregado ou executado.
- Nenhuma ativação COM, conexão ou escrita em banco.
- Nenhuma credencial foi consultada ou exposta.
- Nenhum merge realizado.
- Nenhuma semântica de propriedade foi inventada.

## Conclusão

AUD-793 consolida os endereços IAT e mantém a matriz de 15 callsites em estado pendente para membro/DISPID. O maior bloqueio técnico agora é obter a tabela de imports completa e reconstruir o estado real da pilha em cada chamada, em vez de inferir parâmetros a partir de pushes próximos.


## Aditivo supersedente — AUD-797

AUD-797 resolution addendum: The member/DISPID pending state is superseded for all 15 callsites. The third argument of __vbaLateIdCallLd is forwarded to IDispatch::Invoke as DISPID. 12 TDB controls use DISPID 0 (Value); the 3 _DSSDBCombo controls use DISPID 0x2E (Value). TypeLib confirms the corresponding members. See AUD-797 and DE_CMDPROCESSAR_LATEID_VALUE_CORRELACAO.csv.
