# AUD-700 — Reconciliação de artefatos em outras branches

Data: 2026-12-30  
Branch de registro: `docs/aud-242-form-descriptor-20261228`  
Branch-fonte examinada: `audit/dbbingo-origem-2004-20261215`  
Commit-fonte: `676640f6769edf5c572ab3751fb934d3bc69eaf7`

## Correção de escopo

A conclusão de AUD-698 estava limitada à árvore da branch autorizada. Ela não pode ser generalizada para todas as branches do repositório. A busca nesta branch-fonte encontrou artefatos relevantes. Abaixo, cada item é classificado pela proveniência real: fonte original, extração/decompilação, assinatura reconstruída ou export de catálogo.

## 1. Projeto VB6 e formulários

Encontrados em `decompiler/02_CODIGO_RECUPERADO/`:

- `Project.vbp`, blob `5f34802f65a5151aefb7590bd5e0eb95fcc8f1c0`.
- `frmSorteioRandomico.frm`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`, 1.440.238 bytes.
- `frmSorteioRandomico.frx`, blob `31131ad6ae2b9c251ee160c739b4c26f6fc93779`, 14.949 bytes.
- Também existem FRM/FRX para frmConfigGeralRodada, frmDtIniSorteio, frmFundo, frmImgBola, frmProgramacao, frmSelecConfig, frmSenhaMes e frmVBGuard.
- A branch contém `decompiler/sorteio_original/Sorteio.exe` e binários originais de distribuição/dependências.

**Classificação:** projeto e formulários recuperados/decompilados, não o projeto-fonte VB6 original comprovado byte a byte. O VBP inclui seção `[VB Decompiler]` com build/data. A cópia histórica `decompiler/vb decompiler/HISTORICO/2026-12-14_BASE/Project.vbp` também registra metadados do VB Decompiler. Esses arquivos são evidência de reconstrução a partir do executável; não devem ser tratados como prova de que o VBP/FRM/FRX são os arquivos-fonte autorais originais.

## 2. Classes e controles

Encontrados:
- `ctrlCartela15.assinaturas.cls` e `ctrlPainel.assinaturas.cls`;
- `ctrlCartela15.ctx` e `ctrlPainel.ctx`;
- `ctrlCartela15.reconstruido.ctl` e `ctrlPainel.reconstruido.ctl`.

A própria nomenclatura distingue assinaturas e controles reconstruídos. Os binários OCX originais/distribuídos também estão em `decompiler/sorteio_original/`, incluindo `ctrlCartela15.ocx`, `ctrlPainel.ocx`, `todg6.ocx`, `ssdw3bo.ocx`, `ssa3d30.ocx` e controles TDB.

**Classificação:** há binários OCX e evidências extraídas de interfaces; os arquivos CLS/CTL disponíveis não são fontes originais completas das implementações dos controles.

## 3. Typelibs verificáveis

Evidências encontradas:

- `decompiler/02_CODIGO_RECUPERADO/COM/TYPELIBS.md`, blob `54ded4d05dae65dcf52ee98a04408dc66ca02427`, documenta LIBIDs, versões, TypeInfos, CLSIDs/IIDs e membros extraídos de recursos MSFT embutidos em PE/OCX ou de TLB standalone.
- `decompiler/15_SORTEIO_EXE/04_TYPELIBS/MSDERUN_TYPELIB_1_1033.tlb`, blob `ea3a650f3a6a9c704f2cbe5da4e64f99b033053b`.
- `decompiler/MDAC_TYP_extraido/typelib/MSADO15_2_5.tlb`, blob `04a6ac10c34a5ca76980429617d1346fbb643c7b`.
- `decompiler/MDAC_TYP_extraido/typelib/VALIDACAO.md`, blob `525fc7b10ee5f4bba569f17c0bcb45efe61381ea`, registra origem, offsets, tamanhos e SHA-256 recalculados da extração estática ADO 2.5.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/MSDERUN_TYPELIB_ORIGINAL.json` e `ADO_25_ORIGINAL.json` contêm metadados estruturados extraídos.

