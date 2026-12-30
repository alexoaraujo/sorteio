# AUD-454 — Proveniência da fonte citada na auditoria dos timers

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Verificação do repositório

A AUD-382 cita como fonte `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`. Foi consultada a árvore Git recursiva do HEAD `9de3e4a2601819b8ae121b6a0550161ebf2e8026`.

A árvore atual não contém `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm` nem qualquer outro arquivo `.frm` além do shell recém-criado `reconstruction/sorteio_vb6/frmMain.frm`. A árvore contém os relatórios AUD-382 e o inventário `Sorteio/decompile/Sorteio.txt`, mas não o arquivo de fonte desassemblada citado.

## Consequência

As conclusões de AUD-382 permanecem registradas como resultados históricos daquela análise; contudo, nesta rodada não foi possível reproduzir diretamente sua inspeção a partir do arquivo de fonte citado, porque esse artefato não está versionado no HEAD examinado. A validação cruzada disponível limita-se aos relatórios anteriores e ao inventário de nomes/endereço.

Não se deve declarar que o fonte `.frm` está disponível no repositório nem usá-lo como entrada de reconstrução até que o arquivo seja localizado/versionado com proveniência verificável.

## Próximo passo

Recuperar o artefato exato citado em AUD-382 (ou um dump equivalente com hash e origem) e anexar sua identidade ao relatório. Até lá, manter os offsets e contratos temporais sem novos nomes simbólicos, sem implementar timers e sem inferir intervalos de designer.

## Segurança

Somente leitura da árvore Git e dos relatórios. Nenhum binário foi executado, nenhum componente COM/OCX foi carregado, nenhum build/teste foi executado e nenhum banco foi acessado. Nenhuma alteração em `main` ou merge.
