# Estrutura provável do projeto VB6 `Sorteio`

> A estrutura abaixo foi inferida a partir de nomes embutidos no executável, recursos e controles. Não foi encontrado `.vbp`, `.frm`, `.bas` ou `.cls` original no arquivo recebido. Portanto, não se deve tratá-la como árvore original confirmada.

```text
Sorteio (VB6, compilado em código nativo)
├── Executáveis
│   ├── Sorteio.exe
│   └── Utilitarios/AlteraConfig.exe (frmConfigura; leitura de META.INI)
├── Formulários identificados (strings)
│   ├── frmDtIniSorteio
│   ├── frmConfigGeralRodada
│   ├── frmFundo
│   ├── frmSelecConfig
│   ├── frmImgBola
│   ├── frmSenhaMes
│   ├── frmProgramacao
│   ├── frmSorteioRandomico
│   └── frmVBGuard
├── Módulos / objetos identificados (strings)
│   ├── RotinasSQL
│   ├── basRotinasBingo
│   ├── basSenhaMes
│   ├── basCONST
│   ├── basSORTEIO
│   ├── Rotinas
│   ├── modVBGuard
│   ├── envJogoBingo
│   └── qryBINGO
├── Acesso a dados
│   ├── ADODB / DataEnvironment / conBingo
│   ├── comandos SQL parametrizados
│   └── procedures dbo.sp_*
├── Controles próprios / ActiveX
│   ├── ctrlCartela15.ocx
│   └── ctrlPainel.ocx
└── Controles e bibliotecas de terceiros
    ├── True DBGrid / DataWidgets
    ├── Sheridan / Threed (nomes de controle embutidos)
    ├── TDBDate / TDBTime / TDBNumber
    └── bibliotecas de suporte listadas no inventário
```

## Evidências de dependência

- `Sorteio.exe` importa `MSVBVM60.DLL`, compatível com runtime VB6.
- Strings `ADODB`, `DataEnvironment`, `DataEnvironmentTypeLib` e `conBingo` apontam para acesso a dados via ADO/Data Environment.
- Strings de controles incluem `Cartela15.ctrlCartela15`, `ctrlPainel`, `TDBGrid`, `SSOleDBCombo` e `TrueOleDBGrid60`.
- Os controles próprios são DLLs COM/ActiveX PE32 com exports padrão `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer`, `DllUnregisterServer`.

## Relações ainda não confirmadas

- A associação exata de cada formulário a um arquivo `.frm` não pode ser provada sem o projeto.
- A lista de módulos não informa ordem de compilação nem hierarquia de chamadas.
- `basSORTEIO` é um candidato provável para as rotinas de sorteio, mas o endereço e o módulo proprietário de `SortearTodasBolas` não foram mapeados.
