# REV30-A/B — inicialização de frmConfigura e seleção de produto

Data: 2026-12-17  
Branch: `decompiler`  
Base auditada: `38295b8d7fbf585754103dd765aecc618da8fb64`  
Fonte principal: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Blob da fonte: `e65476180c7f320999b7c5a81c7363555dad4e5c`  
Relatório forense correlato: `ANALISE_FORENSE.md`, blob `65e5557350f47b47d3ff6a0e2a27872ca8ab3179`.

## 1. Resultado executivo

REV30-A e REV30-B resolvem a chamada virtual `frmConfigura.vtable+0x704`: o destino é `RecuperaRegistro`, corpo em VA `0x00408BA0` (na listagem, procedimento ainda rotulado `Proc_0_5_408BA0`). A conclusão está sustentada pela tabela de métodos de `frmConfigura` e pelos três call-sites observados:

- `Form_Load`: `0x004088F2`;
- `optLoto_Click`: `0x0040ABAB`;
- `optLotoMania_Click`: `0x0040AEAB`.

A resolução aplica-se à classe `frmConfigura`. Não deve ser confundida com o slot `+0x704` de `frmVBGuard`, cujo destino é outro método (`Proc_2_6_40CE80`, VA `0x0040CE80`).

## 2. REV30-A — cadeia de inicialização

### 2.1 Entrada e preparação VB6

`Form_Load` começa em `0x00408430`. O prólogo:
- estabelece frame e espaço local;
- registra `__vbaExceptHandler` na cadeia SEH via `FS:[0]`;
- preserva registradores;
- normaliza o argumento de instância VB6 (bit baixo separado do ponteiro);
- chama `IUnknown::AddRef` pelo slot +4 do objeto recebido;
- instala tratamento de erro VB6 por `__vbaOnError(1)`.

Isso é infraestrutura gerada pelo compilador/runtime, não lógica de negócio.

### 2.2 Recuperação de componentes e propriedades de versão

