# AUD-827 — ABI e limpeza de pilha dos helpers VB6

**Data:** 2026-12-31  
**Branch de trabalho:** `reconstruction/vb6-source-parser-20261230`  
**Referência estrutural:** branch `docs/aud-242-form-descriptor-20261228`, arquivo `docs/audits/AUD-242-RECONSTRUCAO-DESCRIPTOR-REGISTRO-FORM-SORTEIORANDOMICO-20261228.md`  
**Escopo:** análise estática dos exports `__vbaVarCat` e `__vbaLateIdCallLd`, seus epílogos e a responsabilidade pela limpeza dos argumentos x86.

## 1. Integridade e fontes

| Artefato | Evidência |
|---|---|
| Runtime | `Sorteio/MSVBVM60.DLL`, 1.386.496 bytes |
| Git blob do runtime | `794c35890febf980e4d86402a72bb58d83139110` |\n| SHA-256 do runtime (calculado no runner) | `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` |\n| `Sorteio.exe` — SHA-256 verificado no runner | `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` |\n| Comparação AUD-242 | SHA-256 de `Sorteio.exe` coincide integralmente com a referência AUD-242 |
| Arquitetura | PE32 / x86 |
| ImageBase | `0x66000000` |
| Export directory RVA | `0x23000` |
| Callsite context CSV | `DE_HELPER_VARCAT_LATEID_CALLSITE_CONTEXT.csv`, blob `10f39c2e28855ec987e21920d0ad21e0c36beb5b` |
| Cleanup summary CSV | `DE_HELPER_CALLSITE_CLEANUP_SUMMARY.csv`, blob `175bd20689ab2260fd79f3118ddb35d3fc03d747` |
| Export entry bytes CSV | `DE_RUNTIME_HELPER_EXPORT_ENTRY_BYTES.csv`, blob `8b98fe92531ec0042a3d7e1a27aa6a0fefde9a5a` |
| Referência AUD-242 | blob `04475a0d8b457cabb7a0171b116bffd965efa55d` |

Os hashes Git acima identificam os blobs versionados; não são apresentados como SHA-256 do conteúdo.

## 2. Epílogo de `__vbaVarCat`

Export direto:
- ordinal: **452**;
- RVA: `0x000E5E41`;
- VA: `0x660E5E41`;
- início: `55 8B EC 83 EC 20 53 56 57`.

O epílogo encontrado no corpo do export começa no deslocamento `+0xE4` (RVA `0x000E5F25`, VA `0x660E5F25`); a instrução `RET 0x0C` fica em `0x660E5F2C`:

```asm
8B 45 08       mov eax, [ebp+08h]
5F             pop edi
5E             pop esi
5B             pop ebx
C9             leave
C2 0C 00       ret 0Ch
```

**Conclusão:** `ret 0x0C` remove 12 bytes de argumentos da pilha. Para esse export, a limpeza dos argumentos é feita pelo **callee**. O valor de retorno em EAX é carregado antes da restauração dos registradores não voláteis e do epílogo.

Nos 20 callsites inventariados, o contexto não registra `ADD ESP` imediatamente após o `CALL`. Isso é compatível com o epílogo `ret 0x0C`; a ausência isolada de `ADD ESP` não teria sido suficiente para concluir a convenção.

## 3. Epílogo de `__vbaLateIdCallLd`

Export direto:
- ordinal: **283**;
- RVA: `0x00108B65`;
- VA: `0x66108B65`;
- início: `55 8B EC FF 75 08 8D 45 18`.

O epílogo do próprio export começa no deslocamento `+0x1A` (RVA `0x00108B7F`, VA `0x66108B7F`); a instrução `RET` fica em `0x66108B83`:

```asm
8B 45 08       mov eax, [ebp+08h]
5D             pop ebp
C3             ret
```

**Conclusão:** o `RET` não possui imediato e, portanto, o export não remove argumentos da pilha. A limpeza cabe ao **caller**.

**Cuidado com o limite do export:** há outros corpos/helpers adjacentes no mesmo intervalo de bytes da DLL. Um `RET 0x18` posterior não pertence ao epílogo do export ordinal 283. O limite correto é o `RET` em `0x66108B7F`; não se deve atribuir a esse export o epílogo de uma rotina vizinha.

## 4. Reconciliação dos callsites

O CSV de contexto contém 73 callsites distintos para os dois exports:

| Helper | Callsites | Limpeza pelo callee | Limpeza pelo caller | Resultado |
|---|---:|---:|---:|---|
| `__vbaVarCat` | 20 | 12 bytes | 0 bytes imediatos observados | Callee-cleanup |
| `__vbaLateIdCallLd` | 53 | 0 bytes | ajuste do caller após a chamada: 16 bytes em 50 casos; 32 bytes em 3 | Caller-adjustment observado |
| **Total** | **73** | — | — | — |

