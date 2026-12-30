# AUD-514 — Reprodutibilidade e divergência entre workflows Ghidra

Data: 2026-12-30
Projeto: Sorteio Decompiler
Branch de auditoria: docs/aud-242-form-descriptor-20261228

## Objetivo

Avaliar a reprodutibilidade do workflow REA-MSVBVM60-REV32-BH sem executá-lo, sem iniciar Ghidra e sem carregar o executável legado ou componentes ActiveX.

## Referências de revisão

- HEAD da branch de auditoria antes da publicação: b77ed10c85f56f606da390a54c2c551544e74f96.
- Workflow nesta branch: .github/workflows/REA-MSVBVM60-REV32-BH.yml, blob 63d344ed01cb474ebcced408b112c0e06fec8e77.
- Workflow na branch decompiler: .github/workflows/REA-MSVBVM60-REV32-BH.yml, blob 91694831657a60d00ea3cd110fbe935aace7cb54.
- Instalador na branch decompiler: decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh, blob 7b46cc94d83d667fd0d94f5289529c2ddfc0d007.
- HEAD consultado da branch decompiler: b1dcefca3f9e28227c91d5b49edd0e5bcad50248.

## Constatações

1. O workflow faz checkout explícito de `decompiler` com `actions/checkout@v4`, sem fixar um SHA de commit. O conteúdo efetivo de scripts e projeto pode mudar quando a branch avançar.
2. O workflow também usa referências mutáveis por tag principal: `actions/checkout@v4`, `actions/setup-python@v5`, `actions/setup-java@v5` e `actions/upload-artifact@v4`. Não há pinning por SHA imutável.
3. O gatilho inclui `workflow_dispatch` e push em `decompiler`. A execução manual pode ser iniciada a partir de uma referência escolhida pelo operador, mas o passo de checkout força a branch móvel `decompiler`.
4. O workflow da branch de auditoria espera 25 funções, 14 registros de dados/interface e 32 slots de sink vtable. O workflow em `decompiler` espera 29 funções, 14 registros de dados/interface e 4 slots. Ambos verificam também o RVA `6601a0f0`; apenas a versão da branch de auditoria exige dois arquivos de função C.
5. Essas expectativas são divergentes e não podem ser conciliadas apenas por leitura dos YAMLs. É necessário comparar os scripts Java, o projeto Ghidra restaurado e os contratos de saída antes de escolher os números corretos.
6. O instalador baixa Ghidra 12.2 do repositório oficial NSA e verifica SHA-256 `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67` antes da extração. A página oficial de releases publica o mesmo hash para o asset `ghidra_12.2_PUBLIC_20261016.zip`. A verificação de proveniência do checksum está, portanto, confirmada por fonte primária.
7. O workflow seleciona JDK 25, coerente com a versão indicada no workflow e com o requisito do ambiente Ghidra 12.2. Esta auditoria não executou o Java nem o Ghidra.

## Avaliação

O checksum do Ghidra está ancorado em evidência oficial. Isso não torna o pipeline integralmente reprodutível: a branch `decompiler` e as actions continuam referenciadas por nomes móveis, e os critérios de saída divergem entre os dois YAMLs.

A diferença entre 4 e 32 slots é material. Não se deve disparar o workflow nem alterar os critérios até identificar qual script/projeto gerou cada contrato e reconciliar a evidência correspondente.

## Próximas ações seguras

1. Comparar `REV32BHReadback.java` e `restore_msvbvm60_project.py` nas duas referências de branch.
2. Identificar o commit exato do projeto Ghidra e dos scripts usados para cada conjunto de expectativas.
3. Propor pinning explícito do checkout para o SHA aprovado e pinning das actions para SHAs verificados, preservando comentários com versões legíveis.
4. Separar o commit que dispara o workflow do commit efetivamente analisado; registrar ambos no artefato.
5. Somente após revisão e autorização, considerar execução manual controlada com timeout e validações de saída.

## Limites

- Nenhum workflow foi disparado.
- Nenhum executável legado foi executado.
- Nenhuma DLL, OCX ou ActiveX foi carregada.
- Nenhum banco de dados foi acessado.
- Nenhum código funcional VB6, C# ou Python foi alterado.
- Nenhuma alteração foi feita em `main`.

## Conclusão

O instalador Ghidra 12.2 e seu SHA-256 estão verificados por fonte oficial. A reprodutibilidade do pipeline permanece parcialmente bloqueada por checkout móvel, actions não fixadas por SHA e contratos divergentes de saída. A próxima etapa é comparar os artefatos de origem que justificam os resultados esperados, sem executar o workflow.
