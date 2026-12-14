# Consolidação Abre_rsGrid, ADO e DSX
Base 1d15e4ebf7bc12009a4223c2953a730a0a1191ba.

## Projeção sintética de 0049BB10
basProgramacaoEstadoRecuperado.bas agora inclui ProjetarAbreRsGrid e AcaoGuardRsGrid. O modelo usa datas fornecidas pelo teste, RecordCount explícito e BOF/EOF, sem instanciar ADO, sem SQL ou controles. Registra a sequência de abertura, esquema, cópia, Flag, Update, DoEvents, MoveNext, finalização e atribuição DataSource. O modelo não materializa campos nem prova identidade/ownership; o trace é uma projeção, não um log do PE. Preserva DateDiff assinado (419/420, negativo, virada de dia), Str$ com espaço, zero vazio, RecordCount I2 e overflow 6. A seleção VBGuard 3/4/5 é textual e não executa Resume/SEH. Os detalhes de inicialização, schema, linhas e cleanup permanecem nos três relatórios anteriores e em REVISAO_ABRE_RSGRID_FINAL.md. Nenhuma promoção de status.

## ADO
A nova matriz ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv cruza 113 sites já ancorados (26 Open, 40 Execute, 47 CreateParameter) com registros de parâmetros e defaults da TypeLib original, incluindo saídas e opcionais sem default explícito. Não converte default de TypeLib em argumento físico comprovado. Recordset15.Open DISPID 03FE não prova qryNRodadaAtual do designer: IID/receptor é necessário. Command15.Execute +44 não equivale a Connection15.Execute +40. CreateParameter +48 tem cinco parâmetros de entrada e um retval; este não é argumento de usuário. A matriz não reclassifica sites.

## DSX
DSX_PENDENTES_PRIORIDADE_V2.csv reúne os 23 IDs já pendentes, 11 com descritor/ControlInfo/offset e 12 sem recordset declarado. Bindings independentes e referências por nome são mantidos em colunas separadas. Priorizar descritores, depois binders independentes, depois nomes/eventos. Não promover nenhum sem evidência de receptor do designer, identificador e chamada. 11/34 comandos com site corroborado, 32 sites, 23 pendentes.

## Bancada
Baseline: 61 BAS, 8 classes, 30 suites, 1391 sites, 1445 avaliações; somas e wrappers conferidos. Nova suíte de 25 asserts explícitos, 62 BAS, 31 suites, 1416 sites, 1470 avaliações previstas. O runner e VBP foram ajustados. Validação estática de joins e contagens: 15/15. Zero execução VB6; compilação e equivalência diferencial pendentes. Não interpretar a nova suíte como teste de ownership COM.
