# Localização e proveniência do backup dbVideoBingo — 24/12/2026

## Resultado executivo

Foi localizada evidência histórica de que o plano de manutenção SQL Server produziu um backup integral de `dbVideoBingo` em 13/04/2004, mas o destino registrado foi `G:\\SQLBKPS\\dbVideoBingo_db_200404130437.BAK`. A unidade G: não está montada no host atual (unidades de arquivo observadas: C:, D:, F: e H:).

Nas pastas D: inspecionadas, não foi encontrado o arquivo `dbVideoBingo_db_200404130437.BAK`. A pasta `D:\\projeto_new\\projeto\\original\\SQLBKPS` contém MDF/LDF antigos de VideoBingo, mas não contém o .BAK do VideoBingo.

**Não restaurar o backup de dbBingo como se fosse dbVideoBingo.** O .BAK com nome `dbBingo_db_200404130430.BAK` foi validado por `RESTORE HEADERONLY` e seu DatabaseName é `dbBingo`, BackupType=1, servidor de origem BINGONET, SQL Server major version 8.

## Evidências coletadas

### 1. Banco original atualmente registrado no SQL Server

- Database: `dbVideoBingo`
- Estado: ONLINE / MULTI_USER
- MDF: `D:\\projeto_new\\Nova pasta\\dvVideoBingo_Data.MDF`
- LDF: `D:\\projeto_new\\Nova pasta\\dvVideoBingo_Log.LDF`
- MDF: 6,599,213,056 bytes
- LDF: 5,308,416 bytes

Nenhuma escrita foi executada no banco original.

### 2. Histórico de backup de 2004

Arquivo de log:
`D:\\projeto_new\\projeto\\original\\SQLBKPS\\BKP_Bingo4_200404130430.txt`

O relatório SQLMaint registra:
- dbBingo: backup em `G:\\SQLBKPS\\dbBingo_db_200404130430.BAK`, seguido de Verify Backup.
- dbVideoBingo: backup em `G:\\SQLBKPS\\dbVideoBingo_db_200404130437.BAK`, seguido de Verify Backup.
- master: backup em `G:\\SQLBKPS\\master_db_200404130448.BAK`.
- Plano terminou com `SQLMAINT.EXE Process Exit Code: 0 (Success)`.
- O plano executou a tarefa `Delete Old Backup Files` para dbBingo, dbVideoBingo e master.

Isto prova que o backup VideoBingo foi criado e verificado naquele momento em G:, mas não prova que o arquivo permaneça disponível em D:.

### 3. Arquivos .BAK atualmente localizados em D:

| Caminho | Tamanho | Conteúdo confirmado |
|---|---:|---|
| `D:\\projeto_new\\dbBingo_db_200404130430.BAK` | 5,297,502,720 bytes | `dbBingo` |
| `D:\\projeto_new\\projeto\\original\\SQLBKPS\\dbBingo_db_200404130430.BAK` | 5,297,502,720 bytes | Cópia do backup dbBingo |
| `D:\\projeto_new\\projeto\\original\\SQLBKPS\\master_db_200404130448.BAK` | 15,554,048 bytes | Backup master |

A validação de cabeçalho do primeiro backup confirmou:
- DatabaseName: `dbBingo`
- BackupStartDate: 2004-04-13 04:30:02
- BackupFinishDate: 2004-04-13 04:34:04
- BackupType: 1 (full)
- Position: 1
- ServerName: BINGONET
- SoftwareVersionMajor: 8

Não usar esses arquivos para restaurar `dbVideoBingo`.

### 4. Par MDF/LDF antigo encontrado em D:

Diretório: `D:\\projeto_new\\projeto\\original\\SQLBKPS`

- `dvVideoBingo_Data.MDF`: 6,599,213,056 bytes.
- `dvVideoBingo_Log.LDF`: 3,211,264 bytes.
- Ambos têm timestamps antigos (2005), diferentes dos arquivos atualmente anexados ao banco online.
- A listagem dessa pasta não contém `dbVideoBingo_db_200404130437.BAK`.

Esse par é uma cópia histórica candidata, não um backup .BAK. O LDF possui tamanho diferente do LDF atualmente anexado. Não anexar, reparar nem alterar esses arquivos até validar integridade e proveniência em uma cópia separada.

## Decisão técnica

1. Não restaurar `dbBingo_db_200404130430.BAK` como VideoBingo.
2. Não usar os MDF/LDF antigos como se fossem um backup verificado.
3. A unidade G: não está disponível no host; o destino histórico do backup não pode ser acessado neste momento.
4. Continuar a busca por `dbVideoBingo_db_200404130437.BAK` nas demais pastas D: e em mídias que possam ser montadas.
5. Se o arquivo não for encontrado, a alternativa controlada é produzir um backup novo do banco original para um caminho isolado em D:, verificar o cabeçalho e CHECKSUM, e restaurar somente com outro nome em ambiente de teste. Essa alternativa ainda não foi executada.

## Integridade e limites

- Consultas de metadados e leitura de cabeçalho somente.
- Nenhuma restauração, attach/detach, CHECKDB, repair ou escrita no banco original.
- Nenhum arquivo MDF/LDF original foi movido ou alterado.
- A busca automatizada em toda a unidade D: não terminou dentro da janela de execução e foi encerrada para não manter varreduras longas concorrendo com o decompiler. Portanto, o resultado negativo é limitado às pastas e arquivos explicitamente inspecionados acima; não declarar que todo D: foi exaustivamente varrido.
