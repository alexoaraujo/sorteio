# AUD-973 — Triagem dos cinco comandos P3 DSX residuais

Data: 2027-01-02
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`
Branch de referência: `origin/decompiler`; DSX SHA-1 `cb29b8f2043ce0500117d80394c4c1df02243f5a`; PE SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Escopo

AUD-967 cobriu os quatro comandos P3 de configuração. Esta auditoria cobre os cinco P3 restantes, completando a classe de nove comandos `P3_name_and_event` da matriz AUD-964. Todos os cinco têm `recordset_id=FFFFFFFF`, nenhum descriptor/ControlInfo/offset de Recordset, status `pending_designer_call`, e `raw_push_hits=0` no scan de push imediato.

## 2. Contratos DSX recuperados

| CommDispId | Command | Tipo/destino | SQL/CommandText | Parâmetros |
|---|---|---|---|---:|
| `0x3F9` | `sp_BolaSorteada` | SP `dbo.sp_BolaSorteada` | `{? = CALL dbo.sp_BolaSorteada( ?, ?, ?) }` | 4 |
| `0x4E4` | `qryInserirGanhadorRodada` | SQL Text | `INSERT INTO GanhadoresRodada (ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela) VALUES (?,?,?,?)` | 4 |
| `0x510` | `sp_VenderCartelasPreVenda` | SP `dbo.sp_CompraCartelas` | `{? = CALL dbo.sp_CompraCartelas( ?, ?) }` | 3 |
| `0x513` | `qryExcluirJogadorPreVenda` | SQL Text | `DELETE FROM PreVenda WHERE Cd_PreVenda = 0` | 0 |
| `0x560` | `sp_Chat` | SP `dbo.sp_Chat` | `{? = CALL dbo.sp_Chat( ?) }` | 2 |

Os nomes/tipos serializados são: `sp_BolaSorteada` = RETURN_VALUE, Id_Rodada, @BolaSorteada, Cancelar; `qryInserirGanhadorRodada` = Param1..Param4 (todos Input/type 3/raw size 4); `sp_VenderCartelasPreVenda` = RETURN_VALUE, Cd_Jogador, Qt; `qryExcluirJogadorPreVenda` não possui parâmetros; `sp_Chat` = RETURN_VALUE, Cd_Sala.

## 3. Busca de referências nativas

`DSX_COMANDOS_XREF_CANDIDATOS.csv` classifica todos os cinco como `text occurrence only; no verified designer call`. O `DE_PENDING_PUSH_SCAN.csv` registra zero ocorrências de push imediato para os cinco CommDispIds. O `DE_PENDING_DWORD_SCAN.csv` encontra principalmente registros de metadados DSX e dados:

- `sp_BolaSorteada`: `00428775` é o registro DSX; os endereços `0041D964`, `0042877D`, `004287A3`, `004287DD` são referências de nome/texto, sem referência absoluta de código corroborada.
- `qryInserirGanhadorRodada`: `0042A19B` é o registro DSX; `00418FAE` é um registro de 16 bytes com aparência GUID/dados, sem instrução de chamada demonstrada.
- `sp_VenderCartelasPreVenda`: `0042B0E7` é o registro DSX; `0043CFF4` e `00440279` são contextos de dados, não callsites confirmados.
- `qryExcluirJogadorPreVenda`: `0042B293` é o registro DSX; `0041C510` contém o GUID `{00000513-0000-0010-8000-00AA006D2EA4}`, não um Comm callsite.
- `sp_Chat`: `0042BCCF` é o registro DSX; `0042C761` e `00440259` são contextos de dados, sem CALL confirmado.

Esses endereços estão na seção PE `.text`, que também contém metadados embutidos; a classificação como dados decorre do conteúdo/estrutura e da ausência de instrução/call xref no mapa, não apenas do nome da seção. Não promover colisões de DWORD a chamada.

## 4. Relação parcial de sp_VenderCartelasPreVenda com o binder de compra

Há um binder ADO manual em `004A5D70`, cache `004DC138+0x40`, rotulado no inventário como `sp_CompraCartelas`, mas seu CommandText efetivo é `sp_EfetivaCompraCartelas` (CommandType 4). Ele cria quatro parâmetros: `Cd_Jogador`, `Qt`, `Fl_VendaAntecipada`, `Fl_ProcessandoPreReserva` (ADO type 3). O DSX `sp_VenderCartelasPreVenda` aponta para `dbo.sp_CompraCartelas` e possui somente ReturnValue, `Cd_Jogador`, `Qt` (3 parâmetros). O nome de destino `sp_CompraCartelas` é uma relação textual/contextual, mas CommandText e assinatura diferem; não tratar como execução confirmada do DSX `0x510`.

## 5. Estado da classe P3 e próximos passos

- Os quatro P3 de configuração estão em AUD-967.
- Os cinco P3 restantes estão nesta AUD-973.
- Todos os nove P3 continuam sem callsite designer confirmado.
- A matriz P2 foi refinada em AUD-972 para manual ADO binder correlacionado, não invocação designer confirmada.
- Restam 18 comandos na classe sem referência direta do corpus pesquisado. Próxima etapa: rastrear eventos/objetos de formulários e referências de dados para esses 18, priorizando os que têm parâmetros e SQL com efeito de escrita, sem classificar ausência como código morto.

## 6. Limitações

Nenhum corpo T-SQL do servidor foi recuperado; nenhum banco, provider, COM ou aplicação foi executado. O scan de push não cobre todos os padrões de dispatch/alias. A ausência de callsite no corpus atual não prova código morto. Nenhuma alteração de binário, DSX, DSR, FRX ou arquivo não rastreado foi feita.

### Addendum — qryExcluirJogadorPreVenda (AUD-976)

A triagem inicial desta AUD-973 não encontrou chamada designer para 0x513. A AUD-976 identificou posteriormente a execução do mesmo SQL literal em ProcessaPreReserva via Connection15.Execute (004BF256/004BF26A). A classificação correta é manual_connection_execute_exact_sql_match; permanece sem CommDispId callsite. O comando deixa o conjunto dos 18 sem relação de execução corroborada.
