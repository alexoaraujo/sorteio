# AUD-304 — Inventário de SQL estático e atribuição a procedimentos

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Foram localizadas strings UTF-16LE contendo palavras-chave SQL, decodificado o texto completo e pesquisadas referências DWORD absolutas no código. Cada referência encontrada foi atribuída ao entrypoint de procedimento anterior mais próximo no inventário. Strings sem referência DWORD direta são mantidas como candidatas não atribuídas.

## 2. Strings SQL com referências diretas

| String VA | Texto estático | Site(s) de referência | Procedimento |
|---|---|---|---|
| 0041CAE4 | `SELECT * FROM ` | 00489E4C | `basSenhaMes.Proc_8_0_489B40` |
| 004219B8 | `SELECT ` | 004CD527 | `frmSorteioRandomico.Proc_15_35_4CD2C0` |
| 0041D49C | `INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie, ` | 00498482 | `frmProgramacao.Form_Load` |
| 00420A24 | `INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)` | 004B5697 | `frmSorteioRandomico.Form_Load` |
| 00421940 | `INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem) ` | 004CD50A | `frmSorteioRandomico.Proc_15_35_4CD2C0` |
| 0041D064 | `DELETE FROM Programacao Where Data >= '` | 00491743 | `frmProgramacao.cmdAtualizar_UnknownEvent_9` |
| 0041DF0C | `UPDATE Programacao SET Situacao = ? WHERE Data = ?` | 004A341E | `Rotinas.Proc_14_1_4A3230` |
| 00420A98 | `UPDATE Rodadas SET Dt_IniSorteio = ? WHERE ID_Rodada = ?` | 004B65F8 | `frmSorteioRandomico.Form_Load` |
| 00420BF8 | `UPDATE Rodada_Config SET Dt_ProxTurno = ` | 004B8874, 004D67FB | `frmSorteioRandomico.tmrHora_Timer`; `frmSorteioRandomico.Proc_15_45_4D64C0` |
| 00420CE8 | `UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = ` | 004B9490 | `frmSorteioRandomico.tmrIniSorteio_Timer` |
| 004214E8 | `UPDATE Rodadas SET Vl_Linha = ` | 004C284F, 004C3E9B, 004C54DB, 004C6B0F, 004C85B2, 004C9D42, 004CB4D2, 004CCC62 | `frmSorteioRandomico.Proc_15_27` a `Proc_15_34` |
| 00421B70 | `UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado ` | 004CD744 | `frmSorteioRandomico.Proc_15_35_4CD2C0` |
| 00422204 | `UPDATE Jogador SET Premios = Premios + ` | 004D2587 | `frmSorteioRandomico.Proc_15_40_4D1D50` |

## 3. Fragments SQL correlacionados no mesmo procedimento

### frmSorteioRandomico.Proc_15_35

O procedimento `004CD2C0` referencia:
- `SELECT ` em `004CD527`;
- `INSERT INTO Rodada_Jogadas ...` em `004CD50A`;
- `UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado ` em `004CD744`;
- `FROM Rodadas` em `004CD762`;
- `WHERE Rodadas.ID_Rodada = ` em `004CD788`.

A proximidade funcional dessas referências e a mesma janela de procedimento demonstram que os fragmentos são usados no mesmo fluxo de construção textual. Não foi recuperada nesta auditoria a string final completa nem a execução resultante.

### frmSorteioRandomico.Proc_15_27 a Proc_15_34

Oito procedimentos distintos referenciam o mesmo prefixo `UPDATE Rodadas SET Vl_Linha = `. A repetição pode corresponder a variantes do mesmo fluxo por modalidade/linha, mas a semântica de cada variante deve ser demonstrada por seus argumentos e demais fragmentos, não pelo número sequencial do procedimento.

## 4. Strings SQL-like sem referência DWORD direta encontrada

As seguintes strings UTF-16LE foram localizadas, mas a varredura DWORD absoluta não encontrou referência direta no código examinado:

| String VA | Texto |
|---|---|
| 0041C404 | `SELECT Email_FromName FROM CadFranquia WHERE Cd_Franquia IN ( ` |
| 0041C488 | `SELECT Cd_Franquia FROM Jogador WHERE Cd_Jogador = ?)` |
| 0041C59C | `SELECT Site FROM CadFranquia WHERE Cd_Franquia IN ( ` |
| 0041C430 | `FROM CadFranquia WHERE Cd_Franquia IN ( ` |
| 0041C452 | `WHERE Cd_Franquia IN ( ` |
| 0041C4AE | `FROM Jogador WHERE Cd_Jogador = ?)` |
| 0041C4C8 | `WHERE Cd_Jogador = ?)` |
| 0041C5B4 | `FROM CadFranquia WHERE Cd_Franquia IN ( ` |
| 0041C5D6 | `WHERE Cd_Franquia IN ( ` |
| 0041DF54 | `WHERE Data = ?` |
| 0041E1C0 | `WHERE Cd_Jogador = ?` |
| 00420106 | `WHERE ` |
| 00420AE2 | `WHERE ID_Rodada = ?` |
| 00420D38 | `WHERE ID_Rodada = ` |
| 00421C0C | `FROM Rodadas` |
| 00421C4C | `WHERE Rodadas.ID_Rodada = ` |
| 00422272 | `WHERE Cd_Jogador = ` |

A ausência de referência DWORD direta não demonstra que as strings sejam órfãs: podem ser referenciadas por estruturas, ponteiros relativos, cópias, ou por outras rotinas não cobertas pela varredura.

## 5. Conclusões limitadas

1. O executável contém SQL estático para as tabelas `Programacao`, `Rodadas`, `Rodada_Config`, `Rodada_Jogadas`, `Rodada_EmailGanhador` e `Jogador`.
2. Há referências diretas de código a comandos SELECT, INSERT, DELETE e UPDATE em vários módulos e formulários.
3. A rotina `cmdAtualizar` de `frmConfigGeralRodada` monta fragmentos SQL-like por `__vbaStrCat` (AUD-299); sua chamada a `RotinasSQL.Proc_3_1` passa uma estrutura de saída, não o texto diretamente (AUD-297).
4. A existência de strings e referências não comprova execução em runtime, parâmetros finais, transação ou sucesso de DML.
5. O módulo `RotinasSQL` contém também rotinas de grade e formatação (AUD-303); o nome do módulo não é suficiente para atribuir todas as operações SQL a ele.

## 6. Próxima sequência prioritária

- Reconstruir os fragmentos completos de `Proc_15_35` e `Proc_15_27–Proc_15_34`, seguindo os valores de string através de `__vbaStrCat`/`__vbaStrMove`.
- Identificar o consumidor final das strings SQL por chamadas late-bound e argumentos, sem executar o binário.
- Investigar as strings sem referência DWORD por meio das estruturas que as agrupam.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — chamadas ADO de execução confirmadas (AUD-307)

A análise das interfaces COM confirma que os fragmentos SQL em `frmSorteioRandomico.Proc_15_35` são seguidos por duas chamadas estáticas a `Connection15.Execute` (offset vtable `0x40`). Em `Proc_15_40`, o fluxo usa ADO Recordset/Fields e Command/Parameters, incluindo `Command15.Execute`. Portanto, a limitação anterior deve ser lida como: as strings, isoladamente, não provam execução; a análise de chamadas ADO demonstra que o código contém invocações dos métodos de execução. Não prova que o programa foi executado ou que o banco aceitou as operações.
