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
| Recursos MSFT parseados pelo parser local | 16 |
| Recurso MSFT adicional decodificado por fallback winedump | 1 |
| Recursos SLTG decodificados por winedump | 2 |
| Candidatos sem recurso MSFT/SLTG reconhecido | 13 |
| Campos SLTG \`vtblpos\` decodificados | 37 |
| Campos MSFT \`VtableOffset\` decodificados | 238 |
| Total de offsets de vtable comparados | 275 |
| Correspondências com \`0x038C\` | 0 |

Os 16 recursos MSFT aceitos pelo parser local incluem o primeiro recurso de \`MSVBVM60.DLL\`, \`MSDERUN.DLL\`, \`MSSTDFMT.DLL\`, \`SASMTP.dll\`, \`scrrun.dll\`, \`tishare6.dll\`, \`STDOLE2.TLB\` e os OCX originais DataWidgets, True DB e controles auxiliares. \`MSVBVM60.DLL\` contém um segundo recurso com assinatura MSFT que o parser local rejeitou por inconsistência no bloco de offsets; o payload foi preservado e o fallback \`winedump-stable\` o decodificou com sucesso: 29 TypeInfos, 238 campos \`VtableOffset\`, máximo \`0x68\`, nenhuma ocorrência \`0x38C\`.

Os dois recursos SLTG identificados são:
- \`OLEPRO32.DLL\`: 32 TypeInfos e 37 campos \`vtblpos\`; o maior offset decodificado é \`0x60\`, sem correspondência com \`0x38C\`.
- \`gtdate32.ocx\`: 39 TypeInfos (17 enums, 18 módulos, uma interface, duas dispatch interfaces e uma coclass); o dump não emite registros \`vtblpos\`. Portanto, esse resultado não é tratado como prova de que todos os membros de sua interface estejam descritos em formato vtable.

O fallback MSFT do runtime VB6 foi decodificado separadamente: \`MSVBVM60.DLL\`, segundo recurso, com 29 TypeInfos e 238 campos \`VtableOffset\`; o maior offset é \`0x68\`. Nenhum dos campos corresponde a \`0x38C\`.

## 3. Artefatos versionados

- \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-830-COM-TYPELIB-CANDIDATES-20261231.csv\`: manifesto dos 31 candidatos, tamanhos, status e SHA-256.
- \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-830-SLTG-VTABLE-RECORDS-20261231.csv\`: 37 registros \`vtblpos\` extraídos de \`OLEPRO32.DLL\`.
- \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-830-MSVBVM60-VTABLE-SUMMARY-20261231.csv\`: resumo versionado dos 238 campos \`VtableOffset\` do segundo recurso MSFT de \`MSVBVM60.DLL\`; o detalhamento integral está no CSV do artefato Actions.
- \`tools/vb6_typelib_inventory.py\`: suporte a varredura ampla, classificação de recursos sem TypeLib e extração SLTG.
- \`tools/vb6_sltg_typelib_audit.py\`: decodificação estrutural SLTG e fallback MSFT com winedump e inventário dos offsets.
- Testes em \`tools/tests/test_vb6_typelib_inventory.py\` e \`tools/tests/test_vb6_sltg_typelib_audit.py\`.
- O artefato Actions \`18366340483\` (run \`53051901712\`) contém os dumps completos, JSONs, CSVs e manifesto SHA-256. A CI comparou os 31 hashes e tamanhos com o manifesto versionado, os 37 registros SLTG com o CSV versionado e o resumo dos 238 offsets MSFT com o CSV versionado; todas as verificações passaram.

**Validação final:** [GitHub Actions — run 53051901712](https://github.com/alexoaraujo/sorteio/actions/runs/53051901712) terminou com sucesso. O artefato registra 31 candidatos, 16 recursos MSFT parseados localmente, um recurso MSFT adicional decodificado pelo fallback, dois SLTG decodificados, 13 sem recurso, 37 `vtblpos`, 238 `VtableOffset` e zero correspondências `0x38C`. Os três dumps do winedump terminaram com exit code 0.

## 4. Interpretação

Não foi encontrado método TypeLib com offset de vtable \`0x38C\` nos 16 recursos MSFT parseados localmente, no segundo recurso MSFT do \`MSVBVM60.DLL\` decodificado pelo winedump, nem entre os 37 campos \`vtblpos\` do \`OLEPRO32.DLL\`. O \`gtdate32.ocx\` não fornece \`vtblpos\` no dump do winedump, por isso não se afirma que todos os seus membros tenham sido comparados.

Combinado com AUD-829 — em que os 12 candidatos \`[reg+0x38C]\` usam o ponteiro receptor derivado de \`[EBP+0x8]\` — o resultado torna mais provável que o slot pertença a uma interface interna do objeto VB6 receptor, não a um método exposto pelos TypeLibs examinados. Isso permanece hipótese de classificação, não identificação de interface ou ABI.

**Conclusão:** AUD-830 fecha a busca nos TypeLibs MSFT/SLTG encontrados e decodificáveis no repositório. A convenção de limpeza do método \`+0x38C\` continua desconhecida; AUD-829 permanece aberto.

## 5. Continuação — AUD-831 e próxima etapa AUD-832

A AUD-831 foi executada: os 12 callsites pertencem a \`frmProgramacao\`, todos usam \`[EBP+0x8]\`, e os slots \`+0x37C\` e \`+0x38C\` foram observados no mesmo receptor em \`Proc_10_17_49E0A0\`. Consulte \`docs/audits/AUD-831-RECEPTOR-FRM-PROGRAMACAO-VTABLE-SLOTS-20261231.md\`.

A AUD-832 deverá:
1. Identificar o significado de \`0x8001000D\` no runtime e nos metadados VB6.
2. Comparar os quatro DWORDs montados para as chamadas \`+0x37C\` e \`+0x38C\`, sem presumir que sejam \`DISPPARAMS\`.
3. Investigar a interface interna/dinâmica do objeto \`frmProgramacao\`, pois nenhum dos 275 offsets TypeLib decodificados corresponde a \`0x38C\`.
4. Determinar a limpeza de pilha do slot \`+0x38C\` por evidência estática.
5. Reconciliar os saldos de ESP da AUD-828 e da AUD-829 somente após estabelecer os contratos dos destinos indiretos.

## Integridade

Os binários originais permaneceram somente leitura. Os hashes do manifesto são usados como baseline de comparação na CI. Nenhum merge foi realizado.
