# Código recuperado — notas de reconstrução

## Natureza dos artefatos

Esta pasta mistura exports do VB Decompiler, listagens x86, stubs documentais,
assinaturas COM e arquivos de designer. Nem todo arquivo com extensão .bas/.frm
é fonte VB6 original ou compilável.

## Atualizações desta revisão

- `basSORTEIO.reconstrucao.bas`: helper VB6 funcional de referência para a
  permutação 1..90, com Fisher–Yates descendente. É uma reconstrução própria,
  não o corpo original, e não foi adicionado ao `Project.vbp`.
- `basSORTEIO.stubs.bas`: atualizado com a evidência de `Proc_15_20_4BC830`
  e `Proc_15_38_4D0750`; remove a instrução antiga de não inferir o algoritmo,
  pois o Fisher–Yates já foi demonstrado em x86.
- `basSORTEIO.bas`: continua placeholder; comentários documentam a ausência
  do módulo original e apontam para o helper separado.
- `qryBINGO.bas`: cabeçalho de auditoria registra a fronteira ADO e o
  copyback estático dos quatro parâmetros Output.
- `frmSorteioRandomico.frm`: listagem/export descompilado com bytes legados;
  a revisao adiciona apenas comentarios ASCII ao fim, preservando os bytes
  originais. Trechos relevantes: linhas 16.884–17.053 (gerador),
  34.829–35.655 (consumidor/call site) e 41.858–41.915 (mapa de estado).

## Reconstrução do fluxo

```text
Proc_15_20_4BC830 (VA 0x004BC830)
    inicializa BSTR[1..90]
    Randomize() sem argumento
    Fisher-Yates: i=90..1; j=Fix(i*Rnd())+1
                 |
                 v
matBolasSorteadas (Me+0x90)
                 |
                 v
Proc_15_38_4D0750 (contexto SortearBola)
    QtBolaSorteada++ (Me+0x9C)
    NBolaAtual = A[QtBolaSorteada] (Me+0xA0)
    converte a bola para UI1
                 |
                 v
call 0x004D13CF -> Proc_11_0_49EF10
    CommandText = sp_SORTEIO
    CommandType = adCmdStoredProc (4)
    3 Input + 4 Output
    Execute: 0x0049FC95 / 0x004A08EB
    copyback Output: 0x004A0ABD / 0x004A0C39 /
                     0x004A0DB9 / 0x004A0F3A
```

A relação entre o gerador e o consumidor é por estado compartilhado, não por
uma chamada direta observada de `Proc_15_20` para `Proc_15_38`.

## Correção de evidência: copyback

A auditoria READ-ONLY em `audit/sorteio-readonly-20261212` ainda classificava
o copyback final como pendente. A revisão direta da listagem `qryBINGO.bas`
na branch `decompiler` permitiu fechar essa lacuna estática:

| Output | Leitura ADO | Conversão/cópia para o argumento ByRef |
|---|---|---|
| `Cd_Jogada` | `Parameters.Item` / `get_Value` | `__vbaI2Var` @`0x004A0AB4`; WORD em `*arg_14` @`0x004A0ABD` |
| `Qt_JogadoresParaBater` | `Parameters.Item` / `get_Value` | `__vbaI2Var` @`0x004A0C30`; WORD em `*arg_18` @`0x004A0C39` |
| `Cartela` | `Parameters.Item` / `get_Value` | `__vbaStrVarMove` @`0x004A0DAE`; `__vbaStrMove` grava BSTR em `*arg_1C` @`0x004A0DB9` |
| `FimRodada` | `Parameters.Item` / `get_Value` | `__vbaBoolVar` @`0x004A0F31`; WORD em `*arg_20` @`0x004A0F3A` |

Os argumentos são confirmados pela ordem de pushes no call site
`0x004D13CF`. Os ramos de inicialização e reutilização do Command convergem
para o bloco de readback iniciado em `0x004A095E`.

**Limite:** isso comprova a conversão/cópia estática do cliente para as
referências ByRef; não prova execução bem-sucedida do provider nem o conteúdo
ou os efeitos da procedure no SQL Server.

## Próxima etapa

O próximo bloqueio técnico de maior valor é recuperar o corpo real de
`sp_SORTEIO` a partir de backup histórico `.BAK`, script de implantação ou
fonte SQL compatível com a versão. Depois, demonstrar DML em `BolasRodada`,
geração de `Chave`, derivação de `BolaNum`, conversão
`Fl_Cancelar`/`Fl_Cancelada` e transação. Não substituir isso por hipótese
nem tratar `sp_BolaSorteada` como writer sem call site.

