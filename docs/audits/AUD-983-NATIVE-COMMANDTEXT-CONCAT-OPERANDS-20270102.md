# AUD-983 ? reconstru??o nativa dos operandos de concatena??o CommandText

Data: 2027-01-02  
Branch: `reconstruction/vb6-source-parser-20261230`  
Bin?rio: `Sorteio/Sorteio.exe`  
SHA-256 PE: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`  
Entradas: AUD-955 JSON, AUD-956 JSON, AUD-957 JSON e `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv`.

## 1. Resultado

A an?lise dos bytes PE32, com resolu??o dos IATs `00401024=__vbaStrI4`, `00401084=__vbaStrCat`, `004012B8=__vbaStrCopy` e `00401358=__vbaStrMove`, confirma a ordem e os operandos imediatos das concatena??es em todos os dez `Connection15.Execute` associados ao BSTR global `004DC094`:

- 8 builders (`Proc_15_27` a `Proc_15_34`) acrescentam o literal BSTR `00421590` (`Where Id_Rodada = `) ao BSTR global anterior e depois concatenam o BSTR produzido por `__vbaStrI4(Me+0x70)`. O resultado passa por `__vbaStrMove` para `004DC094` antes do `Execute`.
- 1 builder em `Proc_15_35` forma o INSERT de `Rodada_Jogadas`, com duas ocorr?ncias din?micas de `ID_Rodada` e o fechamento de subconsulta `)`.
- 1 builder em `Proc_15_35` forma o UPDATE de `Rodada_Config`, acrescentando `FROM Rodada_Config, Rodadas`, `WHERE Rodadas.ID_Rodada = ` e o valor din?mico de `ID_Rodada`.

Contagens: 10/10 cadeias de concatena??o validadas; 8 sufixos de UPDATE; 2 templates SQL completos; 10 literais BSTR decodificados e verificados contra o prefixo de comprimento BSTR no PE.

## 2. Literais BSTR confirmados

| VA | Texto decodificado |
|---|---|
| `00421590` | `Where Id_Rodada = ` |
| `00421AA8` | `Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = ` |
| `0041A7EC` | `)` |
| `00421940` | `INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem) ` |
| `004219B8` | `SELECT ` |
| `004219CC` | `, Cd_Jogada, Ordem ` |
| `004219F8` | `From Rodada_Jogadas ` |
| `00421B70` | `UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado ` |
| `00421C0C` | `FROM Rodada_Config, Rodadas ` |
| `00421C4C` | `WHERE Rodadas.ID_Rodada = ` |

Os textos foram lidos como BSTR UTF-16LE usando o DWORD de comprimento imediatamente anterior ao ponteiro de dados. Os endere?os e conte?dos est?o no JSON/CSV gerados.

## 3. Oito builders de UPDATE Rodadas

| Execute | StrCat do literal `Where Id_Rodada = ` | StrCat do ID din?mico | Store global final |
|---|---|---|---|
| `004C2E63` | `004C2D7C` | `004C2DAD` | `004C2DBA` |
| `004C44A9` | `004C43C2` | `004C43F3` | `004C4400` |
| `004C5AE9` | `004C5A02` | `004C5A33` | `004C5A40` |
| `004C7123` | `004C703C` | `004C706D` | `004C707A` |
| `004C88BA` | `004C87D3` | `004C8804` | `004C8811` |
| `004CA04A` | `004C9F63` | `004C9F94` | `004C9FA1` |
| `004CB7DA` | `004CB6F3` | `004CB724` | `004CB731` |
| `004CCF6A` | `004CCE83` | `004CCEB4` | `004CCEC1` |

Em cada primeiro `StrCat`, o c?digo carrega `004DC094`, empilha esse BSTR e o literal `00421590`. Em seguida, o BSTR retornado ? combinado com o BSTR criado por `__vbaStrI4` a partir de `[EBP+8]+0x70`. AUD-960 confirma independentemente que `Me+0x70` ? `ID_Rodada`. O prefixo anterior de cada UPDATE inclui atribui??es din?micas de valores financeiros e n?o ? declarado integralmente reconstru?do por AUD-983.

## 4. Template INSERT de Rodada_Jogadas ? Execute `004CD6B6`

A sequ?ncia nativa ?:

1. `004CD513`: `__vbaStrCopy` inicializa `004DC094` com `00421940` (`INSERT INTO Rodada_Jogadas...`).
2. `004CD52B`: `__vbaStrCat` acrescenta `SELECT ` (`004219B8`).
3. `004CD556`: `__vbaStrCat` acrescenta `__vbaStrI4(Me+0x70)`.
4. `004CD56D`: `__vbaStrCat` acrescenta `, Cd_Jogada, Ordem ` (`004219CC`).
5. `004CD5A9`: `__vbaStrCat` acrescenta `From Rodada_Jogadas ` (`004219F8`).
6. `004CD5CF`: concatena `Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = ` (`00421AA8`).
7. `004CD5FA`: concatena novamente `__vbaStrI4(Me+0x70)`.
8. `004CD611`: acrescenta `)` (`0041A7EC`); `004CD61E` grava o resultado em `004DC094`.

Template recuperado (os dois valores s?o din?micos e derivam do mesmo membro `ID_Rodada`):

```sql
INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem)
SELECT <ID_Rodada>, Cd_Jogada, Ordem
From Rodada_Jogadas
Where ID_Rodada = 0 and Not Cd_Jogada in (
  Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = <ID_Rodada>
)
```

O `Execute` ocorre em `004CD6B6`. A forma ? `INSERT ... SELECT`, n?o o comando DSX `qryInserirGanhadorRodada` de quatro valores/colunas; a tabela-alvo e a opera??o n?o devem ser confundidas.

## 5. Template UPDATE de Rodada_Config ? Execute `004CD858`

A sequ?ncia nativa ?:

1. `004CD74D`: `__vbaStrCopy` inicializa `004DC094` com `00421B70` (`UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado `).
2. `004CD766`: acrescenta `FROM Rodada_Config, Rodadas ` (`00421C0C`).
3. `004CD78C`: acrescenta `WHERE Rodadas.ID_Rodada = ` (`00421C4C`).
4. `004CD7B7`: acrescenta `__vbaStrI4(Me+0x70)`; `004CD7C4` grava o resultado em `004DC094`.
5. `Execute` em `004CD858`.

Template recuperado:

```sql
UPDATE Rodada_Config
Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado
FROM Rodada_Config, Rodadas
WHERE Rodadas.ID_Rodada = <ID_Rodada>
```

## 6. Limites e interpreta??o

- Os dois templates acima s?o reconstru??es est?ticas da sequ?ncia de operandos e literais; n?o incluem o valor de runtime de `ID_Rodada` e n?o provam efeitos no banco.
- Nos oito builders de `Proc_15_27` a `Proc_15_34`, apenas o sufixo `Where Id_Rodada = <ID_Rodada>` foi fechado nesta auditoria. Os prefixos SQL e seus valores din?micos permanecem fora do escopo declarado.
- AUD-960 fornece a identidade sem?ntica independente do campo `Me+0x70`; AUD-983 verifica a concatena??o BSTR e a ordem dos operandos.
- Nenhum SQL, COM ou banco foi executado.

## 7. Artefatos reproduz?veis

- Script: `tools/vb6_commandtext_concat_operand_audit.py`.
- Teste: `tools/tests/test_vb6_commandtext_concat_operand_audit.py`.
- Sa?das: `AUD-983-NATIVE-COMMANDTEXT-CONCAT-OPERANDS-20270102.json/.csv` em `decompiler/15_SORTEIO_EXE/03_CONTRATOS/`.
- O workflow `vb6-typelib-parser-validation.yml` executa o teste, gera o relat?rio tempor?rio e valida contagens, templates e SHA-256 do PE.