**Classificação:** existem artefatos binários TLB e evidência de validação estática de hashes/estruturas. Isso permite verificar bibliotecas específicas (MSDERUN e ADO 2.5) e metadados de diversas bibliotecas de controles. Não significa que todas as typelibs dos OCXs estejam presentes como TLB standalone nem que os slots COM desconhecidos do aplicativo estejam automaticamente resolvidos.

## 4. Export SQL e catálogo de origem

A branch contém uma trilha de catálogo para a identidade `dbBingo_Origem_2004` (SQL Server 2008 R2 SP3, servidor `DESKTOP-C84FVAL`, DBID 8), em `decompiler/11_SQL/`.

O relatório `DBBINGO_ORIGEM_2004_CATALOGO_AUDIT_20261215.md` registra:
- 229 objetos: 142 DEFAULT constraints, 41 stored procedures, 31 triggers, 8 views, 3 funções escalares, 2 funções inline table-valued e 2 RULEs;
- 126 parâmetros e 199 dependências;
- PAYLOAD com 253 chunks para 229 objetos;
- 146 chunks com SHA-1 válido e 107 truncados/não verificáveis;
- somente 143 definições completas (142 defaults + 1 rule);
- **zero dos 85 corpos de módulos SQL integralmente reconstruídos** (41 procedures, 31 triggers, 8 views e 5 funções).

O CSV `DBBINGO_ORIGEM_2004_MODULOS_REEXPORT_PENDENTES_20261215.csv` lista os módulos que precisam de reexportação. O script `EXPORTAR_MODULOS_DBBINGO_ORIGEM_2004_SQLSERVER2008R2.sql` é um **script para extrair** corpos via `sys.sql_modules`; não é o export dos corpos. O documento `BOLASRODADA_E_PROCEDURES.md` também registra que os corpos das procedures não estavam presentes nos DDLs examinados.

A árvore desta branch contém scripts de inspeção/exportação e CSVs de catálogo/parâmetros/dependências; não contém um dump SQL completo com os corpos originais das procedures, triggers, views e funções.

### Fontes dbBingo distintas — não confundir

1. `dbBingo_Origem_2004`: catálogo online/exportado com 229 objetos, mas PAYLOAD de módulos truncado conforme acima.
2. `dbBingo_AUDIT`: snapshot MDF/LDF documentado em `EVIDENCIA_MDF_LDF_DBBINGO_PAR_20261215.md`; o documento registra hashes de arquivos recebidos, mas esses binários não aparecem na árvore Git. A auditoria desse MDF reporta 177 tabelas/1.279 colunas e zero módulos no catálogo. Não é o mesmo banco nem o mesmo conjunto de evidências de `dbBingo_Origem_2004`.

## 5. Resultado corrigido por artefato

| Artefato solicitado | Encontrado em outras branches? | Estado probatório |
|---|---|---|
| Projeto VB6 original | Parcial | VBP recuperado/decompilado; fonte autoral original não comprovada |
| FRM/FRX | Sim | Formulários recuperados/decompilados e recursos FRX presentes |
| Classes/controles originais | Parcial | OCXs binários presentes; CLS/CTL são assinaturas/reconstruções, não fontes completas |
| Typelibs verificáveis | Sim, parcialmente | TLBs ADO/MSDERUN e metadados extraídos de OCX/PE com hashes |
| Export SQL original completo | Não, ainda | Catálogo/manifesto/parâmetros e payload parcial; corpos dos 85 módulos truncados; script de reexport presente |

## 6. Próxima ação segura

Usar os arquivos recuperados/decompilados e os TLBs verificados como evidência primária de análise estática, mantendo sua classificação de proveniência. Solicitar/obter o VBP/FRM/FRX autoral original se existir fora do repositório. Para SQL, a única via de fechamento documental é obter um export sem truncamento dos 85 corpos de módulos da identidade correta `dbBingo_Origem_2004`, com manifesto, hashes e confirmação de versão. Não misturar com o snapshot `dbBingo_AUDIT`.

Nenhum binário, OCX, TLB ou SQL foi executado nesta análise. Nenhum banco foi acessado. Nenhuma implementação funcional foi alterada.
