# AUD-310 — Configuração de conexão SQL Server via INI e fallback

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Rotina de montagem:** `basRotinasBingo.Proc_5_0_485DD0`  
**Rotina de abertura:** `Rotinas.Proc_14_13_4ACC40`

## 1. Resumo

Foi localizado o fluxo que popula a string global `004DC0AC` e a entrega a um objeto ADO `Connection15`. O código:
- lê configurações da seção `Conexao`;
- permite uma string completa via chave `StrConexao`;
- caso a string completa esteja vazia, monta uma string a partir de servidor, usuário, senha e banco;
- configura o provider ADO como `SQLOLEDB`;
- atribui `ConnectionString`, chama `Connection15.Open` e consulta `Connection15.State`.

O executável não foi executado e nenhum arquivo INI ou banco foi aberto nesta auditoria.

## 2. Configuração lida de INI

As strings e referências diretas de `basRotinasBingo.Proc_5_0` mostram a seção `Conexao` e as chaves:

| String | VA | Uso observado |
|---|---:|---|
| `Conexao` | 0041B690 | seção usada nas leituras |
| `User` | 0041B6A4 | chave de usuário |
| `Password` | 00418F30 | chave de senha |
| `Nm_Server` | 0041B6C0 | chave do servidor |
| `Nm_Database` | 0041B6EC | chave do banco |
| `StrConexao` | 0041B71C | chave de string de conexão completa |

As leituras usam um objeto/global de configuração em `004DC0C4` e armazenam os resultados em variáveis globais:
- `004DC0B8`: usuário;
- `004DC0BC`: senha (valor não reproduzido);
- `004DC0B0`: servidor;
- `004DC0B4`: banco;
- `004DC0AC`: string de conexão.

A chave `Password` é efetivamente referenciada em `00486134` e `0048626F`; o valor retornado é armazenado em `004DC0BC`. Nenhum valor de senha foi exposto neste relatório.

## 3. Valores fallback observados

O código verifica se alguns valores lidos estão vazios e então copia defaults:

| Variável | Valor fallback | Evidência |
|---|---|---|
| usuário `004DC0B8` | `sa` | string `0041B6B4`, referência em `004861C1` |
| servidor `004DC0B0` | `sqlBINGO` | string `0041B8EC`, referência em `00486312` |
| banco `004DC0B4` | `dbBINGO` | string `0041BA10`, referência em `004863D3` |

As strings `servSQL` (`0041B6D8`) e `dbMETA` (`0041B708`) também existem no pool, mas não apresentaram referência DWORD direta no arquivo inteiro. Não são tratadas como defaults ativos.

## 4. String de conexão alternativa e fallback montado

A rotina lê `StrConexao` da seção `Conexao` para `004DC0AC`. O código testa se essa string está vazia; quando não está, há um ramo que evita a montagem fallback.

Quando a string completa está vazia, o código concatena os seguintes fragmentos:

```text
driver={SQL SERVER};server=
;UID=
;PWD=
;database=
```

Os valores inseridos vêm das variáveis globais de servidor, usuário, senha e banco. A forma resultante é, estruturalmente:

```text
driver={SQL SERVER};server=<servidor>;UID=<usuário>;PWD=<senha>;database=<banco>
```

O valor de `<senha>` não foi recuperado nem reproduzido. A presença do fragmento `PWD=` e da chave `Password` demonstra que o código incorpora uma senha configurada.

## 5. Provider e abertura ADO

Em `Rotinas.Proc_14_13_4ACC40`:
- `004ACD17`: chamada virtual `Connection15.put_Provider` (offset `0x84`), com BSTR `SQLOLEDB` em `0041DEB0`;
- `004ACD7B`: chamada virtual `Connection15.put_ConnectionString` (offset `0x24`), recebendo o valor de `004DC0AC`;
- `004ACDE3`: chamada virtual `Connection15.Open` (offset `0x50`) (offset `0x50`), com argumentos opcionais vazios e opções `-1`;
- em seguida, `Connection15.get_State` (offset `0x88`) no site `004ACE41`, com verificação HRESULT em `004ACE70`.

Isso liga a string construída em `basRotinasBingo.Proc_5_0` à inicialização da conexão ADO documentada na AUD-309.

## 6. Observação de compatibilidade

O provider ADO é definido como `SQLOLEDB`, enquanto a string fallback usa sintaxe `driver={SQL SERVER};...`, típica de connection string ODBC. A combinação está presente no código, mas não foi validada em runtime. A chave `StrConexao` também pode fornecer uma string completa diferente, portanto a configuração efetiva depende do INI.

## 7. Observações de segurança

- O fallback de usuário é `sa`, conta administrativa privilegiada do SQL Server. Se esse fallback puder ser usado em produção, recomenda-se avaliar uma conta dedicada de privilégio mínimo.
- A senha é lida da configuração e inserida em `PWD=`; proteger o INI e evitar exposição em logs/diagnósticos é essencial.
- O executável não contém, nesta sequência, um valor de senha literal identificado; a senha é fornecida por configuração.
- A string completa `StrConexao` pode sobrescrever o fallback e merece revisão no ambiente de configuração real, sem publicar credenciais.

## 8. Limites

1. As referências confirmam a lógica de leitura/montagem e a chamada ADO no código estático.
2. O arquivo INI efetivo, valores de servidor, usuário, senha e banco em produção não foram acessados.
3. A configuração efetiva pode vir da chave `StrConexao`, e não do fallback.
4. Não foi demonstrado que a conexão foi aberta com sucesso ou que o servidor existe.
5. A análise não executou o programa nem acessou SQL Server.

## 9. Próxima sequência prioritária

- Confirmar a ordem e os defaults das leituras INI, inclusive se `servSQL`/`dbMETA` são resíduos antigos.
- Rastrear as atribuições de `004DC0AC` e sua leitura em `RotinasSQL.Proc_3_0` (`ConnectionOptions`).
- Mapear os chamadores da rotina de inicialização da conexão e identificar quando o provider e a string são aplicados.

## 10. Segurança e integridade

Análise estática somente leitura. Nenhuma senha foi reproduzida. `Sorteio.exe` não foi executado. Não houve leitura de INI real, acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