O corpo consulta objetos COM globais referenciados pelo ponteiro global `0x0040E3CC`. Quando o global está nulo, executa `__vbaNew2` com o descritor/classe em `0x00404534`; depois obtém propriedades por chamadas de interface nos offsets de vtable `+0x14`, `+0xB8`, `+0xC0) e `+0xC8`, com checagem HRESULT via `__vbaHresultCheckObj`.

Os três valores numéricos usados no título são convertidos para string com `__vbaStrI2`. A listagem não identifica de forma suficiente os nomes comerciais/semânticos dos três componentes; portanto, este relatório os denomina componente 1, 2 e 3, sem inventar nomes.

### 2.3 Montagem e atribuição do Caption

A concatenação é observável em `0x00408787`–`0x00408854`:

`Altera Configurações (` + componente1 + `.` + componente2 + `.` + componente3 + `)`

O resultado é enviado à propriedade `Caption` do formulário por chamada virtual em `0x0040885E` (slot `+0x54`), seguida de verificação HRESULT. Isso confirma que a rotina altera o título da janela com uma versão tripla.

### 2.4 Chamada final de inicialização

Em `0x004088E9`–`0x004088F8`, `Form_Load` carrega a vtable da instância e executa `call [vtable+0x704]`, passando a própria instância. Pela tabela de métodos da classe, o destino é `RecuperaRegistro` (`0x00408BA0`). Assim, a cadeia não termina no título: imediatamente depois, o formulário carrega a configuração persistida e preenche seus campos.

## 3. Resolução do slot +0x704

| Classe | Slot | Destino | VA | Call-sites relevantes |
|---|---:|---|---:|---|
| frmConfigura | +0x704 | RecuperaRegistro / `Proc_0_5_408BA0` | 00408BA0 | 004088F2, 0040ABAB, 0040AEAB |
| frmVBGuard | +0x704 | `Proc_2_6_40CE80` | 0040CE80 | 0040D299 |

A resolução do `frmConfigura` é confirmada também pela tabela de métodos consolidada na revisão posterior de `ANALISE_FORENSE.md`. O endereço +0x704 é deslocamento de método na vtable, não offset de arquivo nem identificador universal entre classes.

## 4. REV30-B — eventos de seleção

### 4.1 `optLoto_Click` — VA 0040AB30

Fluxo observado:
1. executa o prólogo VB6, instala SEH e adquire referência do objeto;
2. chama imediatamente `[vtable+0x704]` em `0x0040ABAB`, portanto reexecuta `RecuperaRegistro` sob o estado atual dos OptionButtons;
3. se a chamada retornar normalmente, salta para a saída comum;
4. no ramo de erro, grava os identificadores `frmConfigura` e `optLoto_Click`, chama `modVBGuard` em `0x0040B5D0` e despacha conforme o código de retorno do tratador;
5. os códigos 3, 4 e 5 conduzem aos ramos de tratamento/resume observados; demais códigos seguem a saída comum.

### 4.2 `optLotoMania_Click` — VA 0040AE30

O fluxo é estruturalmente paralelo:
1. prólogo e tratamento de erro VB6;
2. chamada de `[vtable+0x704]` em `0x0040AEAB`;
3. ramo de erro identifica `frmConfigura` e `optLotoMania_Click`;
4. chama `modVBGuard` em `0x0040B5D0`;
5. despacho pelos mesmos códigos 3, 4 e 5.

### 4.3 Efeito funcional da seleção

Como o primeiro controle selecionado determina o valor de produto dentro de `RecuperaRegistro`, os eventos de clique recarregam os dados associados ao produto atualmente selecionado:
- `optLoto` → namespace `LOTO`;
- `optLotoMania` → namespace `LOTOMANIA`.

O formulário declara `optLoto.Value = 255` no recurso visual, isto é, Loto aparece inicialmente marcado. O evento de clique não grava Registro: sua função observada é recarregar a configuração; a gravação ocorre em `cmdOk_Click`.

## 5. Cadeia de inicialização reconstruída

```text
VB6 cria frmConfigura
  |
  v
Form_Load (00408430)
  |
  +--> instala SEH / __vbaOnError
  |
  +--> obtém/cria objeto COM global (0040E3CC)
  |      |
  |      +--> lê três componentes numéricos de versão
  |
  +--> monta "Altera Configurações (x.y.z)"
  |
  +--> atribui Form.Caption (vtable +0x54)
  |
  +--> chama vtable +0x704
          |
          v
      RecuperaRegistro (00408BA0)
          |
          +--> determina AppName LOTO ou LOTOMANIA
          +--> GetSetting das cinco chaves Conexao
          +--> decodifica User/Password por CRIPTO
          +--> monta/substitui marcadores em StrConexao
          +--> lê as cinco chaves EMail
          +--> lê META.INI / LOTO / Cd_Cliente
          +--> atribui valores aos controles
```

Os detalhes de cada chave e de cada associação com controles permanecem sujeitos às qualificações da seção 7.

## 6. Reconstrução VB6 comportamental (não é fonte original)

```vb
Private Sub Form_Load()
    On Error GoTo TrataErro

    ' O executável obtém três valores de versão por objetos COM.
    ' Seus nomes semânticos ainda não foram demonstrados.
    Me.Caption = "Altera Configurações (" & _
                 CStr(Componente1) & "." & _
                 CStr(Componente2) & "." & _
                 CStr(Componente3) & ")"

    RecuperaRegistro
    Exit Sub

TrataErro:
    ' A implementação original encaminha o contexto ao modVBGuard.
    ' A sequência exata de argumentos deve permanecer ligada ao disassembly.
End Sub

Private Sub optLoto_Click()
    On Error GoTo TrataErro
    RecuperaRegistro
    Exit Sub
TrataErro:
    ' Encaminhamento observado ao modVBGuard.
End Sub

