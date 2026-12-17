# REV21 — identificação da coclasse e rastreamento dos caminhos de conexão

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: somente `Sorteio.exe` e `AlteraConfig.exe`.  
Método: leitura estática dos fontes recuperados, desmontagem PE já versionada, contratos da TypeLib ADO 2.5 e metadados do projeto. Nenhum executável foi iniciado; nenhum COM foi ativado; nenhum Registro foi alterado; nenhuma conexão SQL foi tentada.

## 1. Resultado executivo

- A cadeia de consumo de conexão no Sorteio está confirmada: `Main` chama `IniVarConexao`, define Provider `SQLOLEDB`, atribui o global `0x004DC0AC` a `ConnectionString`, chama `Connection15.Open` e consulta `State`.
- O slot `+0x50` é `Connection15.Open`; os quatro argumentos físicos foram ordenados. `Options=-1`; ConnectionString, UserID e Password são Variant Missing.
- Os dois caminhos de `IniVarConexao` foram separados: construção quando `StrConexao` está vazia e atualização em memória quando ela já existe.
- A atualização do caminho não vazio procura os valores atuais de User e Password dentro da string existente e os substitui pelas saídas de CRIPTO. Não procura literalmente os tokens `UID=` e `PWD=`; essa descrição anterior deve ser corrigida.
- AlteraConfig grava cinco chaves de conexão na seção `Conexao`, sob AppName selecionado entre `LOTO` e `LOTOMANIA`.
- **A coclasse ainda não foi identificada de forma certificável.** `0x00419654` é argumento de descritor para `__vbaNew2`, não um CLSID literal demonstrado. `0x00418F44` é usado como ponteiro de IID/identificador em verificações HRESULT, mas seu conteúdo não foi decodificado nesta revisão.

## 2. Criação do objeto e limites de identificação

Em `qryBINGO.bas`, `Main` (VA `0x004ACC40`), o código testa o global `0x004DC0A8`; quando nulo, empilha o endereço do global e `0x00419654`, e chama `__vbaNew2` (VA `0x004ACCBE` no mapa PE). Depois copia a referência global para variável local e prossegue com os membros ADO.

O mesmo par global/descritor `0x004DC0A8 / 0x00419654` aparece em diversos outros procedimentos de `qryBINGO.bas`. Isso confirma reutilização de uma mesma classe/descritor VB6 pelo módulo, mas não revela por si só a identidade da classe concreta.

### 2.1 Evidência de projeto

`decompiler/02_CODIGO_RECUPERADO/Project.vbp` lista referências explícitas a:
- OLE Automation / `STDOLE2.TLB`;
- DERuntime / `MSDERUN.DLL`.

Não há uma linha explícita de referência ADO nesse arquivo VBP recuperado. O projeto contém objetos do runtime DERuntime, e o PE tem registro de DataEnvironment com CLSID `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E`, mas essa evidência contextual **não** prova que esse CLSID seja o objeto criado em `0x00419654`.

### 2.2 IID de Connection15 versus CLSID

A TypeLib ADO 2.5 confirma que o IID de `Connection15` é `00000515-0000-0010-8000-00AA006D2EA4`. Os offsets de vtable usados no Main correspondem a essa interface:
- `+0x84`: Provider put;
- `+0x24`: ConnectionString put;
- `+0x50`: Open;
- `+0x88`: State get.

Esse IID identifica a interface utilizada pelo receptor, não sua coclasse. Não converter o IID em CLSID nem declarar que o descritor interno é o CLSID sem extrair e validar a estrutura de classe em torno de `0x00419654`.

### 2.3 Referência usada pelo verificador HRESULT

O Main empilha `0x00418F44` em verificações de falha dos quatro membros ADO. A repetição sustenta que o endereço é usado como referência de interface/identificador para `__vbaHresultCheckObj`, mas o conteúdo da estrutura apontada não está disponível no recorte textual atual. Não associar definitivamente esse ponteiro ao IID `Connection15` sem ler os bytes originais e confirmar a estrutura GUID.

## 3. Ordem física dos argumentos de Open

Recorte PE em `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_B_2.txt`:

