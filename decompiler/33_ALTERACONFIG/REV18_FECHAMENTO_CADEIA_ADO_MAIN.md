# REV18 — Fechamento parcial da cadeia ADO em Main

Data: 2026-12-17  
Branch: decompiler  
Escopo: leitura estática do corpo recuperado de `Proc_11_16_4ACC40`; nenhuma execução do binário e nenhuma conexão a banco foram realizadas.

## 1. Resultado principal

O corpo original de `decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas`, rotina `Proc_11_16_4ACC40` (VA inicial `0x004ACC40`), contém uma sequência coerente de configuração e tentativa de abertura de uma conexão ADO:

| VA | Evidência no assembly | Leitura |
|---|---|---|
| `0x004ACCF7` | `call 00485DD0h` | Executa `IniVarConexao` antes da configuração do objeto de conexão. |
| `0x004ACD03` | `push "SQLOLEDB"` | Prepara o provider OLE DB. |
| `0x004ACD17` | `call [ecx+84h]` | Chamada COM no slot `+0x84`, com o objeto `var_D4`; recebe a string `SQLOLEDB`. Compatível com setter de Provider, pendente confirmação da interface/TypeLib. |
| `0x004ACD65–0x004ACD7B` | Lê `[004DC0ACh]`, passa o valor e chama `[ecx+24h]`. | O valor global `0x004DC0AC` é entregue ao slot `+0x24`; compatível com setter de ConnectionString. |
| `0x004ACDC3–0x004ACDE3` | Três argumentos `0xFFFFFFFF` e chamada `[eax+50h]`. | Chamada COM com três argumentos opcionais ausentes; compatível com método Open. |
| `0x004ACE24–0x004ACE41` | Getter no slot `+0x88`, resultado em `var_BC`. | Leitura de propriedade seguida de teste booleano; compatível com State. |
| `0x004ACE88` | `cmp var_BC, 0`; ramo para falha se zero. | Se a propriedade lida for State, o código trata zero como conexão não aberta e entra no ramo de falha. |

A sequência de slots e argumentos é compatível com o contrato da interface ADO Connection: Provider, ConnectionString, Open e State. A identificação semântica dos slots é uma correlação forte, mas ainda requer validação independente da interface COM associada ao objeto criado em `0x004ACCBF` (referência de classe/IID `0x00419654`).

## 2. Objeto e ordem do fluxo

O objeto é mantido em `var_D4`. Antes da sequência, Main verifica o global `0x004DC0A8`; se nulo, chama `__vbaNew2` com referência `0x00419654`, e depois copia a referência para `var_D4`.

Ordem estática observada:

1. Instancia/obtém o objeto associado ao global `0x004DC0A8`.
2. Chama `IniVarConexao`.
3. Define `SQLOLEDB` no objeto.
4. Entrega o valor global `0x004DC0AC` ao objeto.
5. Chama o método com três argumentos opcionais ausentes.
6. Consulta a propriedade no slot `+0x88`.
7. Se o resultado for zero, emite beep e a mensagem “Falha ao tentar acesso aos dados.”, depois chama `__vbaEnd`.

## 3. Reconciliação da divergência ODBC/OLE DB

A REV17 apontava aparente conflito: `IniVarConexao` monta `StrConexao` com o prefixo ODBC `driver={SQL SERVER};...`, enquanto Main prepara o provider `SQLOLEDB`.

O novo trecho mostra que os dois valores chegam ao mesmo objeto `var_D4`, em chamadas COM distintas: o literal `SQLOLEDB` no slot `+0x84`, e o global `0x004DC0AC` no slot `+0x24`. Isso elimina a hipótese de que o provider tenha sido apenas uma string observada em outro fluxo independente, mas **não resolve completamente** a compatibilidade entre o provider OLE DB e o conteúdo ODBC da string. É necessário recuperar o conteúdo exato de `0x004DC0AC` após a rotina `IniVarConexao` e confirmar se o setter/provider ou o setter/ConnectionString altera, normaliza ou rejeita a combinação.

Não se deve afirmar conexão bem-sucedida: o código contém explicitamente um ramo de falha, e a análise é estática.

## 4. Relação com o Registro

A rotina `IniVarConexao` (VA `0x00485DD0`) lê e mantém as chaves da seção `Conexao` (`User`, `Password`, `Nm_Server`, `Nm_Database`, `StrConexao`) no namespace VB6 do Registro. O global `0x004DC0AC` é consumido por Main como entrada do slot `+0x24`; a equivalência direta desse global com a variável local `StrConexao` deve ser validada no trecho completo da rotina, incluindo o destino de cada atribuição global.

O arquivo físico `meta.ini` do repositório é artificial e permanece excluído como evidência de runtime.

## 5. Limites e pendências

- Confirmar o GUID/IID referenciado por `0x00419654` e a interface do objeto `var_D4`.
- Resolver formalmente os slots `+0x84`, `+0x24`, `+0x50` e `+0x88` pela TypeLib/contrato COM, sem depender apenas da correlação de argumentos.
- Rastrear a origem e todos os escritores de `0x004DC0AC`; busca textual simples não localizou ocorrências porque os exports recuperados usam referências absolutas e o índice GitHub não retornou correspondências.
- Determinar se `StrConexao` em memória contém string ODBC, OLE DB, ou é transformada antes do setter.
- Confirmar se o estado zero representa `adStateClosed` para a interface efetivamente instanciada.
- Nenhum login, conexão SQL, leitura/escrita em banco ou alteração do Registro foi executado.

## 6. Referências primárias

- `decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas`, `Proc_11_16_4ACC40`, VA `0x004ACC40–0x004ACE88`.
- `decompiler/02_CODIGO_RECUPERADO/basRotinasBingo.bas`, `Proc_5_0_485DD0`, VA `0x00485DD0`.
- `decompiler/15_SORTEIO_EXE/02_CODIGO/INICIALIZACAO/MAIN_RECONSTRUCAO.md`.
- `decompiler/33_ALTERACONFIG/REV17_MAIN_ADO_PROVIDER_READBACK.md`.

## 7. Estado

| Questão | Estado |
|---|---|
| Main chama IniVarConexao | Confirmado estaticamente |
| Main passa `SQLOLEDB` ao objeto | Confirmado estaticamente |
| Main passa `0x004DC0AC` ao slot `+0x24` | Confirmado estaticamente |
| Chamada de abertura com três opcionais ausentes | Confirmada como chamada COM; semântica Open fortemente compatível |
| Getter e ramo de falha | Confirmados estaticamente; semântica State compatível |
| GUID/IID e nomes formais dos slots | Pendente |
| Compatibilidade final Provider/ConnectionString | Pendente |
| Conexão real bem-sucedida | Não verificada |
