# Auditoria integral — baseline de 15/12/2026

Commit examinado: `6f1de6166558d813a173a4df6fe8de579a16b157`; árvore decompiler `e1cec65e72f2b35ffe0810d37ecfad983bab0dfe`. Inventário Git recursivo sem truncamento, metadados de todos os arquivos (não leitura semântica integral).

- 2.041 arquivos; 109 subdiretórios; 81.929.332 bytes versionados.
- 1.279 blobs distintos; 739 grupos de conteúdo idêntico; 762 caminhos adicionais idênticos. Preservar histórico, não deduplicar automaticamente.
- 326 JSON, 593 CSV, 399 Markdown, 101 Python; nenhuma colisão de caminho por minúsculas na consulta.
- 3 arquivos vazios: `02_CODIGO_RECUPERADO/basCONST.bas`, `vb decompiler/HISTORICO/2026-12-14_BASE/Rotinas.bas`, `vb decompiler/REFERENCIAS/02_CODIGO_RECUPERADO/basCONST.bas`. Revisar significado; não preencher sem evidência.
- 15/15 JSON de 21_RECOVERY_CONTROL lidos, parseados e SHAs conferidos com a árvore. 13 checkpoints semânticos permanecem PARTIAL e registram 23 DSX pendentes.
- Workflow 49 [49609097777](https://github.com/alexoaraujo/sorteio/actions/runs/49609097777): jobs 152773150456 e 152773151151 concluídos com sucesso, conferidos por API. ZIPs não reextraídos independentemente.
- Roadmap: 4 PASS, 6 PARTIAL, 2 BLOCKED. Marco 05: 11/34 DSX resolvidos; receptor efetivo, base MethodLinks e produtor IStream ainda abertos. Marco 08: 184 intervalos FRX e 104 âncoras nativas; sem equivalência dinâmica. Marco 10: 1.470 avaliações planejadas, zero executadas segundo dashboard. Marco 11: 16 pares divergentes preservados.
- README histórico descrevia binários não publicados, mas a árvore atual contém originais e MDAC extraído. Corrigir escopo temporal, sem apagar documentação antiga.
- Próxima fronteira semântica mantida: 6601E684, 6600377F, consumidores de +2C, receptor COM, MethodLinks, IStream, DSX.

## Auditoria de conteúdo reproduzível

A partir de um checkout Git completo, executar:

```sh
python decompiler/47_INTEGRAL_AUDIT/audit_tree.py --commit 6f1de6166558d813a173a4df6fe8de579a16b157 --out /tmp/decompiler-audit.json
```

Lê cada blob original em Git, verifica identidade e calcula SHA-256, analisa JSON, AST Python, CSV e referências locais VBP, registra candidatos a revisão. Não executa originais nem código recuperado, não acessa AWS, não imprime conteúdos, não publica automaticamente o relatório. Extensões não contempladas pelos validadores especializados recebem apenas verificação de identidade/hash. Alertas são candidatos, não defeitos automaticamente confirmados. O script foi adicionado nesta revisão; execução integral do checkout ainda não observada. Acesso por conector permitiu ler os checkpoints e metadados; clone local indisponível. Não há promoção de maturidade ou declaração de equivalência.


## Execução integral e correções propostas — 15/12/2026

[Workflow 50](https://github.com/alexoaraujo/sorteio/actions/runs/49613544736), job 152789127051: PASS, 6/6 testes sintéticos; 2.041/2.041 blobs por caminho lidos e SHA-256 calculado, 1.279 objetos únicos, 81.929.332 bytes. Nenhum JSON inválido, chave JSON duplicada, erro AST Python ou referência VBP ausente detectado. Cinco alertas: dois caminhos CSV idênticos e três arquivos vazios. Leitura individual adicional de 13 VBP: 272 referências locais, zero ausentes. Artefato 16915775823; readback de logs e metadados, ZIP não reextraído.

Comparação das 31 entradas do inventário COM com a árvore original: 30 coincidiam em tamanho e hash Git; ctrlPainel.ocx tinha tamanho correto (61.440), mas hash incorreto. Corrigidos o ponto e vírgula sem aspas em SSLstBar.ocx e o hash Git de ctrlPainel.ocx nas duas cópias de inventário COM fora de HISTORICO. Não alterar binários nem preencher arquivos vazios sem evidência. A aprovação pós-correção ainda depende da nova execução. O resultado estrutural não promove marcos semânticos. Ver readback.json.


[Workflow 50 — pós-correção](https://github.com/alexoaraujo/sorteio/actions/runs/49613814806), job 152790090847 PASS: 2.046/2.046 caminhos do commit 407f3a24aec8b8c5ef2f87c4570eed01ebca7122; 1.284 blobs únicos, 82.187.917 bytes, 31/31 entradas COM com tamanho/hash corretos, duas cópias idênticas, zero alertas CSV; três arquivos vazios preservados. Artefato 16914682728, metadados e logs verificados, ZIP não reextraído. Não certifica compilação ou equivalência.
