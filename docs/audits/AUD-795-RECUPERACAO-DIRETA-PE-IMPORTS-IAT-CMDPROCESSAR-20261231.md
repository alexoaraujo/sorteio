# AUD-795 — Recuperação direta da PE Import Directory e IAT do Sorteio.exe — 2026-12-31

## Objetivo

Resolver diretamente as identidades dos slots IAT usados nos 15 callsites LateId de `frmProgramacao.frm / cmdProcessar_UnknownEvent_9`, lendo o executável original como bytes e sem carregá-lo.

## Fonte primária e integridade

- Arquivo: `Sorteio/Sorteio.exe`
- Branch: `reconstruction/vb6-source-parser-20261230`
- Git blob SHA: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`
- Tamanho: 909.312 bytes
- Leitura: GitHub Contents API em Base64, decodificada em memória para análise de bytes.
- Nenhuma execução, mapeamento em memória, carregamento de DLL ou chamada de API foi realizada.

## 1. Cabeçalhos PE verificados

| Campo | Valor |
|---|---|
| Assinatura PE | `PE\0\0` |
| COFF Machine | `0x014C` (Intel 386) |
| Optional Header Magic | `0x010B` (PE32) |
| ImageBase | `0x00400000` |
| Número de seções | 3 |
| Import Directory RVA | `0x000DABD4` |
| Import Directory Size | 40 bytes |

Seções identificadas:

| Seção | RVA | Virtual Size | Raw Pointer | Raw Size |
|---|---:|---:|---:|---:|
| .text | 0x1000 | 895.816 | 0x1000 | 897.024 |
| .data | 0xDC000 | 19.812 | 0xDC000 | 4.096 |
| .rsrc | 0xE1000 | 2.244 | 0xDDC00 | 4.096 |

## 2. Import descriptors e IAT

A tabela contém um descriptor de DLL: `MSVBVM60.DLL`, com 237 entradas nomeadas/ordinais enumeradas na FirstThunk. A IAT é endereçada por `ImageBase + FirstThunk RVA + índice * thunk_size`.

Slots resolvidos diretamente pelo executável:

| IAT VA | IAT RVA | DLL | Import name | Estado |
|---|---:|---|---|---|
| `004010FC` | `0x10FC` | MSVBVM60.DLL | `__vbaObjSet` | Confirmado |
| `004011D4` | `0x11D4` | MSVBVM60.DLL | `__vbaLateIdCallLd` | Confirmado |
| `0040126C` | `0x126C` | MSVBVM60.DLL | `__vbaVarCat` | Confirmado |

Os nomes foram lidos dos thunks de importação do próprio `Sorteio.exe`, não inferidos a partir de prefixos de disassembly nem do inventário OLEAUT32.

## 3. Reinterpretação dos 15 callsites

Os 15 blocos da AUD-792/AUD-794 mostram a sequência local:

1. chamada de método virtual do controle;
2. preparação de um valor/local e chamada a `004010FC`;
3. preparação de outro valor/local e chamada a `004011D4`;
4. limpeza agregada de 16 bytes.

Com a nova identificação:

- A etapa 2 chama `__vbaObjSet`, helper de atribuição/referência de objeto VB.
- A etapa 3 chama `__vbaLateIdCallLd`.
- A etapa 2 deve ser tratada como preparação/atribuição de referência de objeto antes do acesso late-bound, não como um helper sem identidade.
- A identificação do helper não revela, por si só, o objeto receptor, membro COM, DISPID, argumentos de Invoke ou tipo do valor retornado.
- `0040126C` é `__vbaVarCat` (concatenação de Variant) e não aparece como chamada imediatamente anterior ao LateId nos 15 blocos listados. Sua identificação resolve o slot IAT, mas não autoriza atribuí-lo a esses callsites sem correspondência de bytes/endereço.

## 4. Atualização da interpretação anterior

A AUD-794 deixou `004010FC` sem identidade porque consultou `DE_OLEAUT32_IMPORTS.csv`, que é um inventário de imports do OLEAUT32 em contexto distinto e não a IAT do executável.

Esta auditoria corrige essa lacuna com a fonte apropriada: Import Directory e FirstThunk do próprio PE. A tabela de 15 callsites mantém os mesmos endereços e slots de controle; o campo de helper anterior ao LateId passa a ser `__vbaObjSet`.

## 5. Ferramenta de inventário e CI

Foi acrescentado:

- `tools/vb6_pe_import_inventory.py`: parser estático PE32/PE32+ para Import Directory, DLLs, imports por nome/ordinal e IAT VA/RVA; calcula SHA-256 da entrada.
- `tools/tests/test_vb6_pe_import_inventory.py`: testes de import nomeado/IAT e rejeição de entrada não PE.
- `tools/README-vb6-pe-import-inventory.md`: uso, limites e salvaguardas.
- `.github/workflows/vb6-typelib-parser-validation.yml`: inclui compilação, testes focados, suíte de ferramentas e validação das três IATs do executável em bytes-only.

O workflow foi acionado durante esta alteração. Houve falhas iniciais nos testes da fixture sintética, causadas por uma tabela de descriptors sem terminador nulo e por uma asserção que confundia Git blob SHA-1 com SHA-256. As causas foram corrigidas e a revisão posterior passou.Validação GitHub Actions:- Run `52962428073`: completed/success, job `parser-tests` success, artifact `18327643622` (82.715 bytes).- Run `52962449876`: completed/success, job `parser-tests` success, artifact `18329355965` (82.715 bytes).- Testes focados do PE parser: 2/2 PASS.- Suíte completa `tools/tests`: 27/27 PASS.- Executável: 3/3 endereços IAT exigidos resolvidos; total de 237 imports; único descriptor `MSVBVM60.DLL`.- OCXs TypeLib: 4 binários; 223 TypeInfos; 930 funções; 988 variáveis; assertions de contagens declaradas/extraídas aprovadas.- Avisos não bloqueantes de dependências Node (`punycode`, `url.parse`) e migração de Node 20 para 24 nas actions; sem falhas no job final.

## 6. Próxima etapa — AUD-796

1. Reexaminar os 15 callsites com a identidade `__vbaObjSet` estabelecida.
2. Recuperar a ABI/semântica do helper no runtime VB6 a partir de disassembly estático e referências verificadas.
3. Rastrear o objeto/VARIANT de origem e o destino local passado à atribuição.
4. Reconstruir os argumentos entregues ao wrapper LateId, depois ao `IDispatch::Invoke`.
5. Manter DISPID, invkind e membro em aberto até existir evidência direta por callsite.

## Salvaguardas

- Somente leitura de bytes e desmontagem estática.
- Nenhum EXE/DLL/OCX/TypeLib executado ou carregado.
- Nenhuma conexão ou escrita em banco.
- Nenhuma credencial reconstruída.
- Nenhum merge realizado.
- Nenhum membro COM/DISPID inferido sem evidência.

## Conclusão

A identidade de `004010FC` e `0040126C` foi resolvida diretamente na IAT do executável. O helper que precede cada LateId nos 15 callsites é `__vbaObjSet`; o helper de concatenação `__vbaVarCat` também está identificado na IAT, mas não foi associado a esses 15 pontos. Permanecem pendentes o receptor, os argumentos COM e o membro/DISPID individual.


## 7. Cruzamento com a export directory do MSVBVM60.DLL

Foi feita uma segunda leitura estática independente do binário `decompiler/sorteio_original/MSVBVM60.DLL`:

- Git blob SHA: `794c35890febf980e4d86402a72bb58d83139110`.
- Tamanho: 1.386.496 bytes.
- ImageBase: `0x66000000`.
- Export Directory RVA: `0x23000`.
- 1.911 funções na tabela de exports; 635 nomes.

A export directory confirma os nomes e os endereços runtime correspondentes:

| Export | Ordinal | RVA | VA runtime |
|---|---:|---:|---:|
| `__vbaObjSet` | 349 | 0x0D9A69 | 0x660D9A69 |
| `__vbaLateIdCallLd` | 283 | 0x108B65 | 0x66108B65 |
| `__vbaVarCat` | 452 | 0x0E5E41 | 0x660E5E41 |

O ordinal/VA de `__vbaLateIdCallLd` coincide com o mapeamento runtime já estabelecido em `DE_LATE_HELPERS_RUNTIME.csv`. Os três pares IAT → export foram incorporados em `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv`. A resolução de export identifica o ponto de entrada, mas não substitui a análise de fluxo/ABI do corpo do helper.

## 8. Estado de CI confirmado

Além dos runs listados acima, a revisão do parser e da fixture foi verificada em dois runs verdes consecutivos: `52962428073` e `52962449876`. Ambos completaram com sucesso; a suíte geral reportou 27/27 testes e o inventário de TypeLibs manteve 4 binários, 223 TypeInfos, 930 funções e 988 variáveis. O run `52962449876` também validou as três IATs e 237 imports.


## 9. Hash SHA-256 e inventário integral gerado em CI

O artefato do run verde `52962449876` foi baixado e inspecionado:

- Artifact ID: `18329355965`, tamanho ZIP: 82.715 bytes conforme API de artifacts.
- SHA-256 do ZIP baixado: `ac6e9b399178853da6577c87d65d6bd0c4e6a90f0310cabcaa9cff396bb9c4a3`.
- Conteúdo `pe-import-inventory/imports.json`: 75.586 bytes; 237 entradas IAT.
- SHA-256 do binário informado pelo próprio parser: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- O relatório JSON completo contém os 237 imports e os campos IAT VA/RVA, DLL, nome/ordinal/hint. O CSV `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` é o subconjunto de três slots diretamente relevantes aos callsites.

O Git blob SHA-1 e o SHA-256 acima são hashes de naturezas diferentes e foram registrados separadamente.
