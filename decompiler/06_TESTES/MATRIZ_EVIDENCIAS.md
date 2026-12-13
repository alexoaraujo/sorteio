# Matriz de evidências PEOS — primeira passagem

| ID | Componente | Evidência | Resultado | Confiança | Status |
|---|---|---|---|---|---|
| E-001 | `Sorteio.exe` | PE32 x86; import `MSVBVM60.DLL`; chamadas `__vba*` | VB6 compilado nativo | Alta | PASS |
| E-002 | `Sorteio.exe` | VS_VERSION_INFO | Versão 2.04 | Alta | PASS |
| E-003 | `AlteraConfig.exe` | PE32 x86; import `MSVBVM60.DLL` | VB6 provável / runtime VB6 | Alta | PASS |
| E-004 | `AlteraConfig.exe` | Strings `META.INI`, `[Nm_Server]`, `[Nm_Database]`, `[User]`, `[Password]` | Leitura de configuração de conexão | Alta | PASS |
| E-005 | `Sorteio.exe` | Strings `SortearTodasBolas`, `SortearBola`, `SortearBolaOLD` | Nomes de rotinas de sorteio | Alta | PASS |
| E-006 | `Sorteio.exe` | Strings `matBolasSorteadas`, `QtBolaSorteada`, `NBolaAtual`, `NBolaSorteada` | Identificadores relacionados ao sorteio | Alta | PASS |
| E-007 | `Sorteio.exe` | SQL `SELECT ... FROM BolasRodada ... Fl_Cancelada = 0` | Consulta de verificação de bola por rodada | Alta | PASS |
| E-008 | `Sorteio.exe` | RPC `dbo.sp_BolaSorteada(?,?,?)` | Procedure de persistência/ação referenciada | Alta (referência); baixa (semântica) | PASS |
| E-009 | `ctrlCartela15.ocx` | TypeLib + `ctrlCartela15.metadata.txt` + `ctrlCartela15.123` | 4 métodos públicos, 8 pares Get/Let e corpos nativos listados; comportamento parcial reconstruído | Alta para nomes/VA; média para semântica | PARTIAL |
| E-010 | `ctrlPainel.ocx` | TypeLib + `ctrlPainel.metadata.txt` + `ctrlPainel.123` | 2 métodos públicos, 3 Property Let e corpos nativos listados; comportamento parcial reconstruído | Alta para nomes/VA; média para semântica | PARTIAL |
| E-015 | `ctrlCartela15.ocx` | `ctrlCartela15.123` + objdump de `Inicializa` | Zera `Me+0x58`; loops 3 x 5 formam índices 11–15, 21–25, 31–35 | Alta | PASS |
| E-016 | `ctrlPainel.ocx` | `ctrlPainel.123` + objdump de `Bola`/`ZeraPainel` | Cores CorSorteada/CorUltimaSorteada/CorNaoSorteada; último índice em `Me+0x8C`; reset 1..90 | Alta para fluxo/campos; média para slots COM | PARTIAL |
| E-011 | `Sorteio.exe` | Strings de forms/módulos | Estrutura provável do projeto | Média | INFERRED |
| E-012 | `Sorteio.exe` | Desmontagem x86 sem símbolos | Corpos-fonte de alto nível | Não recuperado | BLOCKED |
| E-013 | Banco | Nenhum MDF/LDF/script/schema no pacote | Schema e procedures do servidor | Não recuperado | BLOCKED |
| E-014 | Projeto | Nenhum `.vbp`, `.frm`, `.bas`, `.cls` | Estrutura original do projeto | Não recuperado | BLOCKED |

## Regras de interpretação

- `PASS` significa que a evidência foi localizada e registrada; não significa que o comportamento completo foi validado.
- `INFERRED` significa hipótese baseada em nomes/metadados.
- `BLOCKED` significa que os arquivos disponíveis não contêm evidência suficiente ou faltam ferramentas de descompilação adequadas.


## Evidências adicionais da segunda passagem

| ID | Componente | Evidência | Resultado | Confiança | Status |
|---|---|---|---|---|---|
| E-017 | `Sorteio.exe` | `Proc_15_20_4BC830`, loops 1..90 e 90..1, chamadas `rtcRandomize`/`rtcRandomNext` | Fisher–Yates descendente reconstruído | Alta | PASS |
| E-018 | `Sorteio.exe` | Campo `Me+0x90`, contador `Me+0x9C`, atual `Me+0xA0` | Matriz preparada e consumo sequencial ligados por estado | Alta | PASS |
| E-019 | `Sorteio.exe` | Call `0x004D13CF -> 0x0049EF10` | Consumidor chama binder ADO | Alta | PASS |
| E-020 | `Sorteio.exe` | CommandText `sp_SORTEIO`, CommandType 4, Execute em `0x0049FC95` e `0x004A08EB` | Stored procedure efetivamente chamada pelo cliente | Alta | PASS |
| E-021 | `Sorteio.exe` | Sete `CreateParameter` calls | 3 Input e 4 Output com tipos/tamanhos registrados | Alta | PASS |
| E-022 | `Sorteio.exe` | `__vbaI2Var`, `__vbaStrMove`, `__vbaBoolVar` após Execute | Copyback dos quatro parâmetros Output confirmado | Alta | PASS |
| E-023 | `Sorteio.exe` | String `sp_BolaSorteada` sem binder em `Sorteio.bas` | Referência binária sem chamada no fluxo confirmado | Alta para ausência de binder-fonte; sem prova de não uso indireto | BINARY_REFERENCE_ONLY |
| E-024 | DLL/OCX/TLB | Recursos `TYPELIB`, exports/imports PE | 20 DLL, 10 OCX e 1 TLB separado inventariados; 10 OCXs com TypeLib | Alta | PASS |
| E-025 | `ctrlCartela15.ocx` / `ctrlPainel.ocx` | TypeLibs, metadados e exports `.123` | Contratos públicos e corpos x86 disponíveis; Property Let corrigidos para um argumento; TrocaCores com oito Optional | Alta para nomes/VA; tipos ainda pendentes | PARTIAL |
| E-026 | `ctrlPainel.ocx` | Designer em `ctrlPainel.123` | 90 labels 1..90 em grade de 10 colunas x 9 linhas; legenda inicial 01..90 | Alta | PASS |
| E-027 | `ctrlCartela15.ocx` | Designer em `ctrlCartela15.123` | 15 labels em 5 colunas x 3 linhas; picFundo indexado, picSemNumero/picSorteada ocultos | Alta | PASS |
| E-028 | `ctrlCartela15.ocx` | Corpo x86 de `Sorteado` em `ctrlCartela15.123` | Máscara de 15 bits; contagem de bits; ramo adicional a partir de quatro marcas usando paleta CorArmado | Alta para máscara/limiar; média para regra de negócio | PARTIAL |
| E-029 | `ctrlCartela15.ocx` | Corpo x86 de `NumerosCartela` | SAFEARRAY de 15 posições e título Bilhete/Bilhete Nº; slot final COM ainda não nomeado | Alta para laço/título; média para chamada indireta | PARTIAL |
| E-030 | `ctrlCartela15.ocx` | Corpo x86 de `TrocaCores` | `rtcIsMissing` aplicado aos oito parâmetros; oito argumentos opcionais | Alta | PASS |
| E-031 | Ambos os controles | Comparação metadata.txt x `.123` | Cada Property Let tem um argumento explícito no export nativo; stubs atualizados sem alterar metadados brutos | Alta | PASS |