Private Sub optLotoMania_Click()
    On Error GoTo TrataErro
    RecuperaRegistro
    Exit Sub
TrataErro:
    ' Encaminhamento observado ao modVBGuard.
End Sub
```

Os identificadores `Componente1..3` são placeholders explicativos, não nomes originais recuperados. O pseudocódigo não reproduz a ABI VB6, os descritores COM nem o tratamento SEH integral.

## 7. Registro e campos — estado da evidência

A rotina `RecuperaRegistro` (`0x00408BA0`) lê as cinco chaves de `Conexao` por `rtcGetSetting`, com AppName escolhido entre `LOTO` e `LOTOMANIA`. Os campos internos do objeto VB6 identificados:

| Offset do objeto | Chave | Evidência |
|---:|---|---|
| +0x34 | Nm_Server | GetSetting em 00408D83; cópia em 00408D99 |
| +0x38 | Nm_Database | GetSetting em 00408E03; cópia em 00408E19 |
| +0x3C | User | GetSetting em 00408EF6; cópia em 00408F0C |
| +0x40 | Password | GetSetting em 00409006; cópia em 0040901C |
| +0x44 | StrConexao | GetSetting em 004090A3; cópia em 004090B9 |

Esses são offsets de campos da instância do formulário, não offsets de arquivo nem índices dos controles visuais.

A rotina também lê `FromName`, `FromAddress`, `RemoteHost`, `HTM` e `TXT` da seção `EMail` e obtém `Cd_Cliente` de `META.INI`, seção `LOTO`. A correlação exata de todos os getters virtuais com os nomes de controle ainda requer fechar a tabela completa de membros/índices.

## 8. Correções de auditoria

- A conclusão antiga “destino de +0x704 não provado” está superada pela tabela de métodos resolvida.
- A rotina deve ser chamada documentalmente de `RecuperaRegistro`, pois esse nome é sustentado pelo metadado/nome de erro e pelo mapeamento de método; preservar também o rótulo mecânico `Proc_0_5_408BA0` para rastreabilidade.
- `META.INI` é AppName do Registro VB6 nas chamadas observadas; não prova abertura do arquivo físico `meta.ini`.
- `CRIPTO` é XOR reversível/ofuscação, não criptografia segura. Os campos +0x3C e +0x40 são transformados antes da persistência e revertidos na recuperação.
- Não reproduzir credenciais nem defaults sensíveis embutidos no executável ou em arquivos versionados.

## 9. Pendências para REV30-C/D

1. Fechar o mapa de todos os índices de controles usados pelos getters/setters virtuais e ligá-los aos nomes dos controles declarados no `.frm`.
2. Extrair integralmente os cinco defaults de configuração sem expor segredo; comparar os valores por hash/placeholder e validar tipos VB Variant/BSTR.
3. Enumerar todos os argumentos de cada `rtcGetSetting`, inclusive defaults e a seleção do AppName.
4. Reconstruir os cinco campos EMail e a leitura de `Cd_Cliente`.
5. Completar o fluxo de erro de `RecuperaRegistro` e o mapeamento do corpo `0x0040B130`.
6. Avançar para `cmdOk_Click`: confirmação, transformação CRIPTO de User/Password, substituição dos quatro marcadores, gravação das cinco chaves Conexao, metadados condicionais META.INI, cinco chaves EMail e mensagem final.
7. Validar o comportamento em VM Windows isolada, sem conectar a banco real e sem usar credenciais de produção.

## 10. Estado do marco

- REV30-A — **STATICALLY RESOLVED**: cadeia Form_Load → slot +0x704 → RecuperaRegistro, título e propriedades de versão.
- REV30-B — **STATICALLY RESOLVED**: ambos os eventos de seleção chamam RecuperaRegistro e possuem encaminhamento de erro para modVBGuard.
- Equivalência de execução — **NOT VERIFIED**.
- Projeto VB6 recompilável — **NOT VERIFIED**.
- Banco de dados real — **NOT TESTED**.
