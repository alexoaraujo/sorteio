# AUD-739 — Reconciliação documental dos VBP e metadados ControlInfo — 2026-12-30

## Escopo e proveniência

Auditoria estática, somente leitura. Os arquivos abaixo foram recuperados do branch histórico `decompiler`, commit `db253835c6e7e55c2a77b155f356fa00e5baa957` (tree `f3e30a7f995a6b7ecb00ad3efb7ec4363281ad80`). Não foram executados VB6, EXE, DLL, OCX, typelib, COM ou banco de dados.

A tentativa anterior de obter artefatos Actions dos seis runs 49591049852, 49593242378, 49602776442, 49603686041, 49605376366 e 49609097777 retornou listas vazias por run. Isso não impede a recuperação de conteúdo versionado: os arquivos foram encontrados diretamente na árvore Git do commit histórico.

## VBP recuperados e hashes Git blob

| Arquivo | Blob SHA | Bytes | Forms | Modules | Classes | Objects | References |
|---|---|---:|---:|---:|---:|---:|---:|
| `decompiler/02_CODIGO_RECUPERADO/Project.cloud.vbp` | `331f9c62258e8534f3030cf326401ce85841045d` | 1932 | 9 | 8 | 0 | 8 | 2 |
| `decompiler/02_CODIGO_RECUPERADO/Project.vbp` | `5f34802f65a5151aefb7590bd5e0eb95fcc8f1c0` | 1920 | 9 | 8 | 0 | 8 | 2 |
| `decompiler/15_SORTEIO_EXE/06_EQUIVALENCIA/SorteioEquivalencia.vbp` | `90e78ecc8a2057581e04243dea01748260bb495d` | 5347 | 0 | 62 | 8 | 0 | 0 |

### Comparação Project.vbp × Project.cloud.vbp

Os dois arquivos possuem as mesmas declarações de Forms, Modules, Objects, propriedades do projeto e configurações de compilação. As diferenças identificadas estão nas duas linhas `Reference=`:

- `Project.vbp`: caminhos relativos `..\\..\\Sorteio\\STDOLE2.TLB` e `..\\..\\Sorteio\\MSDERUN.DLL`.
- `Project.cloud.vbp`: caminhos relativos `..\\sorteio_original\\STDOLE2.TLB` e `..\\sorteio_original\\MSDERUN.DLL`.

Ambos mantêm as mesmas identidades GUID/versões das duas referências e os mesmos oito controles OCX declarados. O sufixo cloud indica variante de caminhos, não prova de portabilidade, disponibilidade local das dependências ou compilação bem-sucedida.

### Projeto de equivalência

O `SorteioEquivalencia.vbp` recuperado contém 62 entradas `Module=` e 8 entradas `Class=` (70 componentes de código no total), sem Forms, Objects ou References declarados nesse arquivo. Portanto, não se deve descrever esse arquivo como “69 módulos + 8 classes”. A contagem exata deste blob é 62 módulos + 8 classes. O conteúdo inclui suites, mocks, adaptadores e unidades recuperadas; não equivale a 70 módulos de negócio originais.

## ControlInfo / evento de DataEnvironment

Fontes:
- `DE_CONTROLINFO.csv`, blob `50b6d90e53445a6c8198f09a7bada78ce31d396c`, 21 registros de dados.
- `DE_CONTROLINFO_EVENT_TABLE.csv`, blob `f4b68893290d4c307faad4231a5b278f525b50f4`, 21 registros de dados.

Resultado da tabela de eventos: 1 registro com status `event_declared`, para `DataEnvironment`; os outros 20 registros têm status `no_local_event_entries`. O único registro declarado informa event_id `FFFFFFFA`, member_id `60030000`, tabela `0040F3A8` e ponteiro `0040F870`.

Isso é evidência estática de um evento declarado no descritor do DataEnvironment. Não identifica, por si só, o evento de qualquer um dos 104 MethodLinks nativos dos formulários, nem valida os 13 nomes candidatos extraídos lexicalmente no AUD-737.

## MethodLinks — integridade da fonte

`FORM_METHODLINKS_V4.csv` foi recuperado com blob SHA `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4`, 123 linhas incluindo cabeçalho (122 registros). A distribuição e os 104 destinos nativos continuam sujeitos às ressalvas do AUD-733/AUD-737: igualdade de VA e strings no pseudocódigo não comprovam dispatch ou semântica runtime. O AUD-737 utiliza uma versão/fonte de trabalho com SHA diferente; qualquer comparação de linha a linha deve registrar explicitamente a versão do CSV.

## Limites e ações pendentes

1. Os VBP foram recuperados da branch histórica `decompiler`, não da branch de trabalho `reconstruction/vb6-source-parser-20261230`; a tentativa de fetch dos mesmos caminhos na branch de trabalho retornou 404. Não copiar esses arquivos para a branch de trabalho nem substituir artefatos sem uma etapa de reconciliação e revisão.
2. Obter e comparar a variante consolidada VBP citada em registros históricos de roadmap; ela não é o mesmo arquivo que `SorteioEquivalencia.vbp` recuperado aqui.
3. Recuperar o manifesto original dos 50 candidatos a eventos e reconciliá-lo com os 13 casos `UnknownEvent` do AUD-737.
4. Correlacionar os descritores de controles dos formulários com MethodLinks por objeto, índice, VA e fonte de evento. Não promover candidatos lexicais a eventos confirmados.
5. Permanecem bloqueados compilação, execução, equivalência visual/runtime e validação das dependências OCX/TLB/DLL.

## Conclusão

A evidência histórica de VBP é real e versionada. Foram recuperados dois VBP de projeto original com 9 Forms, 8 Modules e 8 Objects, além de um VBP de equivalência com 62 Modules e 8 Classes. A variante cloud difere nos caminhos das duas referências, não na identidade das dependências. A trilha ControlInfo analisada confirma uma declaração local de evento para DataEnvironment, mas não resolve os eventos dos formulários. A reconstrução semântica integral continua incompleta.
