# SQL e persistência recuperados de `Sorteio.exe`

> Os textos SQL abaixo foram extraídos de strings UTF-16LE incorporadas no executável. São evidência de comandos/consultas configurados no cliente; não provam que cada consulta foi executada em todas as sessões. Procedures do servidor não foram fornecidas no arquivo.

## Tabelas identificadas

`Programacao`, `DiaUtil`, `BolasRodada`, `Rodadas_Pausadas`, `Usuarios`, `Rodadas`, `GanhadoresRodada`, `Jogador`, `Cartelas`, `Rodada_Jogadas`, `CadJogada`, `PreVenda_Config`, `Rodada_Config`, `PreVenda`, `PreReserva`, `CadFranquia`, `ParamEmpresa`, `Associado`, `Rodada_EmailGanhador`.

## Consultas e comandos recuperados

### Sorteio e bolas

```sql
SELECT TOP 1 *
FROM BolasRodada
WHERE ID_Rodada = ? AND Fl_Cancelada = 0 AND BolaNum > ?
ORDER BY BolaNum DESC;

SELECT BolaSorteada
FROM BolasRodada
WHERE ID_Rodada = ?
  AND BolaSorteada = ?
  AND Fl_Cancelada = 0;
```

A primeira consulta procura o registro não cancelado com maior `BolaNum` acima do parâmetro informado. A segunda verifica a existência de uma bola sorteada para uma rodada, filtrando `Fl_Cancelada = 0` (provavelmente registros não cancelados; confirmar a convenção do campo no schema). A semântica do parâmetro `BolaNum` e a relação com a ordem do sorteio exigem confirmação no banco/procedure.

### Rodadas

```sql
SELECT TOP 1 ID_Rodada, Cd_Rodada, TipoRodada, StatusRodada,
       Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda
FROM Rodadas
ORDER BY ID_Rodada DESC;

SELECT StatusRodada
FROM Rodadas
WHERE ID_Rodada = ?;

UPDATE Rodadas
SET StatusRodada = ?, Fl_Interrompida = ?
WHERE ID_Rodada = ?;

UPDATE Rodadas
SET Dt_IniSorteio = ?
WHERE ID_Rodada = ?;

UPDATE Rodadas
SET Fl_Interrompida = -1
WHERE ID_Rodada = ?;
```

### Configuração da rodada

```sql
SELECT * FROM Rodada_Config;

UPDATE Rodada_Config
SET Vl_Cartela = ?, Vl_Serie = ?, Vl_Linha = ?, Vl_Bingo = ?,
    Vl_Acumulado = ?, Vl_SuperBingo = ?, Qt_BolaMaxima = ?,
    TipoSerie = ?, Qt_CartJogador = ?, Fl_ValorPremioFixo = ?,
    TipoRodada = ?;

UPDATE Rodadas
SET Vl_Cartela = ?, Vl_Serie = ?, Vl_Linha = ?, Vl_Bingo = ?,
    Vl_Acumulado = ?, Vl_SuperBingo = ?, Qt_BolaMaxima = ?,
    TipoSerie = ?, Qt_CartJogador = ?, Fl_ValorPremioFixo = ?,
    TipoRodada = ?, Dt_IniSorteio = ?
WHERE ID_Rodada = ?;
```

### Programação

```sql
INSERT INTO Programacao
(Data, Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, Qt_BolaMaxima,
 TipoSerie, Qt_CartJogador, TipoRodada, Fl_habilitarPreVenda, Situacao)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);

UPDATE Programacao
SET Situacao = ?
WHERE Data = ?;
```

O executável também contém validações textuais para `Qt_BolaMaxima`: não inferior a 15 e não superior a 90.

### Cartelas e jogadores

```sql
SELECT MIN(Cd_Cartela) AS CartelaInicial,
       MAX(Cd_Cartela) AS CartelaFinal,
       COUNT(*) AS QtCartelas,
       COUNT(DISTINCT Cd_Jogador) AS QtJogadores
FROM Cartelas
WHERE Cd_Jogador IS NOT NULL;

SELECT COUNT(DISTINCT Cd_Jogador) AS QtJogadoresLinha
FROM Cartelas
WHERE Qt_Bolaslinha1 = 4
   OR Qt_Bolaslinha2 = 4
   OR Qt_Bolaslinha3 = 4;

SELECT COUNT(DISTINCT Cd_Jogador) AS QtJogadoresBingo
FROM Cartelas
WHERE (Qt_Bolaslinha1 + Qt_Bolaslinha2 + Qt_Bolaslinha3) = 14;

SELECT Cd_Jogador, Qt_Cartela
FROM PreVenda
WHERE Cd_Prevenda = 0;

SELECT Cd_Jogador, Qt_Cartela
FROM PreReserva
WHERE Dt_Sorteio = ?
ORDER BY Chave;
```

### Ganhadores e premiação

```sql
INSERT INTO GanhadoresRodada
(ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela)
VALUES (?, ?, ?, ?);

UPDATE Jogador
SET Premios = Premios + ?
WHERE Cd_Jogador = ?;
```

### Outras consultas

```sql
SELECT * FROM DiaUtil
WHERE DATEPART(month, Dt_Util) = ?
  AND DATEPART(year, Dt_Util) = ?;

SELECT Rodadas_Pausadas.*, Usuarios.Apelido AS UsuPausa
FROM Rodadas_Pausadas
LEFT JOIN Usuarios
  ON Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa
WHERE ID_Rodada = ?;

SELECT GETDATE() AS Dt_Atual;

SELECT * FROM CadJogada WHERE Cd_Jogada = ?;

SELECT * FROM Rodada_Jogadas WHERE ID_Rodada = ?;

SELECT Rodada_Jogadas.ID_Rodada, Rodada_Jogadas.Cd_Jogada,
       CadJogada.Descricao, Rodada_Jogadas.Ordem
FROM Rodada_Jogadas
LEFT JOIN CadJogada
  ON Rodada_Jogadas.Cd_Jogada = CadJogada.Cd_Jogada
WHERE Rodada_Jogadas.ID_Rodada = ?
  AND Rodada_Jogadas.Fl_Jogou = 0
ORDER BY Rodada_Jogadas.Ordem;
```

