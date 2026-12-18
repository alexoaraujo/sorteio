# Scripts AlteraConfig — SQL Server / dbBINGO

Branch: decompiler  
Diretorio: decompiler/33_ALTERACONFIG/reconstruido/

## Arquivos

- `AlteraConfig_SemCripto.bas`: grava User e Password em texto puro.
- `AlteraConfig_ComCripto.bas`: grava User e Password usando a funcao CRIPTO legada.
- Dependencia do modo com CRIPTO: `modCRIPTO.bas`, ja presente neste diretorio.

## Contrato comum

Ambos gravam, por `SaveSetting`, as cinco chaves que os clientes legados consultam:

- AppName: `LOTO` ou `LOTOMANIA`
- Section: `Conexao`
- Keys: `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao`

Banco padrao: `dbBINGO`.  
Template legado: `driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];`

O teste de conectividade usa ADO por late binding (`CreateObject("ADODB.Connection")`) e ODBC Driver SQL Server. Nenhuma referencia ADO precisa ser marcada no VBP apenas para compilar esses modulos.

## Compatibilidade — decisao obrigatoria

O caminho de conexao dos executaveis originais aplica CRIPTO aos campos User/Password recuperados do Registro. Portanto:

- O modo **ComCripto** e o modo compativel com os EXEs originais, desde que a implementacao VB6 de `CRIPTO` seja a mesma e que o code page ANSI corresponda ao ambiente de execucao.
- O modo **SemCripto** NAO e compativel com os EXEs originais sem alteracao. O modulo bloqueia a gravacao por padrao. O argumento `ClientesSemCriptoAtualizados=True` so deve ser passado depois que Sorteio e Gerencial tiverem sido recompilados para nao transformar User/Password na leitura.

Nao ha como um arquivo de configuracao remover uma chamada CRIPTO que ja esta dentro do codigo compilado dos EXEs.

## Uso

### Com CRIPTO

Adicionar ao projeto VB6:
- `modCRIPTO.bas`
- `AlteraConfig_ComCripto.bas`

Exemplo:
```vb
Call ConfigurarDbBingoComCripto("LOTO", "SERVIDOR\\INSTANCIA", _
                                "usuario_sql", "senha_sql", "dbBINGO")
```

### Sem CRIPTO

Somente apos atualizar e recompilar ambos os consumidores:
```vb
Call ConfigurarDbBingoSemCripto("LOTO", "SERVIDOR\\INSTANCIA", _
                                "usuario_sql", "senha_sql", "dbBINGO", True)
```

Para configurar LOTOMANIA, trocar o primeiro argumento para `LOTOMANIA`.

## Seguranca e limites

- O modo SemCripto deixa a senha legivel no Registro do Windows.
- O XOR legado com chave fixa CCLSW nao e criptografia forte; apenas reproduz o formato historico esperado pelos clientes.
- O trafego SQL nao fica automaticamente protegido por esses mecanismos. Se a politica do servidor exigir TLS, configurar e testar a criptografia do canal separadamente.
- Os scripts testam a conexao antes de gravar as cinco chaves. A escrita de varias chaves do Registro nao e uma transacao atomica.
- O parser legado de StrConexao divide campos por ponto e virgula; por seguranca, os scripts rejeitam esse caractere nos campos.
- O teste requer MDAC/ADO e o driver ODBC SQL Server instalado e compativel.
- Nao foram inseridos nomes de usuario, senhas reais, nem enderecos privados do ambiente.

## Estado de validacao

Codigo VB6 escrito com base no contrato estatico recuperado. Ainda requer compilacao no VB6 x86, teste em Windows com servidor SQL de laboratorio, e comparacao de round-trip com os dois EXEs. Nao declarar equivalencia runtime ate esses testes.


## Distinção importante: teste ODBC x caminho principal ADO

As funções `TestarSQLServer` dos dois módulos usam `Provider=MSDASQL;Driver={SQL SERVER};...`. Isso testa a rota OLE DB para ODBC (MSDASQL → ODBC32 → SQLSRV32).

O Main do `Sorteio.exe`, conforme REV17–REV25, configura separadamente `Provider=SQLOLEDB` no objeto `ADODB.Connection` e passa o global `StrConexao` à propriedade `ConnectionString`. A string legada começa por `driver={SQL SERVER};server=...`. A compatibilidade desse atributo extra `driver` com SQLOLEDB ainda está sendo auditada.

Portanto:
- sucesso em `TestarSQLServer` comprova somente a rota ODBC/MSDASQL;
- não comprova que a chamada Main com SQLOLEDB funcione;
- não alterar o Provider efetivo dos EXEs para MSDASQL sem decisão explícita e validação separada;
- o teste espelhando exatamente `Provider=SQLOLEDB` será adicionado após fechar a análise estática de SQLOLEDB/MSADO15.
