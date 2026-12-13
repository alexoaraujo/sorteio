# Revisão prioritária e sincronização — 2026-12-13

Base reconstruir: bff4054acf8a74c280b3d033b56fdc440ece2776
Fonte decompiler: 577dcd454b340c5be9d7009c14fe058e35bb296e
Árvore de laboratório: 768ffbeba0f69754bc7f251a4a0fed190c51871a

## Verificações efetuadas nesta revisão
- Árvore base: 893 entradas, não truncada.
- Cópias anteriores: 61 VB6 e 301 laboratório, 362/362 blobs iguais às respectivas árvores de origem da base, zero ausentes/divergentes.
- Novo laboratório: 474 blobs; 287 iguais, 14 alterados, 173 novos, zero removidos frente à cópia anterior. Nenhum arquivo DLL/EXE/OCX/CAB/ZIP/TLB/MDF/LDF/BAK na árvore selecionada.
- Novo snapshot em projeto/laboratorio-sincronizado, por referência à árvore Git original; preservar projeto/laboratorio e manifestos da primeira materialização. Não integrar branches, não importar workflow ou pacotes MDAC extraídos.
- Sorteio/decompile/Sorteio.bas, blob 633dd994a7db6d281533b3d517be53262a5ba8e3, 976972 caracteres retornados, 24574 linhas: Proc_11_0_49EF10 linha 9078, literal sp_SORTEIO linha 9560, literal SortearTodasBolas linha 17608; nenhum literal BolasRodada, BolaNum ou Fl_Cancelada encontrado nessa listagem. Nenhuma declaração textual Sub Main encontrada. Não implica ausência do entrypoint nativo.
- Project.vbp declara Startup="Sub Main"; basSORTEIO.bas é placeholder documental, não fonte compilável recuperada. Rotinas.bas e basCONST.bas têm zero bytes. Não promover candidato a build certificado.
- A árvore decompiler mais recente não contém backup ou MDF/LDF nem SQL de negócio; contém o inspetor read-only e INSTCAT.SQL do MDAC. Busca restrita às árvores consultadas, não a todos os objetos históricos inalcançáveis.

## Reconciliação dos contratos SQL
Fontes: decompiler/11_SQL/ADO_AUXILIARES_PARAMETROS.csv, decompiler/09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv, decompiler/15_SORTEIO_EXE/03_CONTRATOS/ADO_BYREF_COPYBACK.csv e basSORTEIO.bas. Prevalecem os contratos detalhados sobre a tabela anterior conflitante de BOLASRODADA_E_PROCEDURES.md:
- 004A9530: adCmdText (1), UPDATE Rodadas, não chamada sp_AtuStatusRodada. Tipos ADO 16,3,3.
- 004A3230: adCmdText (1), UPDATE Programacao, parâmetros Situacao e Data (16,7).
- 004A5D70: adCmdStoredProc (4), sp_EfetivaCompraCartelas, quatro Inputs; não sp_CompraCartelas.
- 004A11E0: sp_NovaRodada, tipos ADO 3,135 (não adSmallInt/adDate).
- 004A4860: sp_AtuInfoRodada_Config, três InputOutput, ADO 7,3,3; copyback Date/Long/Integer.
- sp_SORTEIO: 3 Inputs/4 Outputs; nenhuma prova de DML em BolasRodada, geração de Chave/BolaNum, transação ou idempotência. sp_BolaSorteada segue referência binária, sem caller comprovado. Nenhum corpo SQL inventado.

## Gates
- Integridade Git da materialização anterior: PASS.
- Sincronização estática do laboratório: árvore de origem fixada por SHA; conferir readback do commit publicado.
- Checkpoint da fonte: 142 VAs, zero certificados; marcador mais recente declara 1470 avaliações previstas e zero executadas. O sumário inicial do mesmo marcador ainda declara 1445; usar último bloco cronológico, reconciliar contador com manifesto/executor antes de homologar.
- DSX: 23 pendentes (11 receptores de recordset, 12 comandos sem recordset); +6F8/+6FC candidatos. Próximo gate: thunk PE/IAT de ThunRTMain, gates de inicialização, 6606DF64, campos +40/+4Ch, owner+1Ch, QI delegado, vtable pública. Preservar distinção entre assinatura estática e execução.
- VB6/COM/SQL e equivalência: NOT_RUN/HOLD. Exigir ambiente Windows x86 isolado, dependências licenciadas e SQL original autorizado; nunca usar produção.
- Nenhum binário ou comando SQL executado nesta revisão. Nenhuma mudança na main, decompiler ou auditoria read-only.