## Stored procedures referenciadas

| Procedure / objeto | Evidência disponível | Parâmetros visíveis |
|---|---|---:|
| `sp_SORTEIO` | Nome embutido | Não recuperados |
| `dbo.sp_BolaSorteada` | Chamada ODBC/RPC embutida | 3 placeholders; rótulos próximos: `Id_Rodada`, `@BolaSorteada`, `Cancelar` |
| `dbo.sp_NovaRodada` | Chamada ODBC/RPC embutida | 2; rótulos próximos: `Dt_IniRodada`, `Dt_IniSorteio` |
| `dbo.sp_Provaveis` | Chamada ODBC/RPC embutida | 2; rótulos próximos: `StatusRodada`, `Cd_Jogador` |
| `dbo.sp_CompraCartelas` | Chamada ODBC/RPC embutida | 2; rótulo próximo: `Cd_Jogador` |
| `dbo.sp_IniciaVenda` | Chamada embutida | 0 visíveis |
| `dbo.sp_Chat` | Chamada embutida | 1 |
| `dbo.sp_AtuInfoRodada_Config` | Chamada embutida | 1 |
| `dbo.sp_AtuConfigRodadaEmVenda` | Chamada embutida | 0 visíveis |
| `sp_PausaRodada`, `sp_FinalizaRodada`, `sp_AtuTempoRodada`, `sp_RestartaVendaRodada`, `sp_InterrompeRodada`, `sp_CopiaProgramacao`, `sp_EstornaProgramacao`, `sp_DadosPrimeiraCompra`, `sp_Creditos` | Nomes embutidos | Não recuperados |

## Conexão

Há uma string de conexão ADO/SQLOLEDB embutida no executável e um utilitário que lê parâmetros de conexão de arquivo INI. Host, usuário e valores de credencial foram redigidos. Não copiar strings de conexão do binário para repositório público.

## Limitações

Há um anexo dbBingo.mdf de 8 MB, com metadados SQL Server 2016, mas o dbBingo_log.ldf correspondente não foi fornecido e o MDF ainda não foi anexado/consultado. O anexo dbBingo.sql cria Projeto_Auditoria (não dbBingo), contém 177 CREATE TABLE e não contém procedures, triggers, views, functions, índices ou constraints. Não foi localizado .BAK ou script de implantação nas branches/instalador examinados. Portanto, os corpos T-SQL e a definição efetiva do banco continuam pendentes.


## Atualização: binder ADO confirmado

A chamada do fluxo de consumo foi reconstruída com mais precisão:
- `Proc_15_38_4D0750` chama `Proc_11_0_49EF10` em `0x004D13CF`.
- O binder configura `CommandText = "sp_SORTEIO"` e `CommandType = 4` (`adCmdStoredProc`).
- Executa `Command.Execute` em `0x0049FC95` e `0x004A08EB`.
- Parâmetros: 3 Input e 4 Output. O copyback dos quatro outputs está confirmado: `Cd_Jogada` WORD em `0x004A0ABD`, `Qt_JogadoresParaBater` WORD em `0x004A0C39`, `Cartela` BSTR em `0x004A0DB9` e `FimRodada` WORD Boolean em `0x004A0F3A`.

A referência `sp_BolaSorteada` continua classificada como string/command object binário sem binder identificado; ela não faz parte do caminho de chamada confirmado.

## Finalização da rodada — revisão 2026-12-13

O fluxo de finalização está parcialmente ligado por instruções x86:

- O argumento Output FimRodada é var_2C no call site 0x004D13CF.
- O consumidor testa var_2C em 0x004D1745–0x004D1749; JNE em 0x004D174B leva ao ramo não zero e o dispatch indireto ocorre em 0x004D17E5 (slot vtable + 0x7B0).
- O thunk 0x00417CA5 salta para o handler Proc_15_40_4D1D50 em 0x004D1D50, que exibe "Rodada Finalizada !!!".
- Proc_15_40 chama o binder em VA 0x004A3EE0 em 0x004D1F3F, passando Me+0x70 (ID_Rodada).
- O binder configura CommandText="sp_FinalizaRodada", CommandType=4 (adCmdStoredProc) e um parâmetro Input ID_Rodada (adInteger); Execute em 0x004A42EB e 0x004A4569.
- Depois consulta GanhadoresRodada, com LEFT JOIN em Jogador e CadFranquia, filtrando ID_Rodada. Para cada registo, formata Vl_Premio (normaliza o separador decimal) e concatena SQL dinâmico não parametrizado: UPDATE Jogador SET Premios = Premios + <Vl_Premio> WHERE Cd_Jogador = <Cd_Jogador>.

A consulta de vencedores não contém filtro explícito Fl_Cancelada. O cliente atualiza Premios, não PremioLiquido, nesse bloco. O corpo de sp_FinalizaRodada e a atomicidade permanecem desconhecidos. O dispatch do formulário é indireto, não uma chamada near-call direta.

Consulte `09_SORTEIO/FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`, `11_SQL/BOLASRODADA_E_PROCEDURES.md`, `11_SQL/RECUPERACAO_SP_SORTEIO_STATUS.md` e execute o script somente leitura `11_SQL/INSPECIONAR_DB_BINGO_READONLY.sql` após attach/restore de uma cópia.
