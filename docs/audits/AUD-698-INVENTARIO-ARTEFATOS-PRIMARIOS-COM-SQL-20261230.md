# AUD-698 — Inventário de artefatos primários VB6, COM e SQL no branch

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Método

Inspeção da árvore Git recursiva da branch (586 arquivos; resposta não truncada). Apenas nomes e extensões foram inventariados; nenhum binário foi carregado ou executado.

## Resultado

1. Não há projeto VB6 original versionado. Os únicos arquivos `.vbp`, `.frm` e `.cls` encontrados são o shell reconstruído:
   - `reconstruction/sorteio_vb6/SorteioReconstrucao.vbp`;
   - `reconstruction/sorteio_vb6/frmMain.frm`;
   - `reconstruction/sorteio_vb6/cSorteioRandomicoState.cls`.
2. Não foram encontrados arquivos `.frx`, `.ctl`, `.ctx`, nem fontes de classes/controles originais.
3. Não foi encontrado nenhum arquivo `.sql` na branch.
4. A árvore contém artefatos binários de distribuição/instalação e dependências COM, incluindo `Sorteio/Sorteio.exe`, `Sorteio/MSVBVM60.DLL`, `Sorteio/ctrlCartela15.ocx`, `Sorteio/ctrlPainel.ocx`, `Sorteio/tdbgpp.dll` e bibliotecas relacionadas. A presença desses arquivos não fornece código fonte, identidade de typelib/interface, versão efetiva em runtime ou proveniência do banco. Nenhum foi carregado, inspecionado por execução ou executado.
5. A listagem de arquivos de decompilação contém `Sorteio.bas`, `Sorteio.txt` e `Sorteio.vdd`, além de revisões/análises auxiliares. O inventário não converte o `.vdd` em fonte VB6 nem identifica seus registros.

## Conclusão

As lacunas de fonte primária permanecem: projeto/designer/classes/controles VB6 originais, typelibs e contratos COM verificáveis, e export SQL original. O shell reconstruído e as transcrições não substituem esses artefatos. Os binários listados permanecem fora de execução e não foram usados para inferir contratos.

## Integridade

Branch examinada: `docs/aud-242-form-descriptor-20261228`  
Árvore: 586 arquivos, `truncated=false`.

Sem execução de `Sorteio.exe`, DLL, OCX ou ActiveX; sem Registry, SQL ou acesso ao banco. Nenhuma implementação funcional alterada.
