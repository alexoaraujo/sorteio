# Engenharia reversa dos executáveis

## Sorteio.exe

- Arquivo: `Sorteio/Sorteio.exe`
- Formato: PE32 GUI x86.
- ImageBase: `0x00400000`.
- Entry point: RVA `0xCC20`, VA `0x0040CC20`.
- Versão de recurso: `2.04`.
- Timestamp PE: 2004-06-02 15:49:08.
- Runtime importado: `MSVBVM60.DLL`.
- Indicadores: chamadas `__vba*` e strings de módulos/formulários VB6.

## AlteraConfig.exe

- Arquivo: `Utilitarios/AlteraConfig.exe`
- Formato: PE32 GUI x86.
- ImageBase: `0x00400000`.
- Entry point: RVA `0x1D68`, VA `0x00401D68`.
- Versão de recurso: `1.04`.
- Timestamp PE: 2004-06-02 18:32:49.
- Runtime importado: `MSVBVM60.DLL`.
- Strings de formulário: `frmConfigura`, `Form_Load`, `cmdOk_Click`, `RecuperaRegistro`.
- Strings de configuração: `META.INI`, `[Nm_Server]`, `[Nm_Database]`, `[User]`, `[Password]`.

## Estrutura de código identificada em Sorteio.exe

Módulos/objetos:
- `RotinasSQL`
- `basRotinasBingo`
- `basSenhaMes`
- `basCONST`
- `basSORTEIO`
- `Rotinas`
- `modVBGuard`
- `envJogoBingo`
- `qryBINGO`

Formulários:
- `frmDtIniSorteio`
- `frmConfigGeralRodada`
- `frmFundo`
- `frmSelecConfig`
- `frmImgBola`
- `frmSenhaMes`
- `frmProgramacao`
- `frmSorteioRandomico`
- `frmVBGuard`

## Interpretação

A importação do runtime VB6 e os nomes internos constituem evidência forte de aplicação VB6 compilada em código nativo. Os nomes de objetos preservados no binário não permitem recuperar, por si só, a hierarquia de chamadas ou os corpos-fonte.

Não foi obtido um decompilado VB6 de alto nível. A desmontagem x86 do EXE está no ambiente de análise local; os relatórios desta branch apresentam os achados sanitizados.


## Export decompilado adicional encontrado na branch de auditoria

A branch `audit/sorteio-readonly-20261212` contém:
- `Sorteio/decompile/Sorteio.bas`: export VB6 decompilado com procedures renomeadas como `Proc_*` e variáveis locais sintéticas `var_*`.
- `Sorteio/decompile/Sorteio.txt`: mapa de objetos, eventos e endereços.
- `Sorteio/decompile/Sorteio.vdd`: projeto/metadados do VB Decompiler.

Esse material permite analisar corpos e offsets com mais profundidade do que strings isoladas. Não é o projeto VB6 original e não recupera comentários ou todos os nomes locais. Também não é output do Ghidra; Ghidra/AnalyzeHeadless ainda não foi executado.
