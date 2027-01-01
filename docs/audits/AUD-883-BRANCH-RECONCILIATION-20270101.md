# AUD-883 — Reconciliação das branches do repositório
Date: 2027-01-01
Target branch: `reconstruction/vb6-source-parser-20261230`
Base HEAD before this audit: `3b32e8ccc8afc6d117bf6e0dc85eed07746f111b`

## 1. Objetivo e método

Foi feita leitura da lista de branches do GitHub, comparação de refs selecionadas contra a branch-alvo, inspeção das árvores Git de `decompiler` e `reconstruir`, e atualização do refspec local para buscar todas as branches remotas.

A branch-alvo estava sincronizada com `origin/reconstruction/vb6-source-parser-20261230` no SHA acima. O clone local originalmente buscava somente essa branch; foi adicionado o refspec `+refs/heads/*:refs/remotes/origin/*` e executado `git fetch origin --prune`. Foram materializadas 34 refs remotas. O fetch alterou referências Git, não arquivos versionados da árvore de trabalho.

## 2. Resultado da inspeção

### Branches remotas encontradas

```text
audit/dbbingo-origem-2004-20261215
audit/decompiler-integral-20261215
audit/engenharia-reversa-20261213
audit/reconciliacao-aud01-aud03
audit/vb-decompiler-ci-20261215
ci/sorteio-codex-aws
codex/marco05-work-d251a5a
codex/p0-descriptor-provenance-20261216
codex/p0-descriptor-provenance-20261216-v2
codex/p0-descriptor-provenance-20261216-v3
codex/p0-descriptor-provenance-20261216-v4
codex/p0-descriptor-provenance-20261216-v5
codex/p0-descriptor-provenance-20261216-v6
codex/p0-descriptor-provenance-20261216-v7
codex/p0-descriptor-provenance-20261216-v8
codex/p0-descriptor-provenance-20261216-v9
codex/p0-descriptor-provenance-20261216-v10
codex/p0-descriptor-provenance-20261216-v11
codex/p0-descriptor-provenance-20261216-v12
codex/python-qt-functional-port-20261221
decompiler
docs/aud-242-form-descriptor-20261228
docs/relatorio-mestre-reconstrucao-20261224
integration/frm-senha-mes-clean-20261222
integration/p0-descriptor-clean-20261222
main
reconstruction/vb6-source-parser-20261230
reconstruir
recovery/frm-senha-mes-cross-audit
work/bassenhames-update-cfg-20261223
work/full-schema-legacy-regressions-20261223
work/msvbvm60-engine-cfg-20261223
work/runtime-receiver-instance-20261223
```

### Amostras de conteúdo útil, mas histórico

- `decompiler` (`b1dcefca3f9e28227c91d5b49edd0e5bcad50248`, commit de 2026-12-23): árvore histórica extensa, com relatórios de DataEnvironment/MSDERUN, DSX, ADO, recuperação de formulários e os relatórios R64/R65/R67 ligados ao inventário estrutural de frmSenhaMes. Seu commit de ponta não contém as auditorias AUD-881/AUD-882, que são posteriores.
- `reconstruir` (`84a600519ae847a54be15ebef61a50932d0dfc40`, commit de 2026-12-14): contém a revisão histórica do parser nativo DSX, com inventário declarado de 34 comandos, 79 parâmetros e 19 Recordsets, além de validações estáticas. Esse material é anterior à cadeia atual de evidências e não prova novos callsites DSX.
- `docs/relatorio-mestre-reconstrucao-20261224` (`b40745b49b5207338c17dcd53537e101963c31da`, commit de 2026-12-25): contém documentação de continuidade BASSENHAMES; não substitui o estado posterior do branch atual.
- `docs/aud-242-form-descriptor-20261228` (`f9b0f4aa2fdf0226a9a002b82c41fa137b46b46f`, commit de 2026-12-30): ramo de auditoria documental de descritores, anterior à sequência AUD-875–AUD-882.
- As branches `work/*`, `integration/*`, `recovery/*` e `codex/*` inspecionadas contêm snapshots e linhas de trabalho históricas sobre CFG, receivers, descritores, schema e migração Python/Qt. Nenhuma evidência consultada justifica substituir arquivos atuais ou declarar novos objetivos/DSX concluídos.

## 3. Resultado da comparação de histórico

As comparações GitHub `base...head` indicaram grandes divergências (centenas a milhares de commits reportados à frente e diferenças de arquivos muito extensas). A comparação local após fetch mostrou que `git merge-base HEAD origin/<branch>` não produziu um commit-base comum para as branches históricas amostradas. Portanto, não é seguro executar merge, rebase ou cherry-pick em lote: há risco de introduzir árvores antigas, apagar o layout atual ou duplicar evidências.

As respostas do endpoint de comparação também podem limitar a lista de arquivos retornados; o número de arquivos exibidos não deve ser interpretado como inventário integral de uma branch. A análise de árvore confirmou que `decompiler` e `reconstruir` possuem milhares de caminhos históricos não presentes na árvore atual, em estruturas paralelas.

## 4. Reconciliação com a branch atual

- Branch mantida: `reconstruction/vb6-source-parser-20261230`.
- HEAD remoto/local antes deste documento: `3b32e8ccc8afc6d117bf6e0dc85eed07746f111b`.
- AUD-881 e AUD-882 permanecem como evidências mais recentes para o eixo de runtime/typelib.
- O refspec local agora acompanha todas as branches remotas, evitando que futuras inspeções dependam de fetch restrito à branch corrente.
- Nenhum arquivo-fonte recuperado foi substituído por uma versão de branch histórica.
- Nenhuma alteração foi feita em `roadmap.json`: seus campos `as_of=2026-12-18` e `observed_commit=17790289bd6ad4a88d2647150d5360c08a3140dc` são uma fotografia histórica; mudar apenas a data/commit sem recalcular métricas e reconciliar checkpoints seria incorreto.
- Os 34 comandos DSX inventariados e 23 pendentes continuam sem reclassificação por esta auditoria. Não se presume que a diferença aritmética de 11 represente comandos resolvidos.
- Objetivos 6 e 7 continuam abertos. Esta auditoria de branches não altera seu estado.

## 5. Próxima ação segura

Fazer reconciliação seletiva por arquivo e evidência, não por branch inteira: comparar os relatórios históricos DSX/ADO e formulários com os artefatos atuais, validar identidade por SHA-256 e origem, e só então portar documentos ou código que tragam conteúdo material ainda ausente. Para o eixo de runtime, continuar a proveniência do argumento de contexto do parser case-6 e da chave de 16 bytes conforme AUD-882.

## 6. Integridade da árvore de trabalho

No início da inspeção, os arquivos recuperados abaixo estavam não rastreados e foram preservados:
- `reconstruction/gerencial/`
- `reconstruction/sorteio_vb6/Form1.frm`, `Form1.frx`, `Project1.vbp`, `Project1.vbw`
- `reconstruction/sorteio_vb6/frmConfigGeralRodada.frm`, `frmConfigGeralRodada.frx`
- `reconstruction/sorteio_vb6/frmDtIniSorteio.frm`, `frmDtIniSorteio.frx`
- `reconstruction/sorteio_vb6/frmProgramacao.frm`, `frmProgramacao.frx`
- `reconstruction/sorteio_vb6/frmSelecConfig.frm`
- `reconstruction/sorteio_vb6/frmSorteioRandomico.frm`

Não adicionar esses arquivos ao stage como efeito colateral da reconciliação.