A seguir vêm os gates P0.3 (cálculos financeiros), P0.4 (crédito/saque) e
P0.5 (inventário integral de SQL). Equivalência funcional continua HOLD até
testes reproduzíveis em ambiente isolado.



## Finalização da rodada — revisão 2026-12-13

O fluxo de finalização foi detalhado após reexaminar o consumidor e o binder:

1. Em Proc_15_38_4D0750, o sétimo argumento ByRef enviado em 0x004D13CF é var_2C, correspondente a FimRodada.
2. O consumidor testa var_2C em 0x004D1745–0x004D1749; JNE em 0x004D174B leva ao ramo não zero e o dispatch indireto ocorre em 0x004D17E5 (slot vtable + 0x7B0). O thunk 0x00417CA5 salta para Proc_15_40_4D1D50 em 0x004D1D50; não há near-call direto no consumidor.
3. Proc_15_40 chama 0x004A3EE0 em 0x004D1F3F, passando Me+0x70 (ID_Rodada).
4. A rotina em 0x004A3EE0 configura CommandText="sp_FinalizaRodada", CommandType=4 (adCmdStoredProc) e um parâmetro Input ID_Rodada (adInteger). Executa nos ramos 0x004A42EB e 0x004A4569.
5. Depois, o handler consulta GanhadoresRodada com LEFT JOIN em Jogador e CadFranquia, filtrando ID_Rodada. Para cada vencedor, formata Vl_Premio e concatena SQL dinâmico não parametrizado: UPDATE Jogador SET Premios = Premios + <Vl_Premio> WHERE Cd_Jogador = <Cd_Jogador>.

Limites: o corpo de sp_FinalizaRodada não está recuperado; a consulta de vencedores não contém filtro explícito Fl_Cancelada; o cliente atualiza Premios, não PremioLiquido, nesse bloco. Não há transação explícita identificada no cliente; a atomicidade da procedure permanece desconhecida.

O export qryBINGO.bas rotula o VA 0x004A3EE0 como Proc_11_5, enquanto a matriz/inventário da auditoria o chama Proc_14_2. Usar VA e comportamento como identidade; o prefixo de objeto do export é inconsistente.

## Proveniência dos exports

qryBINGO.bas contém 21 procedimentos com endereços que abrangem mais de um objeto/módulo do projeto. O prefixo sintético Proc_11_* do arquivo não coincide sempre com a matriz de objetos (por exemplo, VA 0x004A3EE0 aparece como Proc_11_5 no arquivo e Proc_14_2 no inventário). Para correlação, usar VA, corpo x86 e call sites; não inferir o módulo original apenas pelo nome do arquivo/prefixo.


## Atualização dos fontes correlatos — 2026-12-13

Os comentários de auditoria foram propagados para os seguintes fontes textuais, sem alterar instruções x86 recuperadas:

- `basSORTEIO.bas`: placeholder agora registra a sequência gerador → consumidor → binder, os parâmetros de `sp_SORTEIO` e a fronteira de finalização; continua explicitamente sem corpo original.
- `basSORTEIO.reconstrucao.bas`: esclarece que o helper reproduz apenas a permutação em memória e não implementa persistência ou equivalência end-to-end.
- `basSORTEIO.stubs.bas`: documenta o consumo por índice crescente, os tipos/direções ADO, copyback ByRef e o caminho `FimRodada` → `sp_FinalizaRodada` → ganhadores/`Jogador.Premios`.
- `qryBINGO.bas`: registra a matriz corrigida de parâmetros, endereços de Execute/copyback e a rotina de finalização identificada pelo VA 0x004A3EE0.

O export `frmSorteioRandomico.frm` recebeu somente um bloco de comentário ASCII no final por atualização de blob binário; os bytes originais foram preservados sem reserialização ou normalização de codificação. Os demais arquivos de designer/binários permaneceram byte a byte inalterados. O corpo T-SQL de `sp_SORTEIO`, `sp_FinalizaRodada` e o writer efetivo de `BolasRodada` permanecem não recuperados; geração de `Chave`/`BolaNum`, cancelamento, transação e idempotência continuam HOLD.


## Revisao de persistencia — snapshot DBBINGO 2026-12-13

