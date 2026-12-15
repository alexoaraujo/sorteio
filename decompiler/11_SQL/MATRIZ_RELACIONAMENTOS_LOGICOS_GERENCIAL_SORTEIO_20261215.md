# SORTEIO — Matriz de relacionamentos lógicos a partir do código legado

**Data:** 2026-12-15  
**Branch de documentação:** `decompiler`  
**Origem do código complementar:** `alexoaraujo/loto`, branch `loto`, arquivo `Gerencial/Gerencial.bas`  
**Blob SHA do código:** `f99358d5a888170a9496b21c73d8aff05ab415a6`  
**Método:** leitura estática de SQL montado pelo VB6 descompilado, cruzada com os catálogos SQL Server e Neon.  
**Importante:** os vínculos abaixo são contratos de consulta/aplicação; não são FKs declaradas pelo banco.

## 1. Resultado do catálogo físico

O catálogo de `dbBingo_AUDIT` não registra PK, FK, UNIQUE ou índices. O Neon PostgreSQL 18 também não possui PK/FK/UNIQUE nem índices no schema `dbo`. Portanto, os vínculos abaixo permanecem lógicos até validação de dados e confirmação histórica.

## 2. Relacionamentos explicitamente usados pelo código

| Origem (filha/consulta) | Campo | Destino | Campo | Evidência no código | Classificação |
|---|---|---|---|---|---|
| `GanhadoresRodada` | `ID_Rodada` | `Rodadas` | `ID_Rodada` | LEFT JOIN explícito | Join de aplicação comprovado |
| `GanhadoresRodada` | `Cd_Jogador` | `JOGADOR` | `CD_JOGADOR` | LEFT JOIN explícito | Join de aplicação comprovado |
| `TransFinan` | `Cd_Jogador` | `JOGADOR` | `CD_JOGADOR` | LEFT JOIN / INNER JOIN explícitos | Join de aplicação comprovado |
| `TransFinan` | `Cd_Pagador` | `CadConta` | `Cd_Conta` | INNER JOIN explícito | Join de aplicação comprovado |
| `TransFinan` | `Cd_Franquia` | `CadFranquia` | `Cd_Franquia` | LEFT JOIN explícito | Join de aplicação comprovado |
| `TransFinan` | `Cd_UsuLiberacao` | `USUARIOS` | `CD_USUARIO` | LEFT JOIN explícito | Join de aplicação comprovado |
| `BolasRodada` | `ID_Rodada` | `Rodadas` | `ID_Rodada` | SELECT de bolas filtrado por ID_Rodada; sem JOIN direto localizado neste trecho | Candidato lógico; precisa de profiling |

### Referências do código

- Rodada → ganhadores → jogador:
  - [Gerencial.bas L4583–L4593](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L4583-L4593): SELECT de `Rodadas`, LEFT JOIN `GanhadoresRodada` por `ID_Rodada`, LEFT JOIN `Jogador` por `Cd_Jogador`.
  - [Gerencial.bas L4024–L4058](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L4024-L4058): INSERT em `GanhadoresRodada` com `id_rodada`, `cd_jogada`, `cd_jogador`, `cd_cartela`, `vl_premio`; o código também prepara filtros por `ID_Rodada` e `Cd_Jogador`.
- Bolas da rodada:
  - [Gerencial.bas L57138–L57141](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L57138-L57141): SELECT em `BolasRodada` por `ID_Rodada`, excluindo `Fl_Cancelada = 0` e ordenando por `BolaNum`.
- Transações e jogador:
  - [Gerencial.bas L24427–L24444](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L24427-L24444): `TransFinan.Cd_Jogador = Jogador.Cd_Jogador` e `TransFinan.Cd_Pagador = CadConta.Cd_Conta`.
  - [Gerencial.bas L70212–L70219](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L70212-L70219): INNER JOIN de `jogador.cd_jogador` com `transfinan.cd_jogador`.
  - [Gerencial.bas L26762–L26775](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L26762-L26775): LEFT JOIN de `TransFinan.Cd_Franquia` com `CadFranquia.Cd_Franquia`; filtro `Cd_Transacao = ?`.
  - [Gerencial.bas L31976–L31978](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L31976-L31978): LEFT JOIN de `TransFinan.Cd_UsuLiberacao` com `Usuarios.Cd_Usuario`.
  - [Gerencial.bas L71887–L71888](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L71887-L71888): UPDATE de `TransFinan` filtrado por `Cd_Transacao` e `Situacao`.