```asm
004ACDC3 6AFF          push -1
004ACDC5 68588F4100    push 00418F58
004ACDCA 68588F4100    push 00418F58
004ACDCF 68588F4100    push 00418F58
004ACDD4 ...           prepara receptor
004ACDE3 FF5050        call [eax+50h]
```

Como os argumentos são empilhados da direita para a esquerda, a ordem lógica é:

| Parâmetro ADO | Argumento físico | Interpretação |
|---|---|---|
| ConnectionString | `0x00418F58` | Variant Missing |
| UserID | `0x00418F58` | Variant Missing |
| Password | `0x00418F58` | Variant Missing |
| Options | `-1` | valor explícito |

A ConnectionString já havia sido atribuída pelo setter em `0x004ACD7B`; portanto, a chamada Open não fornece outra string nem credenciais explícitas. O `-1` ocupa a posição de Options.

## 4. Caminho A — StrConexao vazia: construção e persistência

Em `basRotinasBingo.bas`, `IniVarConexao` (VA `0x00485DD0`):

1. Define AppName global `0x004DC0C4` como `LOTO` se estiver vazio.
2. Lê `User` e `Password` da seção `Conexao`.
3. Quando User/Password estão vazios, aplica CRIPTO aos valores padrão e grava os resultados em `User` e `Password`. Os valores de credencial não são reproduzidos neste relatório.
4. Lê `Nm_Server`; se vazio, define e persiste o default codificado no executável.
5. Lê `Nm_Database`; se vazio, define e persiste o default codificado no executável.
6. Lê `StrConexao` para o global `0x004DC0AC`.
7. Se a string estiver vazia, concatena:
   - prefixo `driver={SQL SERVER};server=`;
   - valor de `Nm_Server`;
   - `;UID=` + User;
   - `;PWD=` + Password;
   - `;database=` + `Nm_Database`.
8. Move o resultado para `0x004DC0AC` e grava a chave `StrConexao` em `Conexao`.

Endereços-chave:
- `0x004860C5`: GetSetting User;
- `0x00486133`: GetSetting Password;
- `0x004862CF`: GetSetting Nm_Server;
- `0x0048638F`: GetSetting Nm_Database;
- `0x00486450`: GetSetting StrConexao;
- `0x00486496–0x00486555`: montagem da string;
- `0x00486589–0x004865A0`: SaveSetting StrConexao.

A string montada tem sintaxe iniciada por `driver={SQL SERVER}`, enquanto Main também define Provider `SQLOLEDB`. O código demonstra que ambos são enviados ao objeto; não demonstra, sem execução controlada, como o provider interpreta essa combinação.

## 5. Caminho B — StrConexao já preenchida: substituição em memória

Se `StrConexao` não estiver vazia, o fluxo salta para `0x0048673B` e não entra no bloco de montagem do caminho A.

O caminho existente:
1. Converte temporariamente a ConnectionString e o valor User para maiúsculas.
2. Procura a ocorrência do valor atual de User dentro da string.
3. Se encontrada, reconstrói a string preservando o prefixo e sufixo e substituindo a ocorrência por `CRIPTO(User)`.
4. Repete o procedimento com Password: procura o valor atual de Password dentro da string e, se encontrado, substitui-o por `CRIPTO(Password)`.
5. Aplica CRIPTO aos globais User e Password para uso subsequente.
6. Mantém a string resultante no global `0x004DC0AC`.

**Correção importante:** a busca não é por literais `UID=` e `PWD=`; ela procura os próprios valores de User e Password dentro da ConnectionString. O algoritmo usa posição e comprimento dos valores para preservar as partes adjacentes.

O fluxo não vazio termina em `0x00486E0C` sem uma chamada `rtcSaveSetting` para persistir a ConnectionString modificada. Na evidência estática deste procedimento, a persistência de `StrConexao` está no caminho de construção da string vazia; a transformação do caminho preexistente é apenas em memória.

## 6. AlteraConfig — produtor das chaves

