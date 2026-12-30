# Continuidade técnica — módulos-base (2026-12-24)

## basCONST / VA 004A11E0
- O export decompilado `vb decompiler\basCONST.bas` contém `Proc_12_0_4A11E0`; o mesmo VA aparece em `qryBINGO.bas` e no índice `MAPA_VB_DECOMPILER_142.csv`. A atribuição de módulo original é ambígua no material decompilado e não prova a organização da fonte VB6.
- O índice relaciona VA 004A11E0 ao binder `sp_NovaRodada`, classificado como adaptador de caminho normal.
- Contrato recuperado: CommandType=4, CommandText=`sp_NovaRodada`; cache no bloco global 004DC138+08; parâmetros Input `Cd_Rodada` (ADO type 3, Integer ByRef) e `Dt_IniSorteio` (ADO type 135, Date ByRef); Execute em 004A1AE8; criação e reuso convergem em 004A1739.
- Adaptador mock-only em `15_SORTEIO_EXE\02_CODIGO\ADO\basBindersComandoRecuperados.bas`. Não usa conexão real e não reproduz o handler original.
- Não copiar para o módulo de produção sem resolver atribuição de módulo, assinatura pública, inicialização do cache e integração com o chamador 004BABF2.

## basSORTEIO / VA 004A1DE0
- O export `vb decompiler\basSORTEIO.bas` contém `Proc_13_0_4A1DE0`.
- SQL literal confirmado: `Select getDate() as Dt_Atual`.
- Cache Recordset em 004DC138+24; consulta sem parâmetros; leitura do campo `Dt_Atual`, conversão Date; criação/Open na primeira chamada e Requery no reuso.
- Adaptador mock-only `DtServidorCacheRecuperado` em `15_SORTEIO_EXE\02_CODIGO\ADO\basBindersConsultaRecuperados.bas`.
- Evidência indica consulta da data do servidor; não demonstra que este módulo contenha o ciclo principal de sorteio. Não preencher o módulo vazio com pseudocódigo do binder.

## Rotinas
- `Rotinas.bas` do snapshot continua vazio; `Rotinas.export-vb8.txt` é um export de baixo nível com 18 procedimentos.
- O índice relaciona 14 procedimentos com adaptadores de caminho normal e quatro como parciais.
- Adaptadores não implementam handlers integrais, transações ou corpos T-SQL do servidor.
- `sp_CompraCartelas` mantém retorno Variant sem contrato totalmente demonstrado; `Main` permanece parcial; `CRIPTO` não deve ser usada para autenticação/credenciais.
- Manter adaptadores separados e limitados a mocks até comprovar callers, assinatura, cache, estado global, tratamento de erro e efeitos laterais.

## Próximos gates
1. Aguardar resultado do registro COM preparado; se falhar, ler mensagem do regsvr32 e não tentar outras DLLs às cegas.
2. Confirmar CLSID, ProgID, InprocServer32 e TypeLib após a operação.
3. Recompilar somente o projeto de staging; coletar novo `vb6-build.log` e `envJogoBingo.log`.
4. Se o designer carregar, resolver erros subsequentes de OCX/referências um por vez por proveniência comprovada.
5. Aprofundar mapeamento de `basCONST`, `basSORTEIO` e `Rotinas` sem preencher módulos com pseudocódigo nem integrar adaptadores mock-only em produção.
6. Manter SQL isolado; não conectar ao banco original.

## Estado
- Evidência PE/COM: ampliada.
- Registro do designer: pendente de execução/resultado no painel.
- Build VB6: BLOQUEADO.
- Integração dos módulos: NÃO APROVADA.
- Executável original e banco original: preservados.