Fonte: `docs/audit/DBBINGO-SNAPSHOT-20261213.md` na branch `audit/sorteio-readonly-20261212`, correlacionada com `SQL-OBJECTS.csv`, `SQL-STATEMENTS.csv`, `SQL-SCHEMAS.md`, `P0-DATAENVIRONMENT.md` e os relatórios das etapas 5–7 em `decompiler/11_SQL`.

### Evidência de schema

O relatório metadata-only identifica o banco lógico `dbBingo` (compatibility level 80, recovery SIMPLE, ONLINE, MULTI_USER; `is_read_only=0`) e lista 177 objetos/1.279 colunas de negócio. Não contém linhas de negócio. A associação do arquivo físico `vbBingo.mdf` ao banco lógico não foi confirmada pelo relatório, que não informa caminho de `sys.database_files`. Nenhum MDF/BAK foi recebido como parte dessa extração.

`BolasRodada` possui cinco campos NOT NULL: `Chave int`, `ID_Rodada int`, `BolaNum tinyint`, `BolaSorteada tinyint`, `Fl_Cancelada int`. O inventário não identifica IDENTITY, DEFAULT, PK, FK, índice, trigger ou dependência para a tabela. Isso é o resultado do snapshot/export disponível, não prova de inexistência em outra versão ou instalação.

### Leituras versus escrita

Consultas recuperadas do executável/relatórios:
- `SELECT TOP 1 * FROM BolasRodada WHERE ID_Rodada=? AND Fl_Cancelada=0 AND BolaNum>? ORDER BY BolaNum DESC`.
- `SELECT BolaSorteada FROM BolasRodada WHERE ID_Rodada=? AND BolaSorteada=? AND Fl_Cancelada=0`.
- Consulta de acompanhamento `SELECT * FROM BolasRodada WHERE ID_Rodada=<id> AND Fl_Cancelada=0 ORDER BY BolaNum`, também presente em dois pontos do Gerencial correlato.

As três são leituras. Nenhum INSERT/UPDATE/DELETE direto em `BolasRodada` foi localizado nos fontes cliente examinados. O caminho ADO por bola executa `sp_SORTEIO`, mas o binder não recebe `Chave` nem `BolaNum`; isso não revela como a procedure fornece esses valores ou se ela é o writer.

### Cancelamento e transação

`Fl_Cancelar` é Input ADO `adInteger` com valor inicial VARIANT Boolean false no fluxo normal. `BolasRodada.Fl_Cancelada` é `int NOT NULL`; não foi recuperada conversão, regra de atualização ou semântica para os dois campos. As consultas conhecidas filtram `Fl_Cancelada=0`, mas isso não prova o significado de todos os valores possíveis.

A busca nos dois BAS de cliente documentados não encontrou `BeginTrans`, `CommitTrans`, `RollbackTrans`, `BEGIN/COMMIT/ROLLBACK TRAN`, `XACT_ABORT`, `sp_getapplock`, `UPDLOCK`, `HOLDLOCK` ou `SERIALIZABLE`. Isso limita-se ao texto cliente examinado; transações internas em procedures/provider continuam desconhecidas.

### Reconciliação de proveniência do banco

Relatórios anteriores em `decompiler/11_SQL` mencionam um anexo `dbBingo.mdf` de 8 MiB e ausência do `.ldf` correspondente, sem attach/consulta. O snapshot atual `DBBINGO-SNAPSHOT-20261213.md` informa que o artefato efetivamente examinado foi `AUDITORIA_DATABASE_COMPLETA.txt.rpt`, metadata-only, e que nenhum MDF/BAK foi recebido nessa extração. Não tratar o MDF mencionado anteriormente como banco anexado ou catálogo consultado. O script `dbBingo.sql` descrito na auditoria cria `Projeto_Auditoria` e não contém procedures.

### Estado atualizado

| Questão | Resultado |
|---|---|
| Schema básico de `BolasRodada` | Confirmado pelo snapshot |
| Leituras de `BolasRodada` | Recuperadas |
| Writer / DML da tabela | Não localizado |
| Corpo T-SQL de `sp_SORTEIO` | Não recuperado |
| Geração de `Chave` | Desconhecida |
| Derivação de `BolaNum` | Desconhecida |
| Mapeamento `Fl_Cancelar` → `Fl_Cancelada` | Desconhecido |
| Transação / rollback / atomicidade | Não demonstrados |
| Concorrência / idempotência | Não demonstradas |
| Equivalência funcional em runtime | Não testada |