Os três callsites de `__vbaLateIdCallLd` com ajuste posterior de 32 bytes são:
- `00494017`;
- `00494440`;
- `0049A4EF`.

Os outros 50 callsites desse helper registram `ADD ESP, 0x10`. A planilha integral, com uma linha por callsite e distinção entre limpeza pelo callee e ajuste pós-chamada pelo caller, está em [AUD-827-RUNTIME-HELPER-CALLSITE-CLEANUP-20261231.csv](../../decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-827-RUNTIME-HELPER-CALLSITE-CLEANUP-20261231.csv). O detalhamento dos três casos de 32 bytes está em [AUD-828-LATEID-32BYTE-STACK-CONTEXT-20261231.md](AUD-828-LATEID-32BYTE-STACK-CONTEXT-20261231.md) e no CSV correspondente.

O campo `post_call_stack_adjustment_bytes` registra o `ADD ESP` observado imediatamente após a chamada; não presume que todos esses bytes pertençam exclusivamente ao bloco formal de argumentos do helper. A análise ampliada AUD-828 mostrou que os três casos de 32 bytes intercalam chamadas a `__vbaCastObjVar` e `__vbaObjSet`, cujos próprios epílogos limpam 8 bytes cada. Portanto, não inferir oito parâmetros do LateId a partir de `ADD ESP, 0x20`. A semântica dos argumentos, dos valores ocultos, do tipo Variant, da propriedade do retorno ou do receiver continua pendente.

## 5. Ferramenta e validação automatizada

Foi adicionada `tools/vb6_runtime_helper_abi_audit.py`. A ferramenta:
1. lê o PE como bytes, sem carregar a DLL;
2. confirma arquitetura, ImageBase, ordinal, RVA e epílogos dos cinco exports relevantes (`__vbaVarCat`, `__vbaLateIdCallLd`, `__vbaObjSet`, `__vbaCastObjVar`, `__vbaChkstk`);
3. verifica as assinaturas de bytes do prólogo e do epílogo;
4. reconcilia os 73 callsites e classifica a limpeza;
5. gera CSV e JSON auditáveis.

Testes unitários em `tools/tests/test_vb6_runtime_helper_abi_audit.py` cobrem contagens, classificação caller/callee, os dois tamanhos de limpeza e rejeição de dados inconsistentes. O workflow valida também os mnemônicos `RET 0x0C` e `RET` com `objdump`, independentemente das assinaturas de bytes verificadas pelo script.

**Status de execução:** a execução `53045559563` concluiu com sucesso no commit `c3684c92b8f5ebbc307a661c53750003521d3f85`. Foram aprovados compilação C#, suíte completa de testes de `tools`, parser TypeLib, auditoria de 73 callsites, integridade SHA-256 dos dois binários originais, exports/epílogos dos cinco helpers (incluindo a alocação EAX-sized de `__vbaChkstk`) e desmontagem das três janelas e dos dois procedimentos chamadores.

## 6. Limites, segurança e decisão

- Análise estática de PE, tabelas de exports, bytes e contextos de callsites.
- Nenhuma DLL foi carregada; nenhuma rotina VB6 foi executada.
- Nenhuma interface COM/ActiveX foi invocada.
- Nenhum original foi sobrescrito; o runtime e as fontes CSV de evidência permanecem inalterados.
- Nenhuma conclusão foi feita sobre semântica completa dos argumentos, retorno, ownership de BSTR/VARIANT ou comportamento em runtime.

**Decisão AUD-827:** a convenção de limpeza está fechada para os callsites inventariados: `__vbaVarCat` é callee-cleanup de 12 bytes; `__vbaLateIdCallLd` é caller-cleanup, com 16 ou 32 bytes conforme o callsite. A interpretação ABI dos argumentos e a semântica dos helpers continuam parcialmente pendentes.


## Extensão de escopo posterior — AUD-833

A auditoria ABI foi ampliada após a conclusão do escopo original AUD-827. O verificador atual cobre oito exports: os cinco helpers inicialmente documentados e, adicionalmente, `__vbaLateIdStAd`, `__vbaLateIdSt` e `__vbaFreeObj`. Os três contratos adicionais e suas frequências nos seis procedimentos estão documentados em [AUD-833](AUD-833-ADJACENT-HELPER-ABI-20261231.md). A extensão não altera os resultados históricos dos 73 callsites da AUD-827.
