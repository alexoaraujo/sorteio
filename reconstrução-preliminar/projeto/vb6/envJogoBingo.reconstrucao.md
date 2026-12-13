# Reconstrução documental — envJogoBingo

**Estado:** designer, inicialização da conexão e inventário de comandos recuperados estaticamente.  
**Natureza:** documentação reconstruída a partir de .dsr, recurso binário .dsx, Project.vbp e TypeLibs. Não é o arquivo original do designer nem prova de execução de cada comando.

## Proveniência e contrato COM

- Designer declarado em Project.vbp: Designer=envJogoBingo.dsr.
- Referência do projeto: MSDERUN.DLL, LIBID {3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}, versão 1.0.
- TypeLib: DERuntimeObjects; DataEnvironment CLSID {3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}; interface _HDataEnvironment IID {C0E45033-5775-11D0-B388-00A0C9055D8E}.
- Cabeçalho do designer DSR: interface {C0E45035-5775-11D0-B388-00A0C9055D8E}.
- envJogoBingo.dsr: 864 linhas, duas rotinas nativas identificadas.
- envJogoBingo.dsx: recurso binário de 15.356 bytes; strings UTF-16LE recuperam nomes, comandos SQL e parâmetros.

## Inicialização da conexão — VA 0x0047ACD0

O procedimento Proc_1_0_47ACD0 contém a rotina de inicialização do DataEnvironment. O nome DataEnvironment_Initialize aparece explicitamente no caminho de tratamento de erro.

Pseudocódigo sustentado pelo fluxo COM:

~~~vb
' Pseudocódigo documental; valores de conexão omitidos.
Set cn = DataEnvironment.Connections(0)

cn.Properties("Data Source").Value = gDataSource
cn.Properties("Initial Catalog").Value = gInitialCatalog
cn.Properties("User ID").Value = gUserId
cn.Properties("Password").Value = gPassword

cn.Open
~~~

Evidências:
- O acesso à coleção usa o DISPID 0x3E9 e índice zero.
- Os quatro nomes de propriedades aparecem no assembly.
- Os valores são lidos de referências globais em 0x004DC0B0, 0x004DC0B4, 0x004DC0B8 e 0x004DC0BC.
- Após a configuração das quatro propriedades, ocorre chamada COM em vtable offset +0x50, compatível com abertura da conexão.
- As chamadas COM têm verificação de HRESULT; falhas passam pelo caminho modVBGuard.Proc_16_0_4D89D0 com contexto envJogoBingo / DataEnvironment_Initialize.

Os valores dos quatro globais não são reproduzidos nesta documentação. Não se infere servidor, catálogo, usuário ou senha a partir de offsets.

## Segunda rotina — VA 0x0047B890

Proc_1_1_47B890:
- aloca um SAFEARRAY de Variant;
- grava o valor Empty;
- materializa/zera o array por rotinas do runtime VB6;
- move o Variant resultante para o global 0x004DC038.

O export não contém nome de origem para essa rotina. A semântica funcional do global e de seu consumidor não foi estabelecida; não rotular como Terminate, Close ou coleção de comandos sem xref adicional.

## Comandos recuperados do DSX

Foram extraídas 34 definições nomeadas. A divisão por forma do comando é:
- 8 comandos com chamada de stored procedure.
- 26 consultas/comandos SQL textuais.

O arquivo irmão envJogoBingo.comandos.csv preserva os nomes e textos recuperados. A tabela abaixo resume os contratos de maior interesse:

| Comando | Tipo | Texto/objeto de banco recuperado |
|---|---|---|
| sp_NovaRodada | Stored procedure | dbo.sp_NovaRodada(?, ?) com retorno. |
| sp_BolaSorteada | Stored procedure | dbo.sp_BolaSorteada(?, ?, ?) com retorno. |
| sp_IniciarVenda | Stored procedure | dbo.sp_IniciaVenda. |
| sp_ProvaveisCartelas_OLD | Stored procedure | dbo.sp_Provaveis(?, ?) com retorno. |
| sp_VenderCartelasPreVenda | Stored procedure | dbo.sp_CompraCartelas(?, ?) com retorno. |
| sp_Chat | Stored procedure | dbo.sp_Chat(?) com retorno. |
| sp_AtuInfoRodada_Config | Stored procedure | dbo.sp_AtuInfoRodada_Config(?) com retorno. |
| sp_AtuConfigRodadaEmVenda | Stored procedure | dbo.sp_AtuConfigRodadaEmVenda. |
| qryNRodadaAtual | SELECT | Rodada mais recente em Rodadas. |
| qryVerBolaSorteada | SELECT | BolasRodada, filtrando Fl_Cancelada = 0. |
| qryCartelasRodada | SELECT agregado | Faixas de cartelas e contagem de jogadores. |
| qryJogadoresBaterLinha | SELECT agregado | Contagem distinta por linhas com quatro bolas. |
| qryJogadoresBaterBingo | SELECT agregado | Contagem distinta com soma de linhas igual a 14. |
| qryBuscaConfigRodada | SELECT | Configuração de Rodadas por ID_Rodada. |
| qryAtuStatusRodada | UPDATE | Atualiza StatusRodada e Fl_Interrompida. |
| qryVerStatusRodada | SELECT | Lê StatusRodada. |
| qryBuscaJogoRodada | SELECT/JOIN | Rodada_Jogadas com CadJogada, ordenado por Ordem. |
| qryInserirGanhadorRodada | INSERT | Insere em GanhadoresRodada. |
| qryAtuJogoRodadaAtual | UPDATE | Define Fl_Jogou = -1. |
| qryAchaVlArrecRodada | SELECT | Calcula Qt_Cartelas * Vl_Cartela. |
| qryBuscaValoresRodada | SELECT | Lê bola máxima e valores da rodada. |
| qryAtuConfigRodada | UPDATE | Atualiza configuração e Dt_IniSorteio. |

