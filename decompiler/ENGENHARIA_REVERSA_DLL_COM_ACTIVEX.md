# Engenharia reversa de DLLs, OCXs e interfaces COM

## Componentes próprios identificados

### ctrlCartela15.ocx

- PE32 DLL x86.
- ImageBase `0x11000000`.
- Entry point VA `0x11001344`.
- Runtime importado: `MSVBVM60.DLL`.
- Dump textual indica compilação em Native Code.
- Métodos: `Inicializa`, `TrocaCores`, `NumerosCartela`, `Sorteado`.
- Propriedades: `CorTitulo`, `CorTitulo_Fundo`, `CorPadrao_Numero`, `CorPadrao_Fundo`, `CorSorteado_Numero`, `CorSorteado_Fundo`, `CorArmado_Numero`, `CorArmado_Fundo`.

### ctrlPainel.ocx

- PE32 DLL x86.
- ImageBase `0x11000000`.
- Entry point VA `0x110011FC`.
- Runtime importado: `MSVBVM60.DLL`.
- Dump textual indica compilação em Native Code.
- Métodos: `Bola`, `ZeraPainel`.
- Propriedades: `CorSorteada`, `CorUltimaSorteada`, `CorNaoSorteada`.

## Interface COM

Os OCXs apresentam exports de servidor COM comuns: `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer` e `DllUnregisterServer`. A desmontagem dos métodos contém chamadas indiretas por vtable e tratamento de HRESULT.

## Limitações

- CLSID, IID, ProgID e DISPIDs não foram mapeados de forma completa.
- Os tipos originais dos parâmetros não estão nos dumps textuais.
- Os corpos das propriedades não foram recuperados em VB6.
- Os stubs `.cls` são documentação, não fontes originais.
- As inferências visuais estão identificadas como hipóteses.

Consulte `02_CODIGO_RECUPERADO/`, `03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md` e `08_DESASSEMBLY/`.
