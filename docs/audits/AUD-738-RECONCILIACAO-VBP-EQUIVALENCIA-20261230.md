# AUD-738 — Reconciliação do estado do projeto VB6 e artefatos de equivalência

**Data:** 2026-12-30  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Status:** PARTIAL — evidência histórica do VBP encontrada no roadmap; conteúdo dos dois arquivos e compilação não revalidados nesta etapa.

## Correção de escopo da etapa anterior

A observação anterior de que o VBP consolidado não havia sido localizado no ambiente remoto continua válida para o diretório local consultado. Entretanto, a leitura integral do `decompiler/21_RECOVERY_CONTROL/roadmap.json` na branch `docs/aud-242-form-descriptor-20261228` revelou evidência histórica mais específica:

- Duas variantes de `Project.cloud.vbp` corrigem caminhos relativos para `STDOLE2.TLB` e `MSDERUN.DLL`.
- Quatro referências de projeto foram verificadas como existentes.
- O roadmap registra 62 módulos e 8 classes no projeto de equivalência.
- O consolidado registra 69 módulos, 8 classes e 132 referências de rotinas.
- O roadmap registra 114 rotinas incluídas no VBP de equivalência e 132 referências de fonte existentes.

Esses dados são evidência documental de um projeto de equivalência existente no histórico. Nesta execução, os dois arquivos VBP e as quatro referências não foram recuperados como conteúdo bruto nem tiveram seus blobs revalidados. Portanto, não se afirma que estejam presentes no branch de trabalho atual ou no diretório remoto consultado.

## Estado da compilação

O mesmo roadmap classifica a etapa VB6 como **BLOCKED**: licença do compilador e registro dos OCX não verificados. A identificação de 8/8 arquivos OCX exigidos não comprova registro nem compilação.

## Estado da evidência visual

O roadmap registra:
- 9 FRM com evidência original ControlInfo;
- 179 registros, incluindo 9 registros do próprio form e 170 controles nomeados;
- 170/170 nomes correspondentes;
- 266 instâncias declaradas, 18 tipos de designer, 3 arrays/97 instâncias indexadas e 158 instâncias aninhadas;
- 2.319 atribuições de propriedades declaradas;
- 184 intervalos FRX referenciados e dentro dos limites;
- 104 âncoras nativas MethodLinks correspondentes a destinos e objetos do manifesto;
- 50 candidatos de evento baseados em nomes.

O próprio roadmap mantém sem comprovação a equivalência dos valores serializados e a equivalência visual dinâmica; também não comprova dispatch dinâmico dos eventos. As contagens não devem ser interpretadas como 2.319 valores de propriedades validados em runtime.

## Ações necessárias

1. Recuperar os dois `Project.cloud.vbp` e as quatro referências pelos caminhos/commits do workflow histórico.
2. Comparar os dois VBP linha a linha e preservar os originais; não substituir o projeto original.
3. Resolver os 18 componentes de designer, referências TLB/DLL e OCX com hashes e caminhos, sem registrar ou carregar componentes neste estágio.
4. Validar a licença/VM isolada antes de qualquer compilação VB6.
5. Cruzar as 132 referências de fonte com os 142 procedimentos da listagem, preservando 10 lacunas e distinguindo os 114 itens historicamente presentes no VBP.
6. Não promover os 50 candidatos de evento a handlers confirmados sem prova de binding/dispatch.

## Evidência de origem

- Arquivo: `decompiler/21_RECOVERY_CONTROL/roadmap.json`
- Blob SHA: `110bbac26c9649c32fcc0925f8fc4a6c02eaafd8`
- Branch de leitura: `docs/aud-242-form-descriptor-20261228`
- Métricas relevantes: `cloud_vbp_reference_paths_verified=4`, `cloud_equivalence_modules=62`, `cloud_equivalence_classes=8`, `cloud_routine_source_refs_existing=132`, `cloud_routines_in_equivalence_vbp=114`, `consolidated_vbp_modules=69`, `consolidated_vbp_classes=8`, `consolidated_vbp_routine_refs=132`.

Nenhum binário, typelib, DLL, OCX ou projeto VB6 foi carregado/executado nesta auditoria.
