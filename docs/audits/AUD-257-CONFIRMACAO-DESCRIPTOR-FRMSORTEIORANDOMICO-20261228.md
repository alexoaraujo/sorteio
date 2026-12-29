# AUD-257 — Confirmação estrutural de frmSorteioRandomico e correção de limite de registro

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob (main):** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes

## 1. Método

Leitura estática do PE32 x86 integral, ImageBase `00400000`, usando conversão VA→file offset pela tabela de seções. Nenhuma execução do aplicativo ou acesso ao banco. O binário foi obtido de `main` e sua identidade corresponde ao blob já validado nas auditorias anteriores.

## 2. Descriptor 004151B0

O endereço `004151B0`, referenciado pelo primeiro DWORD do registro em `00418044`, contém:

| Offset | DWORD | Observação |
|---|---:|---|
| +00 | `000F0001` | Campo inicial/tipo observado |
| +04 | `00417D20` | Referência comum em descriptors anteriores |
| +08 | zero | — |
| +0C | `00479AEC` | Ponteiro; papel funcional não determinado |
| +10 | `FFFFFFFF` | Marcador |
| +14 | zero | — |
| +18 | `00418044` | Referência reversa exata ao registro |
| +1C | `004DC0F4` | Referência de estado |
| +20 | zero | — |
| +24 | `00182340` | Valor/pointer observado, sem interpretação funcional |
| +28..+30 | zeros | — |

O campo `+18` do descriptor aponta exatamente para `00418044`, confirmando a relação descriptor↔registro.

## 3. Registro e pool nominal

O registro em `00418044` apresenta:

| Offset | DWORD | Observação |
|---|---:|---|
| +00 | `004151B0` | Descriptor confirmado |
| +04 | `FFFFFFFF` | Marcador |
| +08 | `00419B40` | Referência a metadata; sem interpretação funcional nesta etapa |
| +0C..+14 | zeros | — |
| +18 | `0041837C` | Pool nominal |
| +1C | `00000031` | Comprimento/valor associado |
| +20 | `00418194` | Referência adicional, sem semântica estabelecida |
| +24 | `0000FFFF` | Marcador |
| +28 | `00018083` | Valor observado |
| +2C | zero | — |

O pool ANSI em `0041837C` começa com `frmSorteioRandomico`, seguido por outros nomes, incluindo `modVBGuard` e `frmVBGuard`. A cadeia descriptor→registro→pool nominal confirma estruturalmente a associação de `frmSorteioRandomico` ao registro `00418044`.

## 4. Correção de limite: 0041805C

A inspeção DWORD-a-DWORD demonstra que `0041805C` é o campo `+18` do registro iniciado em `00418044`, e contém o ponteiro `0041837C` para o pool. Portanto, `0041805C` não pode ser tratado como início desse registro.

Esta observação corrige qualquer anotação anterior que tenha designado `0041805C` como início do registro nominal `frmSorteioRandomico`. O início confirmado nesta auditoria é `00418044`. A distinção é importante: o registro seguinte ou adjacente deve ser delimitado por evidência de seus próprios campos, não pela proximidade de endereços.

## 5. Relação com o inventário de procedures

O inventário decompilado lista procedimentos de `frmSorteioRandomico`, incluindo `Form_Load` em `004B4F50`, `Form_Unload` em `004B6F90`, timers e handlers de controles documentados em auditorias anteriores. A presente associação estrutural do módulo não estabelece a ligação operacional entre os nomes de eventos e esses VAs. O ponteiro `00479AEC`, a metadata `00419B40` e a referência `00418194` permanecem sem classificação funcional.

## 6. Próximos passos

1. Decodificar a metadata em `00419B40` e a referência `00418194`, preservando a distinção entre strings, registros e tabelas.
2. Examinar o descriptor seguinte e o pool correspondente, com validação recíproca.
3. Reconciliar os endereços de início de todos os registros já anotados, especialmente os que foram descritos por offsets dentro de estruturas.
4. Não inferir dispatch de eventos até localizar evidência explícita que conecte metadata a handlers.

## 7. Segurança e escopo

Somente leitura estática. `Sorteio.exe` não foi executado. Nenhum DML, acesso ao banco, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`. O binário original e a branch principal permanecem preservados.
