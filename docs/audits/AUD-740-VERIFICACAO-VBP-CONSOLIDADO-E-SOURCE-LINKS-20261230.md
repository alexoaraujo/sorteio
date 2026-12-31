# AUD-740 — Verificação integral do VBP consolidado e vínculos de fonte — 2026-12-30

## Escopo

Reconciliação estática e read-only do projeto de equivalência VB6 no commit histórico `5d71061892bb5a8c4aad2e08e076aaab8606d0c2` da branch `decompiler`. Nenhum EXE, DLL, OCX, typelib, COM ou banco foi executado/carregado/acessado. Nenhum merge ou alteração dos arquivos originais foi realizado.

## Identidade e hash do VBP

Arquivo baseline:
- `decompiler/15_SORTEIO_EXE/06_EQUIVALENCIA/SorteioEquivalencia.vbp`
- Git blob SHA: `90e78ecc8a2057581e04243dea01748260bb495d`
- SHA-256 recalculado localmente: `5513fa6e4bc0ad18627396fb5464f44ec547a8307256278f5872f320592cf947` — coincide com `original_sha256` do readback histórico.

Arquivo consolidado:
- `decompiler/15_SORTEIO_EXE/06_EQUIVALENCIA/SorteioEquivalencia.consolidado.vbp`
- Git blob SHA: `3550d26edce29cc6dbaede533dd2170e20bca414`
- SHA-256 recalculado localmente: `146335690625ffbd12c94d7906b91392c23054436c3aead21d2dae6ab52ccb6e` — coincide com `candidate_sha256` do readback histórico.
- 5.989 bytes, 91 linhas de texto.

## Contagem estrutural recalculada

| Medida | Baseline | Consolidado |
|---|---:|---:|
| Module= | 62 | 69 |
| Class= | 8 | 8 |
| Componentes declarados | 70 | 77 |
| Entradas de componente com caminho explícito | 70 | 77 |
| Entradas sem caminho | 0 | 0 |

Os 7 módulos adicionais são:
- `basBindersComandoRecuperados`
- `basFinalizaRodadaRecuperado`
- `basInicializacaoRecuperada`
- `basFluxoProgramacaoRecuperado`
- `basRotinasFormatacaoRecuperada`
- `basAgendaEstadoRecuperado`
- `basSequenciaSorteioRecuperada`

## Verificação de existência dos caminhos

Todos os 77 caminhos de Module/Class declarados no VBP consolidado foram resolvidos relativamente ao diretório do projeto e consultados individualmente na árvore Git do mesmo commit `5d71061892bb5a8c4aad2e08e076aaab8606d0c2`.

Resultado: **77/77 caminhos existem** no commit examinado; 0 ausências; 77 caminhos únicos. Isso verifica integridade referencial dos arquivos declarados, não compilabilidade VB6, correção semântica ou execução.

## Hashes das sete adições

Os sete arquivos adicionados foram recuperados do mesmo commit e gravados em área local temporária. O SHA-256 local calculado para cada arquivo coincide com o hash registrado no readback do workflow 49686487685:

| Arquivo | SHA-256 local = readback |
|---|---|
| `basBindersComandoRecuperados.bas` | `e5fb27ede6b50f800c7a177c3e1712f28ea7cb404784fa4f05adeb9b54bca36e` |
| `basFinalizaRodadaRecuperado.bas` | `0e6faa1ab6983da6c84c4fcf47d685450d77c183301247d1496b72ae2da507dd` |
| `basInicializacaoRecuperada.bas` | `a37a10d5b3c417705292f14c61c4ec4cdc4efea13ff9fad62f73b1d73c3e0468` |
| `basFluxoProgramacaoRecuperado.bas` | `84581a894afba9cd042e4767f2ec0b09e8af67612ee7141ab90862775a822a39` |
| `basRotinasFormatacaoRecuperada.bas` | `3e0ce7dfd5a0bf6a18b98d868d4fb9ce4ccda44689b7c9b908212c5b50c2b14f` |
| `basAgendaEstadoRecuperado.bas` | `39c89a681ed1844be6742e24aa9618f4f5665ae648ef447342cb603e9a94f5a1` |
| `basSequenciaSorteioRecuperada.bas` | `f73ff57223c0af9a9603c95e2a24e1be8faf0f7a41767945653700742386e84a` |

## Reconciliação do readback do workflow

O readback `decompiler/42_PARALLEL_MILESTONES/vbp_consolidation/readback.json` (blob SHA `4509c84725dad7851eb415762acade5d29be54e8`) identifica:
- workflow run `49686487685`, job `153048993307`;
- artefato `16948256299`, digest ZIP `sha256:c10223e07e386b0fce3ad7608042044f4d36eb81adfb817ad74a625a5ac20230`;
- 142 procedimentos originais mapeados;
- 132 referências de fonte existentes;
- baseline com 114 vínculos de procedimentos e candidato consolidado com 132;
- 10 VAs sem referência de fonte: `00489B40`, `0048D1E0`, `0048D730`, `0048DDD0`, `0048F4B0`, `0048F850`, `0048FEA0`, `00490700`, `004902C0`, `00490AB0`;
- nenhuma colisão pública registrada;
- `compiled=false`, `certified_files=0`, `original_vb6_evaluations=0`.

A distinção de unidades é essencial: **77 entradas de componentes no VBP** não são 132 referências de procedimentos. O VBP declara 69 módulos + 8 classes; o readback informa 132 vínculos de procedimentos encontrados nesses componentes. Não somar nem equiparar essas contagens.

O ZIP do workflow não foi extraído independentemente nesta auditoria. Entretanto, o VBP versionado foi hash-verificado contra `candidate_sha256`, e os sete arquivos adicionais foram hash-verificados individualmente contra os valores de readback. O digest do ZIP é mantido como metadado de custódia, não como validação de extração.

## Limites e pendências

1. Dez procedimentos ainda não têm referência de fonte; precisam de recuperação individual por VA, sem criar nomes ou corpos artificiais.
2. O VBP consolidado é projeto de equivalência/adaptadores, não substituto comprovado do projeto original de produção.
3. Os 132 vínculos são cobertura documental estática, não prova de que os corpos sejam semanticamente equivalentes.
4. A contagem histórica de 50 candidatos de evento ainda não foi reconciliada com uma tabela primária recuperada; os 13 casos UnknownEvent do AUD-737 continuam apenas candidatos lexicais.
5. Não houve compilação, execução, validação de referências COM/OCX, equivalência visual ou confirmação de dispatch de eventos.

## Conclusão

O VBP consolidado e seus 77 caminhos de componentes estão íntegros no commit histórico examinado. Seus hashes SHA-256 coincidem com o readback do workflow; os sete módulos adicionais também coincidem individualmente. A cobertura declarada de procedimentos avançou de 114/142 para 132/142, deixando dez VAs sem fonte. A reconstrução semântica integral permanece incompleta e não certificada.
