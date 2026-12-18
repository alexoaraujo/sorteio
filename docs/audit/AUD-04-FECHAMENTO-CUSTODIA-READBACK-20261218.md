# AUD-04 — Fechamento de custódia e readback documental

**Data de corte:** 2026-12-18  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `decompiler`

## 1. Linha de base e comparação Git

- HEAD de base registrado antes da inclusão dos entregáveis: `b28b3433c25c94fffea736aa7d25db0f26793ee6`.
- HEAD após publicação dos entregáveis: `ac0d8b7670c2f5fca18833dc616f6e2bd77a504e`.
- Resultado da comparação GitHub: `ahead`, 3 commits, 0 atrás, 3 commits totais.
- Arquivos no diff agregado: exatamente três arquivos novos em `docs/audit/`.
- Alterações agregadas: 140 linhas adicionadas, 0 removidas.
- Nenhum arquivo existente aparece como modificado ou removido nesse intervalo de comparação.

## 2. Readback dos entregáveis

Os três documentos foram recuperados novamente da branch `decompiler`. Os identificadores abaixo são os blob SHAs retornados pelo GitHub no readback:

| Documento | Blob SHA |
|---|---|
| AUD-01 | `9568ad072c1d4bbf0181305a900d7017effdbca3` |
| AUD-02 | `62fb41d613014b68afdc73c9a6c436537166cf54` |
| AUD-03 | `2f155e290ff712783ab2b212cddabf43b651dce6` |

## 3. Checkpoints históricos relidos

| Checkpoint | Blob SHA lido na branch | Estado declarado no próprio arquivo |
|---|---|---|
| `decompiler/33_ALTERACONFIG/MARCO05_CHECKPOINT.json` | `ad057f26b6169bc8ae3b14107de5e4ea2f17705b` | PARTIAL |
| `decompiler/33_ALTERACONFIG/MARCO06_CHECKPOINT.json` | `ee2bf954b6ed79b5f62c5ce38b30ccfcb3be58b7` | BLOCKED |
| `decompiler/vb decompiler/REFERENCIAS/15_SORTEIO_EXE/ULTIMO_PONTO.md` | `4ad2af408ead572627f3bd596c867a81a8ea5edb` | Inventário parcial; não certificado, conforme o próprio documento |

Esses valores são identificadores Git de blobs, não hashes SHA-256 dos arquivos.

## 4. Readback REV32-BQ

Foi consultada a lista de execuções associadas ao HEAD final com evento `push`. A consulta retornou zero execuções. Portanto, não há run ID, artifact ID ou pacote de evidência REV32-BQ validável nesta etapa.

O workflow existente define uma análise estática REA/Ghidra, mas a existência do YAML não demonstra que a análise foi executada. REV32-BQ permanece PENDENTE, conforme AUD-03.

## 5. Limites da conclusão de custódia

O diff Git comprova que, no intervalo entre os dois HEADs indicados, somente os três documentos AUD foram adicionados; não houve modificação ou exclusão de arquivos existentes nesse intervalo. Isso sustenta a preservação versionada dos checkpoints e artefatos no intervalo auditado.

Este readback não é uma comparação byte a byte de todos os binários externos, cópias locais, bancos de dados ou artefatos CI históricos. Não declara equivalência semântica, execução de runtime, integridade de ambientes externos ou ausência absoluta de segredos em todo o histórico do repositório.

## 6. Estado final dos entregáveis

| Marco | Resultado |
|---|---|
| AUD-01 — Matriz HEAD/checkpoints | DOCUMENTADO / READBACK |
| AUD-02 — Exposição sem segredos | DOCUMENTADO / READBACK |
| AUD-03 — Readback REV32-BQ | DOCUMENTADO; execução do workflow pendente |
| AUD-04 — Custódia e readback documental | DOCUMENTADO / READBACK |

## 7. Decisão

O fechamento documental AUD-01 a AUD-04 está registrado para o intervalo Git auditado. A auditoria técnica global permanece ABERTA: REV32-BQ precisa de execução e validação independente do artefato; os marcos AlteraConfig permanecem nos estados PARTIAL/BLOCKED registrados nos checkpoints.

Nenhum binário original, checkpoint histórico ou banco de dados foi alterado por este documento. AUD-04 é aditivo e não promove pendências técnicas a concluídas.