- Atualização de prêmio:
  - [Gerencial.bas L4006–L4024](https://github.com/alexoaraujo/loto/blob/loto/Gerencial/Gerencial.bas#L4006-L4024): UPDATE em `Jogador` filtrado por `cd_jogador` e INSERT em `GanhadoresRodada`.

## 3. Compatibilidade física dos campos no catálogo SQL Server

Os campos abaixo foram lidos em `sys.columns`; os tipos coincidem nos dois lados de cada join indicado:

| Campo | Tipo SQL Server | Nulabilidade |
|---|---|---|
| `Rodadas.ID_Rodada` | int | NOT NULL |
| `BolasRodada.ID_Rodada` | int | NOT NULL |
| `GanhadoresRodada.ID_Rodada` | int | NOT NULL |
| `GanhadoresRodada.Cd_Jogador` | int | NOT NULL |
| `JOGADOR.CD_JOGADOR` | int | NOT NULL |
| `TransFinan.Cd_Jogador` | int | NOT NULL |
| `TransFinan.Cd_Pagador` | int | NULL |
| `CadConta.Cd_Conta` | int | NOT NULL |
| `TransFinan.Cd_Franquia` | int | NOT NULL |
| `CadFranquia.Cd_Franquia` | int | NOT NULL |
| `TransFinan.Cd_UsuLiberacao` | char(4) | NULL |
| `USUARIOS.CD_USUARIO` | char(4) | NOT NULL |
| `TransFinan.Cd_Transacao` | int | NOT NULL |

A compatibilidade de tipo e nulabilidade sustenta a execução das consultas legadas; não prova unicidade do lado pai nem ausência de órfãos.

## 4. Identificadores que não podem ser promovidos automaticamente a PK

- `Rodadas.ID_Rodada`: aparece como identificador de junção/filtro, mas o catálogo não declara PK/UNIQUE.
- `JOGADOR.CD_JOGADOR`: aparece em vários joins e updates, mas não há PK/UNIQUE declarada.
- `TransFinan.Cd_Transacao`: aparece como predicado de seleção/UPDATE; não há PK/UNIQUE declarada.
- `BolasRodada.Chave`: é NOT NULL, mas não foi encontrada evidência suficiente de unicidade ou de uso como chave no trecho consultado.
- `BolasRodada(ID_Rodada, BolaNum)`: pode ser avaliada como chave composta candidata, mas a ordenação por `BolaNum` não demonstra unicidade.

## 5. Próximo gate: profiling READ-ONLY dos dados

Foi preparado `VALIDAR_RELACIONAMENTOS_DADOS_READONLY_SQLSERVER2008R2.sql` para executar somente SELECTs sobre a cópia `dbBingo_AUDIT`. Ele mede:
- contagem, nulos, grupos duplicados e excesso de duplicidade nos candidatos;
- linhas filhas, nulos e órfãos para os relacionamentos acima;
- sem criar índices, constraints, tabelas temporárias permanentes ou alterar dados.

A saída deve ser preservada e comparada com o código. Mesmo que um campo seja único e não tenha órfãos na amostra, a conclusão será “candidato validado nos dados observados”, não “constraint histórica comprovada”.

## 6. Estado

- Catálogo SQL Server: extraído.
- Correspondência de 177 tabelas e 1.279 colunas com Neon: PASS.
- PK/FK/UNIQUE/índices formais: ausentes em ambos os catálogos consultados.
- Joins de aplicação acima: evidência estática localizada.
- Unicidade e integridade referencial dos dados: PENDENTE de profiling.
- Neon: sem alterações.
