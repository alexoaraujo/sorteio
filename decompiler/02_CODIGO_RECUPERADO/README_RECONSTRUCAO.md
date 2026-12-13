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
- `frmSorteioRandomico.frm`: preservado sem alteração; é export/listagem
  descompilada. Os trechos relevantes estão nas linhas 16.884–17.053
  (gerador), 34.829–35.655 (consumidor/call site) e 41.858–41.915
  (mapa de estado).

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

Os exports `frmSorteioRandomico.frm` e demais arquivos de designer/binários foram preservados byte a byte. Não se inseriram comentários em exports com codificação legada para evitar reserialização/corrupção. O corpo T-SQL de `sp_SORTEIO`, `sp_FinalizaRodada` e o writer efetivo de `BolasRodada` permanecem não recuperados; geração de `Chave`/`BolaNum`, cancelamento, transação e idempotência continuam HOLD.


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