Os outros comandos estão enumerados integralmente no CSV. O nome bruto qryAtuConfigRodadRES foi mantido como extraído; a fronteira do identificador no stream binário é incomum e requer validação pelo designer original.

## Parâmetros identificados

Strings de parâmetros recuperadas do DSX incluem:
- RETURN_VALUE
- Dt_IniRodada, Dt_IniSorteio
- Id_Rodada, ID_Rodada, pID_Rodada
- @BolaSorteada, Cancelar
- StatusRodada, Fl_Interrompida
- Param1 até Param10
- pCd_Jogada, Cd_Jogador, Cd_Sala
- campos de configuração: Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, Fl_ValorPremioFixo, TipoRodada.

Os nomes são evidência de parâmetros no recurso; tipos ADO, direções, tamanhos e ordem devem ser tratados como pendentes quando não houver registro explícito no stream ou binder x86 correspondente.

## Correlação com o executável

- A existência de sp_BolaSorteada no DSX confirma uma definição no DataEnvironment, não seu uso no fluxo de sorteio.
- A auditoria do executável identifica o binder Proc_11_0_49EF10 configurando CommandText = sp_SORTEIO. Não substituir esse nome pelo comando sp_BolaSorteada.
- A presença de BolasRodada em qryVerBolaSorteada é uma consulta de leitura. Não demonstra o writer da tabela.
- O formulário frmProgramacao.frx também contém envTesteBingo; não atribuir automaticamente os bindings desse formulário ao envJogoBingo.

## Interfaces e limites

A TypeLib DERuntimeObjects recupera classes/interfaces públicas do runtime do DataEnvironment. O DSR e o DSX permitem recuperar a configuração e os comandos serializados. Nenhum dos dois revela a implementação interna do provider nem prova sucesso de execução das queries.

Pendências:
1. Decodificar integralmente os registros do DSX para tipos/direções/tamanhos de todos os parâmetros.
2. Mapear os sete TypeInfos da TypeLib DERuntimeObjects para as interfaces concretas usadas por Connections, Connection, Commands e Command.
3. Resolver o consumidor de 0x004DC038.
4. Correlacionar cada comando do DSX com os call sites do executável.
5. Validar abertura e comandos em VM Windows isolada, com banco sintético e credenciais de teste.

**Preservação:** .dsr, .dsx, .frx, TypeLibs e binários não foram modificados. Esta documentação não contém credenciais.

## Revisão de correlação com binders nativos

| Designer DSX | Binder nativo | Distinção |
|---|---|---|
| sp_NovaRodada | 004A11E0 | Cd_Rodada (3,1,0), Dt_IniSorteio (135,1,0); DSX menciona Dt_IniRodada. |
| sp_AtuInfoRodada_Config | 004A4860 | Data (7,3,0), Id_Programacao (3,3,4), Cd_Rodada (3,3,4); copybacks 004A5772/004A58FC/004A5A88. DSX mostra chamada com um placeholder de entrada. |
| sp_VenderCartelasPreVenda | 004A5D70 | Nome SQL nativo sp_EfetivaCompraCartelas, quatro inputs; não igual a sp_CompraCartelas do DSX. |
| qryVerStatusRodada | 004A7BA0 | Consulta nativa também retorna getDate() como Dt. |
| qryAtuStatusRodada | 004A9530 | Texto UPDATE equivalente; parâmetros nativos (16,1,0), (3,1,0), (3,1,4). |

Tuplas = tipo ADO, direção, Size observado no binder. Referência: ../15_SORTEIO_EXE/02_CODIGO/ADO/basQryBingoContratos.bas. São correlações de contrato, não prova de chamada ao designer. Não copiar esses tipos para registros DSX sem decodificação. Os 34 comandos continuam inventariados; o consumidor de 004DC038 permanece sem resolução. frmProgramacao.frx e frmConfigGeralRodada.frx contêm envTesteBingo e qryCadConfigGeralRodada, sem equivalência comprovada com envJogoBingo.


## Correlação adicional do recurso e PE

[DSX_COMANDOS_XREF_CANDIDATOS.csv](../15_SORTEIO_EXE/03_CONTRATOS/DSX_COMANDOS_XREF_CANDIDATOS.csv) localiza os 34 nomes no DSX e no PE, 25 textos SQL exatos e candidatos a referências absolutas para dois nomes. Essas ocorrências não demonstram chamada ao designer; metadados de parâmetros DSX permanecem incompletos. Correção da segunda rotina: o valor em 0047B890 é a string BSTR "Empty" dentro do array, não VT_EMPTY.


## Registros de parâmetros recuperados

[DSX_PARAMETROS_REGISTROS.csv](../15_SORTEIO_EXE/03_CONTRATOS/DSX_PARAMETROS_REGISTROS.csv): 79 registros com nome UTF-16LE, campos candidatos direção/tamanho/tipo e offsets; [validação](../15_SORTEIO_EXE/05_TESTES/VALIDACAO_DSX_PARAMETROS.json) relê todos os 79 sem divergência. O texto DSX de sp_AtuConfigRodadaEmVenda inclui retorno (offset 15202), corrigido no catálogo comandos.csv; agora 79 placeholders. O DSX de sp_AtuInfoRodada_Config tem RETURN_VALUE e Dt (135, direção 3), não os três InputOutput do binder nativo. A matriz XREF anterior é histórica. Falta provar a semântica dos campos serializados via designer/provider e associar chamadas nativas específicas.
