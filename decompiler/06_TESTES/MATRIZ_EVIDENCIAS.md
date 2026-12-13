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
| E-009 | `ctrlCartela15.ocx` | `ctrlCartela15.txt` | Assinaturas públicas e endereços de métodos | Alta para nomes/endereço; baixa para tipos/corpos | PASS |
| E-010 | `ctrlPainel.ocx` | `ctrlPainel.txt` | Assinaturas públicas e endereços de métodos | Alta para nomes/endereço; baixa para tipos/corpos | PASS |
| E-015 | `ctrlCartela15.ocx` | Desmontagem de `Inicializa` | Loops aninhados com índices 11–15, 21–25, 31–35 | Alta para aritmética; média para interpretação como células | PASS |
| E-016 | `ctrlPainel.ocx` | Desmontagem de `Bola` | Ramificação baseada em `p_Fl_Sorteada` e chamadas COM | Alta para fluxo; baixa para semântica visual | PASS |
| E-011 | `Sorteio.exe` | Strings de forms/módulos | Estrutura provável do projeto | Média | INFERRED |
| E-012 | `Sorteio.exe` | Desmontagem x86 sem símbolos | Corpos-fonte de alto nível | Não recuperado | BLOCKED |
| E-013 | Banco | Nenhum MDF/LDF/script/schema no pacote | Schema e procedures do servidor | Não recuperado | BLOCKED |
| E-014 | Projeto | Nenhum `.vbp`, `.frm`, `.bas`, `.cls` | Estrutura original do projeto | Não recuperado | BLOCKED |

## Regras de interpretação

- `PASS` significa que a evidência foi localizada e registrada; não significa que o comportamento completo foi validado.
- `INFERRED` significa hipótese baseada em nomes/metadados.
- `BLOCKED` significa que os arquivos disponíveis não contêm evidência suficiente ou faltam ferramentas de descompilação adequadas.