**Não foi fabricado SQL de implementação.** O código de referência permanece limitado ao shuffle em memória; stubs e binder documentam apenas o contrato e as fronteiras observadas.

### Arquivos-fonte correlacionados nesta revisão

- `basSORTEIO.bas`: adicionados os fatos de schema, leitores conhecidos e limites de cancelamento.
- `basSORTEIO.reconstrucao.bas`: explicitado que as consultas SQL não fazem parte do helper de permutação.
- `basSORTEIO.stubs.bas`: adicionadas as evidências físicas e a distinção entre leitura e escrita.
- `qryBINGO.bas`: registrado que Execute comprova chamada remota, não DML, e a proveniência do snapshot.
- `README_RECONSTRUCAO.md`: esta consolidação e reconciliação da proveniência.

Arquivos de designer/recursos e exports não relacionados à persistência foram preservados; não houve alteração em binários, MDF/BAK ou no banco.
 
## Revisao do executavel e procedures auxiliares — 2026-12-13

Fonte principal: `Sorteio/Sorteio.exe` e a listagem VB Decompiler existente em
`Sorteio/decompile/Sorteio.bas` (24.574 linhas). O executavel e PE32 x86,
VB6 Native Code; o SHA-256 do binario registrado na auditoria e
`73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
O identificador `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` e o Git blob SHA
do arquivo no repositorio, nao o SHA-1 do conteudo do PE.

### Chamada por bola e contrato ADO

`Proc_15_38_4D0750` chama o binder `Proc_11_0_49EF10` em
`0x004D13CF`. O binder configura `CommandText=sp_SORTEIO`,
`CommandType=4 (adCmdStoredProc)`, executa nos ramos
`0x0049FC95`/`0x004A08EB` e faz readback/copyback dos quatro Outputs.
O contrato completo esta em `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv`.

### Procedures auxiliares com binder/call site no export

| CommandText | Binder VA | Call site(s) no cliente | Parametros ADO recuperados |
|---|---:|---|---|
| `sp_FinalizaRodada` | `0x004A3EE0` | `0x004D1F3F` | `ID_Rodada` adInteger Input |
| `sp_NovaRodada` | `0x004A11E0` | `0x004BABF2` | `Cd_Rodada` adSmallInt; `Dt_IniSorteio` adDate |
| `sp_AtuStatusRodada` | `0x004A9530` | `0x004CE92D` | `StatusRodada` adSmallInt; `Fl_Interrompida` adBoolean; `ID_Rodada` adInteger |
| `sp_InterrompeRodada` | `0x004AA570` | `0x004B0D9A` | `ID_Rodada` adInteger |
| `sp_RestartaVendaRodada` | `0x004AAF50` | `0x004BBF3B` | `ID_Rodada` adInteger |
| `sp_AtuTempoRodada` | `0x004AB930` | `0x004B9AE4` | `ID_Rodada` adInteger |
| `sp_AtuInfoRodada_Config` | `0x004A4860` | `0x004D5F47`, `0x004D6E29` | `Data` adDate; `Id_Programacao` adInteger; `Cd_Rodada` adSmallInt |
| `sp_AtualizaSituacaoProgramacao` | `0x004A3230` | `0x004B85DE`, `0x004B894E`, `0x004B9558`, `0x004B9771`, `0x004B0D68`, `0x004BC36C`, `0x004D6B09` | `Data` adDate; `Situacao` adSmallInt |
| `sp_CompraCartelas` | `0x004A5D70` | `0x004BE95A`, `0x004BF158` | Parametros nao consolidados nesta revisao |

`sp_Creditos` aparece como string/CommandText na listagem, mas nao foi
encontrado caller no export examinado. `sp_BolaSorteada` permanece
referencia de string binaria sem binder/call site confirmado; nao atribuir
a ela o caminho de sorteio por bola.

### Finalizacao e efeitos no cliente

Quando o Output `FimRodada` fica diferente de zero, o consumidor faz
dispatch indireto do formulario (slot vtable `+0x7B0`, call
`0x004D17E5`; thunk `0x00417CA5`) para
`Proc_15_40_4D1D50`. Essa rotina chama `sp_FinalizaRodada` com
`ID_Rodada`, consulta `GanhadoresRodada` com LEFT JOIN em `Jogador` e
`CadFranquia`, e em seguida emite um UPDATE por ganhador:
`Jogador.Premios = Premios + Vl_Premio`, filtrado por `Cd_Jogador`.
A consulta nao mostra filtro explicito `Fl_Cancelada`; o cliente atualiza
`Premios`, nao `PremioLiquido`, nesse bloco.

### O que o PE nao fornece

A listagem `Sorteio/decompile/Sorteio.bas` nao contem
`CREATE PROCEDURE`/`ALTER PROCEDURE`, corpo T-SQL de
`sp_SORTEIO` ou `sp_FinalizaRodada`, nem literais
`BolasRodada`, `BolaNum` ou `Fl_Cancelada`. O unico caminho comprovado
do executavel para a persistencia de bolas e a chamada remota
`sp_SORTEIO`. As leituras de `BolasRodada` documentadas em outros
artefatos pertencem ao Gerencial correlato, nao devem ser atribuidas ao
`Sorteio.exe`.

Logo, o executavel permite recuperar contrato ADO, call sites, fluxo de
finalizacao e SQL inline do cliente, mas nao os corpos server-side.
Continuam pendentes: INSERT/UPDATE real em `BolasRodada`, geracao de
`Chave` e `BolaNum`, semantica de cancelamento, transacao, rollback,
atomicidade, concorrencia e idempotencia.

Nota de preservacao: `frmSorteioRandomico.frm` e uma listagem/export
descompilado com bytes legados. A revisao anexou somente comentario ASCII
ao fim, preservando integralmente os bytes anteriores; nao foi convertido
nem reserializado como UTF-8.


## Revisao COM/ActiveX — 2026-12-13

Analise estatica dos 31 artefatos binarios em Sorteio/ com extensoes .OCX,
.DLL e .TLB: 30 PE32 x86 e um Type Library standalone (STDOLE2.TLB).
Foram extraidos cabecalhos PE, imports/exports, VERSIONINFO, strings COM e
14 bibliotecas MSFT TypeLib embutidas ou standalone.

### Project.vbp resolvido

Os oito Object= tinham GUIDs nulos no VBP reconstruido. Foram substituidos
pelos LIBIDs e versoes extraidos dos TypeLibs:
- tidate6.ocx: TDBDate6 1.0, {A49CE0E0-C0F9-11D2-B0EA-00A024695830}
- titime6.ocx: TDBTime6 1.0, {66A5AC41-25A9-11D2-9BBF-00A024695830}
- tinumb6.ocx: TDBNumber6 1.0, {49CBFCC0-1337-11D2-9BBF-00A024695830}
- ssa3d30.ocx: Threed 3.0, {065E6FD1-1BF9-11D2-BAE8-00104B9E0792}
- ctrlPainel.ocx: Painel 2.0, {7B417555-4E53-480C-80E6-392698EC5235}
- ssdw3bo.ocx: SSDataWidgets_B_OLEDB 3.0, {4A4AA691-3E6F-11D2-822F-00104B9E07A1}
- todg6.ocx: TrueOleDBGrid60 6.0, {0D6234D1-DBA2-11D1-B5DF-0060976089D0}
- ctrlCartela15.ocx: Cartela15 5.0, {F58E820D-BB1C-40E4-8223-6BC5DDE1E398}

A referencia MSDERUN foi resolvida para LIBID
{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}, versao 1.0. A referencia stdole 2.0
ja possuia GUID valido.

### Controles usados nas forms

frmSorteioRandomico instancia Cartela15.ctrlCartela15 (Bilhete),
Painel.ctrlPainel (Painel), Threed.SSPanel/SSCommand/SSCheck e
SSDataWidgets_B_OLEDB.SSOleDBCombo.
frmProgramacao usa TDBDate, TDBTime, TDBNumber, SSOleDBCombo e TDBGrid.
frmConfigGeralRodada usa TDBDate, TDBTime, TDBNumber, SSOleDBCombo e Threed.
frmDtIniSorteio usa TDBDate, TDBTime e Threed.
frmSelecConfig usa TrueOleDBGrid60.TDBGrid.

### Limites

TypeLib recupera interfaces, coclasses, GUIDs e contagens de membros, nao
os corpos nativos. ctrlPainel.txt e o mapa VB Decompiler disponivel.
O diretorio Sorteio/main nao contem dump textual ctrlCartela15.txt; o stub
existente foi mantido e validado contra as 20 funcoes do TypeLib.
Os componentes de terceiros foram inventariados estaticamente; nao foram
executados, registrados, alterados ou recompilados. Ver os relatorios em COM/.

## Controles ActiveX proprios — revisao 2026-12-13

Foram analisados os exports `ctrlPainel.123` e `ctrlCartela15.123`, seus blobs `.ctx`, stubs de assinatura, metadados TypeLib e excertos objdump. A revisao recupera comportamento parcial dos metodos publicos, alem das assinaturas:

- `ctrlPainel`: painel de 90 labels (10 x 9); `Bola` diferencia bola atual, ultima bola e anteriores por tres cores, mantendo o indice da ultima em `Me+0x8C`; `ZeraPainel` restaura os 90 controles e zera esse indice.
- `ctrlCartela15`: cartela 5 x 3; `Inicializa` percorre indices 11..15, 21..25 e 31..35; `NumerosCartela` preenche um SAFEARRAY de 15 posicoes; `Sorteado` interpreta uma mascara de 15 bits e usa a paleta `CorArmado` em uma passagem adicional quando ha pelo menos quatro bits marcados.
- `TrocaCores` verifica `IsMissing` nos oito argumentos; todos foram marcados Optional no stub.
- Os exports nativos mostram um argumento explicito em cada Property Let, apesar dos nomes duplicados/Unknown nos arquivos de metadados. Os stubs foram corrigidos; tipos e convencao ByVal/ByRef permanecem placeholders.

Documentacao detalhada: [CONTROLES_ACTIVEX.md](../03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md).

Os arquivos brutos `.123`, `.ctx`, metadados e binarios OCX nao foram alterados. Nenhum componente foi executado. A identificacao de slots COM, eventos privados e significado funcional de "armado" ainda depende de correlacao TypeLib/vtable e dos chamadores.

 
## Revisao dos OCX/DLL/TLB — 2026-12-13

A pasta `COM/` recebeu uma revisao estatica dos 31 artefatos da pasta
`Sorteio/`: 30 PE32 x86 e uma Type Library standalone. Foram correlacionados
imports, strings ANSI, TypeLibs e referencias do `Project.vbp`/forms.

Novos documentos:
- `COM/ANALISE_ESTATICA_BINARIOS_2026-12-13.md`: achados por binario,
  componentes Meta, Sheridan, Apex, SoftArtisans e runtimes.
- `COM/RECUPERACAO_CODIGO_NATIVO.md`: estado real da decompilacao por
  componente e limites.
- `COM/REFERENCIAS_BINARIOS.csv`: matriz de proveniencia por blob Git.
- `COM/INVENTARIO_BINARIOS.csv`, `COM/TYPELIBS.md` e demais relatórios
  COM continuam sendo os inventários e contratos de referência.

Os dois controles Meta já possuem dumps de assembly x86 (.123), contextos
OLE (.ctx) e stubs de assinatura. Nesta revisão não foi reivindicada
decompilação integral de OCXs comerciais. Strings de BeforeUpdate,
AfterUpdate, BatchUpdate, CancelUpdate, IRowsetUpdate, SMTP e demais
recursos indicam capacidade/interface, não execução efetiva pelo Sorteio.
O próximo alvo de código é traduzir os dumps dos controles Meta em
pseudocódigo anotado por VA, sem misturar a reconstrução com código original.


## Revisão nativa dos controles Meta — 2026-12-13

Consultar [reconstrução nativa e referências cruzadas](COM/RECONSTRUCAO_NATIVA_XREFS_META.md). Os quatro dumps (Bola, ZeraPainel, NumerosCartela e Sorteado) têm 1.635 endereços associados aos bytes PE originais; não constituem nova decodificação independente nem fontes VB6 originais. O slot _Label +0x144 corresponde a BackStyle (short), por correlação com IID e IDL externa. O limiar visual de quatro marcações em Sorteado é por grupo de cinco posições. Os callsites individuais no EXE permanecem pendentes; o designer do formulário confirma as duas instâncias.


## Fontes dos controles Meta — revisão 13/12/2026

- [ctrlPainel.reconstruido.ctl](ctrlPainel.reconstruido.ctl)
- [ctrlCartela15.reconstruido.ctl](ctrlCartela15.reconstruido.ctl)
- [Contratos, referências cruzadas e validação](COM/CONTRATOS_XREFS_E_FONTES_META.md)
- [25 registros da TypeLib](COM/TYPELIB_MEMBROS_META.csv)

Fontes VB6 reconstruídos, não originais; a geometria e a integração de eventos são aproximações. As chamadas do formulário foram correlacionadas pelo DISPID e os quatro métodos validados por desmontagem independente objdump; compilação VB6, Ghidra e compatibilidade binária não confirmadas. Project.vbp, .frm, .ctx, .123 e binários originais preservados.


## Consolidação entre branches — contratos ADO

[basContratosADO.reconstrucao.bas](basContratosADO.reconstrucao.bas) consulta offline cinco binders por VA, com 14 parâmetros e três copybacks. Não executa SQL nem integra o Project.vbp. [Relatório e proveniência](../11_SQL/CONSOLIDACAO_BRANCHES_20261213.md). Os comentários de qryBINGO.bas, basSORTEIO.bas e basSORTEIO.stubs.bas foram corrigidos; instruções nativas preservadas.

## Desmontagem integral do inventário exportado e reconstrução incremental

Consultar [15_SORTEIO_EXE](../15_SORTEIO_EXE/README.md). A estrutura nova preserva os exports existentes e indexa 142 entradas nativas, com mapas de bytes relidos do PE. Os novos módulos de referência são [ADO](../15_SORTEIO_EXE/02_CODIGO/ADO/basQryBingoContratos.bas), [sequência](../15_SORTEIO_EXE/02_CODIGO/SORTEIO/basSequenciaSorteioRecuperada.bas) e [formatação](../15_SORTEIO_EXE/02_CODIGO/ROTINAS/basRotinasFormatacaoRecuperada.bas). Não foram compilados, nem vinculados ao Project.vbp.


## Reconstrução paralela — frmProgramacao e envJogoBingo (2026-12-13)

### frmProgramacao.frm

O export contém 19 entradas de procedimento, todas mapeadas por VA em
[frmProgramacao.reconstrucao.md](frmProgramacao.reconstrucao.md). A revisão
recupera os nomes de evento por strings internas, as regras de bola máxima
15..90, a geração/atualização de programação, o cálculo de Fl_Inconsistente,
a consulta da grade e a persistência de configurações. Os eventos KeyPress
são wrappers VBGuard; não foi inventada uma máscara de entrada. A tradução
dos laços de data/hora, os DISPIDs da grade e o consumidor do global
0x004DC038 continuam pendentes.

### envJogoBingo.dsr / envJogoBingo.dsx

O DSR contém duas rotinas nativas. Proc_1_0_47ACD0 configura as propriedades
Data Source, Initial Catalog, User ID e Password e abre a conexão; os valores
globais foram mantidos redigidos. Proc_1_1_47B890 cria um Variant/SAFEARRAY
com Empty e o move para 0x004DC038, sem semântica do consumidor demonstrada.

O DSX serializado revelou 34 comandos (8 stored procedures e 26 comandos SQL).
A documentação está em [envJogoBingo.reconstrucao.md](envJogoBingo.reconstrucao.md)
e o inventário linha a linha em [envJogoBingo.comandos.csv](envJogoBingo.comandos.csv).
A presença de sp_BolaSorteada no designer não comprova seu uso no fluxo
principal nem substitui o binder sp_SORTEIO identificado no executável.

Os exports originais .frm/.dsr e recursos .frx/.dsx foram preservados.
Os novos artefatos são documentação/pseudocódigo, não fontes originais nem
implementações compiláveis. Tipos/direções dos parâmetros DSX, mapeamento
integral de TypeInfos DERuntimeObjects e equivalência em runtime continuam
pendentes.

## Revisão dos fluxos de programação

- [Helpers VB6 reconstruídos](../15_SORTEIO_EXE/02_CODIGO/PROGRAMACAO/basFluxoProgramacaoRecuperado.bas): geração por intervalo inclusivo, cópia ADO, ordenação e configuração de INSERT.
- [11 parâmetros ADO](../15_SORTEIO_EXE/03_CONTRATOS/PROGRAMACAO_PARAMETROS.csv) e [11 membros/eventos COM](../15_SORTEIO_EXE/03_CONTRATOS/GRID_DISPIDS.csv).
- A atualização percorre um clone do recordset, não um segundo laço temporal. Os contratos DSX e binders nativos não são intercambiáveis.
- Helpers isolados, sem integração ao VBP, sem execução em produção e sem validação de compilação. Exports preservados. DSX e global 004DC038 continuam pendentes.
