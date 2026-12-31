# AUD-830 — Inventário ampliado de TypeLibs e investigação do slot vtable +0x38C

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referência de comparação:** \`docs/aud-242-form-descriptor-20261228\`  
**Objetivo:** ampliar a busca por metadados COM que pudessem identificar o método chamado indiretamente por \`[reg+0x38C]\` nos procedimentos AUD-829.

## 1. Método e segurança

Foram varridos todos os arquivos \`*.DLL\` e \`*.OCX\` da pasta \`Sorteio/\`, além de \`STDOLE2.TLB\` (que é um contêiner PE com recurso TypeLib, não um TLB MSFT avulso).

- A extração MSFT e SLTG foi feita diretamente dos bytes PE.
- Recursos SLTG foram extraídos sem carregar ou executar os módulos e decodificados com \`winedump-stable\`, do pacote Ubuntu \`wine64-tools 9.0~repack-4build3\`.
- O parser não registra componentes, não ativa COM/ActiveX e não executa o programa.
- SHA-256 e tamanho de arquivo são registrados para todos os candidatos no manifesto versionado.

## 2. Resultado da varredura dos 31 candidatos

| Categoria | Quantidade |
|---|---:|
| DLL/OCX/contêineres candidatos | 31 |
| TypeLibs MSFT parseadas | 16 |
| TypeLibs SLTG extraídas para decodificação | 2 |
| Sem recurso MSFT/SLTG reconhecido | 13 |
| Membros MSFT com \`vtable_offset=0x038C\` | 0 |
| Registros SLTG \`vtblpos\` decodificados | 37 |
| Registros SLTG com \`vtblpos=0x038C\` | 0 |

Os 16 recursos MSFT incluem \`MSVBVM60.DLL\`, \`MSDERUN.DLL\`, \`MSSTDFMT.DLL\`, \`SASMTP.dll\`, \`scrrun.dll\`, \`tishare6.dll\`, \`STDOLE2.TLB\` e os OCX originais DataWidgets, True DB e controles auxiliares.

Os dois recursos SLTG identificados são:
- \`OLEPRO32.DLL\`: 32 TypeInfos e 37 campos \`vtblpos\`; todos os offsets decodificados ficam entre \`0x0C\` e \`0x60\`, sem correspondência com \`0x38C\`.
- \`gtdate32.ocx\`: 39 TypeInfos (17 enums, 18 módulos, uma interface, duas dispatch interfaces e uma coclass); o dump não emite registros \`vtblpos\`. Portanto, esse resultado não é tratado como prova de que todos os membros de sua interface estejam descritos em formato vtable.

## 3. Artefatos versionados

- \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-830-COM-TYPELIB-CANDIDATES-20261231.csv\`: manifesto dos 31 candidatos, tamanhos, status e SHA-256.
- \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-830-SLTG-VTABLE-RECORDS-20261231.csv\`: 37 registros \`vtblpos\` extraídos de \`OLEPRO32.DLL\`.
- \`tools/vb6_typelib_inventory.py\`: suporte a varredura ampla, classificação de recursos sem TypeLib e extração SLTG.
- \`tools/vb6_sltg_typelib_audit.py\`: decodificação estrutural SLTG com winedump e inventário dos offsets.
- Testes em \`tools/tests/test_vb6_typelib_inventory.py\` e \`tools/tests/test_vb6_sltg_typelib_audit.py\`.
- O artefato Actions \`18363559343\` (run \`53049622005\`) contém os dumps completos, JSONs e CSVs de suporte.

**Validação final:** [GitHub Actions — run 53050092005](https://github.com/alexoaraujo/sorteio/actions/runs/53050092005) terminou com sucesso. O artefato registra 31 candidatos, 16 recursos MSFT, dois SLTG decodificados, 13 sem recurso MSFT/SLTG, 37 registros `vtblpos` e zero correspondências `0x38C`. Os dois decodificadores SLTG terminaram com exit code 0.

## 4. Interpretação

Não foi encontrado método TypeLib com offset de vtable \`0x38C\` nos 16 recursos MSFT, nem entre os 37 campos \`vtblpos\` SLTG efetivamente decodificados. O TypeLib SLTG do GTDate32 não fornece \`vtblpos\` no dump do winedump, por isso não se afirma que todos os seus membros tenham sido comparados.

Combinado com AUD-829 — em que os 12 candidatos \`[reg+0x38C]\` usam o ponteiro receptor derivado de \`[EBP+0x8]\` — o resultado torna mais provável que o slot pertença a uma interface interna do objeto VB6 receptor, não a um método exposto pelos TypeLibs examinados. Isso permanece hipótese de classificação, não identificação de interface ou ABI.

**Conclusão:** AUD-830 fecha a busca nos TypeLibs MSFT/SLTG encontrados e decodificáveis no repositório. A convenção de limpeza do método \`+0x38C\` continua desconhecida; AUD-829 permanece aberto.

## 5. Próxima etapa — AUD-831

1. Investigar a interface interna do receptor VB6 passado em \`[EBP+0x8]\`.
2. Correlacionar os 12 callsites \`+0x38C\` com os metadados de classe/form e os GUIDs já auditados em AUD-242.
3. Procurar a definição da interface no runtime VB6 ou em metadados de form não representados nas TypeLibs OCX.
4. Não inferir \`RET n\` nem saldo de ESP sem epílogo ou contrato comprovado.
5. Retomar o rastreamento de ESP nos três alvos de 32 bytes somente após identificar a limpeza da chamada indireta.

## Integridade

Os binários originais permaneceram somente leitura. Os hashes do manifesto são usados como baseline de comparação na CI. Nenhum merge foi realizado.