No `cmdOk_Click` de `frmConfigura.frm`:
- O código obtém um booleano de uma propriedade do formulário/objeto.
- Usa `rtcImmediateIf` para selecionar AppName `LOTOMANIA` ou `LOTO`.
- A string selecionada é guardada em `var_24` e aparece na confirmação “Atualiza configurações do [AppName] ?”.
- Após confirmação, usa `rtcSaveSetting` com Section `Conexao` para gravar as cinco chaves:
  - `Nm_Server` (VA `0x00407A22–0x00407A30`);
  - `Nm_Database` (`0x00407ACD–0x00407ADB`);
  - `User` (`0x00407AFD–0x00407B0F`);
  - `Password` (`0x00407B1F–0x00407B31`);
  - `StrConexao` (`0x00407B3E–0x00407B53`).

A ordem física de argumentos do `rtcSaveSetting` é Setting, Key, Section, AppName. Portanto, o `var_24` selecionado é o AppName da persistência. O código também atualiza os placeholders `[Nm_Server]`, `[Nm_Database]`, `[User]` e `[Password]` na string de configuração antes de gravar.

A seleção LOTO/LOTOMANIA no AlteraConfig não prova que o Sorteio selecione ambos: em `IniVarConexao`, o fallback explícito de `0x004DC0C4` é `LOTO`; outro produtor/atribuição desse global no Sorteio não foi demonstrado nesta revisão.

## 7. Cadeia integrada observada

```text
AlteraConfig
  -> seleciona AppName LOTO ou LOTOMANIA
  -> SaveSetting(AppName, Conexao, cinco chaves)
       |
       v
Registro VB6 por usuário
       |
       v
Sorteio.Main
  -> IniVarConexao
       -> lê User / Password / Nm_Server / Nm_Database / StrConexao
       -> constrói string se StrConexao vazia
       -> ou atualiza credenciais em memória se já preenchida
       -> publica resultado em 0x004DC0AC
  -> Provider = SQLOLEDB
  -> ConnectionString = 0x004DC0AC
  -> Open(Missing, Missing, Missing, -1)
  -> State
  -> se State = 0, ramo de falha de acesso
```

## 8. Matriz de evidência e pendências

| Item | Estado REV21 | Evidência / próximo critério |
|---|---|---|
| Quatro slots ADO do Main | Confirmado | TypeLib ADO 2.5 + PE |
| Argumentos de Open | Confirmado | Ordem física de pushes e assinatura de quatro argumentos |
| Origem de ConnectionString | Confirmado | GetSetting/concatenação/SaveSetting em IniVarConexao |
| Caminho StrConexao vazia | Confirmado | Montagem completa e persistência |
| Caminho StrConexao existente | Confirmado estaticamente | Busca e substituição de User/Password; persistência não observada |
| Escritas AlteraConfig | Confirmado | Cinco SaveSetting na seção Conexao |
| Seleção AppName AlteraConfig | Confirmado | rtcImmediateIf com LOTO/LOTOMANIA |
| CLSID/coc lasse do objeto global | Pendente | Decodificar descritor em 0x00419654 e tabela de classes VB6 |
| IID apontado por 0x00418F44 | Pendente | Ler bytes originais do PE e validar GUID |
| Compatibilidade Provider/ConnectionString | Pendente | Prova em harness isolado, sem banco de produção |
| Conexão SQL real | Não testada | Não executar nesta revisão |

## 9. Próximas ações P0

1. Obter bytes originais do PE na região de dados de `0x00418F44` e `0x00419654`, correlacionando RVAs, seção e offsets do arquivo.
2. Decodificar a estrutura VB6 que `__vbaNew2` recebe e identificar se ela contém CLSID, IID, TypeInfo ou outro descriptor; seguir o ponteiro interno antes de atribuir coclasse.
3. Confirmar se `0x00418F44` aponta para o IID `Connection15` ou outro contrato de interface.
4. Mapear todas as atribuições e produtores do global `0x004DC0A8`, distinguindo instância da conexão e referências auxiliares.
5. Criar harness sem rede e sem banco para validar a semântica do par Provider/ConnectionString e a chamada Open, apenas com provider isolado/falso quando tecnicamente possível.

## 10. Limites

Esta revisão é análise estática. Não comprova credenciais válidas, conexão SQL, disponibilidade de servidor, sucesso de autenticação, leitura/escrita no banco, compatibilidade operacional de provider nem equivalência binária da rotina CRIPTO. Nenhum valor sensível é publicado. O arquivo físico `meta.ini` artificial previamente criado no projeto não é evidência de configuração original e não foi usado.
