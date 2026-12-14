# PEOS — Readback da recuperação dirigida MSVBVM60.DLL

Data: 2026-12-14. Branch decompiler. Commit executado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63.
Run de recuperação: https://github.com/alexoaraujo/sorteio/actions/runs/49293726999
Run histórico: 49289183316, commit 557c9aba00052bf332f10e4eacdc6183f14859e1.

## Custódia histórica — PASS

Job 151667538152 concluído com sucesso. Artefato msvbvm60-historical ID 16753983404, 3279 bytes, SHA-256 09550cf91ed258eed40406e9e84ef68b54b3818f8858d6028f16885e06d54b6a. ZIP baixado, CRC e SHA-256 recalculados e conferidos. Relatório: 41/41 registros PASS, 41 nomes únicos, 665 arquivos internos (excluindo os manifestos checkpoint.json). A CI verificou tamanho e digest dos ZIPs, CRC, conjunto de membros, hashes internos, identidade do commit histórico e hash de origem. O relatório não é uma certificação de equivalência.
Também foram revalidados localmente nove checkpoints anteriormente baixados, incluindo os três do Sorteio.exe, os dois da MSVBVM60.DLL, os três da MSDERUN.DLL e o contrato MSADO15.DLL, além do inventário. Os hashes de origem foram reconciliados com o inventário e o manifesto MDAC.

## Recuperação da evidência faltante — HOLD

Job 151667537662: restauração dos dois checkpoints anteriores PASS; instalação Ghidra verificada PASS; autoanálise em andamento na última consulta. A recuperação foi configurada para preservar o projeto e distribuir exportação por 16 lotes, sem refazer desmontagem. Nenhum lote ou pseudocódigo da DLL foi certificado neste readback. A causa raiz do SIGTERM histórico permanece indeterminada.

## Gates

Custódia dos artefatos publicados na matriz original: PASS 41/41. Cobertura prevista original: 41/42, descompilação MSVBVM60.DLL ainda HOLD. Projeto Ghidra, lotes e consolidação final pendentes. Equivalência de SortearTodasBolas e persistência BolasRodada permanecem HOLD. Nenhum original alterado.
