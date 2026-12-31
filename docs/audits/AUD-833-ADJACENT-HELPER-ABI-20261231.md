# AUD-833 — ABI dos helpers LateIdStAd, LateIdSt e FreeObj

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referências:** AUD-827, AUD-828, AUD-831 e AUD-832.

## 1. Objetivo

Expandir a matriz de ABI usada na reconstrução dos seis procedimentos de \`frmProgramacao\`, cobrindo os helpers adjacentes que aparecem depois dos slots \`+0x37C\` e \`+0x38C\`. Os exports foram localizados pelo IAT original e desmontados estaticamente em \`MSVBVM60.DLL\`.

## 2. Epílogos verificados

| Helper | IAT | Ordinal | VA do export | Epílogo | Limpeza do callee |
|---|---:|---:|---:|---|---:|
| \`__vbaLateIdStAd\` | \`0040124C\` | 291 | \`66108BE6\` | \`C3\` — \`RET\` | 0 |
| \`__vbaLateIdSt\` | \`0040137C\` | 290 | \`66108B84\` | \`C2 18 00\` — \`RET 0x18\` | 24 bytes |
| \`__vbaFreeObj\` | \`004013AC\` | 129 | \`660D9A27\` | \`5E C3\` — \`POP ESI; RET\` | 0 |

O helper \`__vbaLateIdSt\` remove 24 bytes do stack do caller, equivalentes a seis DWORDs. \`__vbaLateIdStAd\` não remove argumentos do caller; a limpeza fica a cargo do chamador. \`__vbaFreeObj\` usa o receptor em ECX e retorna sem limpeza de argumentos da pilha.

Os três epílogos foram verificados por bytes no export real e pela desmontagem independente. A matriz consolidada está em \`AUD-833-ADJACENT-HELPER-ABI-20261231.csv\`.

## 3. Frequência nos seis procedimentos auditados

| Procedimento | \`LateIdStAd\` | \`LateIdSt\` | \`FreeObj\` |
|---|---:|---:|---:|
| \`cmdChecaInconsistencia_UnknownEvent_9\` | 0 | 2 | 7 |
| \`cmdProcessar_UnknownEvent_9\` | 2 | 0 | 13 |
| \`cmdVisualizar_UnknownEvent_9\` | 1 | 6 | 10 |
| \`grd_UnknownEvent_14\` | 0 | 0 | 0 |
| \`Proc_10_16_49BB10\` | 1 | 0 | 9 |
| \`Proc_10_17_49E0A0\` | 0 | 22 | 22 |
| **Total** | **4** | **30** | **61** |

Os quatro callsites \`__vbaLateIdStAd\` estão em \`00495030\`, \`004964E1\`, \`0049715C\` e \`0049DD52\`. Os 30 calls \`__vbaLateIdSt\` e 61 \`__vbaFreeObj\` foram contados dentro dos limites de procedimento versionados em AUD-831. A CI compara os totais diretamente com o disassembly integral.

## 4. Implicações para o rastreamento de ESP

1. Um \`CALL 0040124C\` (\`__vbaLateIdStAd\`) não pode ser contado como limpeza de argumentos pelo callee: seu epílogo é \`RET\` simples.
2. Um \`CALL 0040137C\` (\`__vbaLateIdSt\`) remove 24 bytes pelo callee, mesmo quando não há seis \`PUSH\`s imediatamente antes da instrução de chamada. O bloco de seis DWORDs pode ter sido preparado antes e o ESP pode ter sido reposicionado por instruções anteriores.
3. \`__vbaFreeObj\` não altera ESP por argumentos; recebe o objeto em ECX.
4. Os ajustes \`ADD ESP,0x1C\` observados depois de \`LateIdStAd\` são caller-side e devem ser modelados separadamente do \`RET 0x18\` subsequente de \`LateIdSt\`.

Esses fatos tornam inadequado inferir a limpeza de um caminho olhando apenas os pushes imediatamente adjacentes a uma chamada. O rastreamento precisa começar em um ponto conhecido do procedimento e seguir a sequência completa de chamadas e ajustes.

## 5. Validação

A auditoria automatizada agora verifica oito exports relevantes: \`__vbaChkstk\`, \`__vbaVarCat\`, \`__vbaLateIdCallLd\`, \`__vbaObjSet\`, \`__vbaCastObjVar\`, \`__vbaLateIdStAd\`, \`__vbaLateIdSt\` e \`__vbaFreeObj\`.

**Validação final:** [GitHub Actions — run 53054783919](https://github.com/alexoaraujo/sorteio/actions/runs/53054783919) concluiu com sucesso no commit `58c8cf5f1ce59f36ffcb49177e93efb789385f25`. O artefato `18366462714` preserva os disassemblies dos três helpers, o resumo ABI e o disassembly integral de `frmProgramacao`.

O workflow também:
- compara ordinal, RVA, VA, bytes de prólogo/epílogo e limpeza de callee com o inventário de exports;
- compara os três IAT slots com \`DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv\`;
- reconta os callsites dentro dos seis intervalos de procedimento;
- valida o CSV estático AUD-833.

**Status:** três convenções adicionais confirmadas; ABI dos oito helpers verificada estaticamente. A limpeza do destino indireto \`+0x38C\` e a semântica do bloco de quatro DWORDs permanecem pendentes.

## 6. Próxima etapa — AUD-834

1. Integrar as oito convenções de limpeza no rastreador ESP de seis procedimentos.
2. Modelar os 24 bytes removidos por \`__vbaLateIdSt\` e os 0 bytes de \`LateIdStAd\` em cada caminho.
3. Determinar o saldo residual antes dos epílogos e inferir apenas o intervalo permitido para a limpeza do destino vtable.
4. Identificar a origem dos seis DWORDs consumidos por \`LateIdSt\` e a semântica dos quatro DWORDs de \`__vbaChkstk\`.
5. Manter separados os contratos de \`+0x37C\` e \`+0x38C\` até evidência conclusiva.

Nenhum merge automático foi realizado; os originais e hashes permanecem preservados.
