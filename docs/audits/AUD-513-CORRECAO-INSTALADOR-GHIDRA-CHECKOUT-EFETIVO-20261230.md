# AUD-513 — Correção do diagnóstico do instalador Ghidra e checkout efetivo do workflow — 2026-12-30

## Objetivo

Corrigir a conclusão operacional de AUD-512 após verificar o checkout que o próprio workflow executa. A ausência de `decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh` na branch de auditoria não implica que o workflow esteja sem esse arquivo durante a execução.

## Estado e evidência consultada

Repositório: `alexoaraujo/sorteio`

Branch de auditoria: `docs/aud-242-form-descriptor-20261228`

HEAD antes desta publicação: `b5e865ad72cf7f57f74e0d374d4e3c8c86224442`.

A revisão do workflow na branch de auditoria confirmou:
- `actions/checkout@v4` com `ref: decompiler`;
- instalação chamada por `bash decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh`;
- portanto, o caminho é resolvido na árvore da branch `decompiler`, não na árvore da branch de auditoria.

A branch `decompiler` foi identificada no GitHub com HEAD `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`, árvore `01cd3c38e7118951ddf2ceb14849a89ea1ec662c`. A árvore recursiva retornou 3.076 entradas, `truncated=false`.

Na árvore de `decompiler`:
- `decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh` existe;
- blob SHA: `7b46cc94d83d667fd0d94f5289529c2ddfc0d007`;
- tamanho: 556 bytes;
- README de recuperação no mesmo diretório também existe.

O instalador:
- baixa Ghidra 12.2 de uma URL de release da NSA/Ghidra;
- fixa o nome do ZIP `ghidra_12.2_PUBLIC_20261016.zip`;
- valida SHA-256 `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67` com `sha256sum -c`;
- extrai o pacote e verifica a existência/executabilidade de `support/analyzeHeadless`;
- publica `GHIDRA_HEADLESS` no `GITHUB_ENV`.

O workflow na branch de auditoria tem blob SHA `63d344ed01cb474ebcced408b112c0e06fec8e77`. O workflow na branch `decompiler` tem blob SHA `91694831657a60d00ea3cd110fbe935aace7cb54`. São versões distintas: a versão de `decompiler` valida contagens de 29 funções, 14 constantes e 4 slots; a versão da branch de auditoria valida 25 funções, 14 constantes e 32 slots. Como o workflow faz checkout explícito de `decompiler`, é a versão dessa branch que fornece os scripts e o instalador usados no job.

## Correção da conclusão de AUD-512

A observação de que o instalador não existe na branch de auditoria permanece correta, mas a conclusão de que o workflow não é reproduzível por essa ausência estava incorreta/incompleta: o job faz checkout explícito da branch `decompiler`, onde o instalador existe.

A dependência do instalador, portanto, está satisfeita na árvore efetivamente selecionada pelo passo de checkout, conforme a inspeção estática. Isso não prova que o workflow completo execute com sucesso.

## Limitações ainda abertas

- O workflow não foi disparado.
- O instalador não foi executado.
- O ZIP não foi baixado e o checksum não foi recalculado nesta auditoria.
- A origem oficial/proveniência do valor SHA-256 fixado não foi verificada independentemente nesta etapa.
- Não foram compilados nem executados Ghidra, scripts Java, PE, DLL, OCX ou ActiveX.
- A diferença entre as versões do workflow e dos scripts nas duas branches requer controle explícito de revisão: o workflow da branch de auditoria consome o código da branch móvel `decompiler`, não o conteúdo versionado junto com ele na branch de auditoria.
- Nenhum workflow foi iniciado; nenhum artefato foi produzido.

## Segurança e escopo

Nenhuma escrita na branch `decompiler`. Nenhuma alteração em `main`. Nenhuma execução de binários do projeto, DLL, OCX ou ActiveX. Nenhum acesso ao banco de produção/Neon.

## Resultado

AUD-512 fica parcialmente retificado: o arquivo está ausente na árvore da branch de auditoria, mas presente na branch efetivamente clonada pelo workflow. O principal risco restante não é a ausência do instalador, e sim a dependência de conteúdo mutável de `decompiler` e a divergência entre as duas versões do workflow. A execução continua pendente de decisão explícita e de revisão de proveniência/imutabilidade.
