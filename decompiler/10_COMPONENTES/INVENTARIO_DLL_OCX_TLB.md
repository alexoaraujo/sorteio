# Inventário aprofundado de DLL, OCX e TLB

## Escopo e método

Foram analisados estaticamente os componentes do pacote `Loto.7z` e comparados com o manifesto do repositório. Foram usados `file`, `objdump -p`, `objdump -h`, `strings`, SHA-256 e leitura de recursos PE. Nenhuma DLL/OCX foi carregada ou executada.

- 20 DLLs.
- 10 OCXs.
- 1 arquivo `.TLB` separado.
- Os componentes PE analisados são PE32/x86.
- Os 10 OCXs possuem um recurso PE denominado `TYPELIB`; nove usam formato `MSFT` e `gtdate32.ocx` usa formato `SLTG`.
- Também foram localizados recursos de TypeLib em várias DLLs, além do arquivo separado `STDOLE2.TLB`.

Os hashes e tamanhos completos estão em `00_INVENTARIO/MANIFESTO_SHA256.txt` e `00_INVENTARIO/inventario.csv`.

## DLLs (20)

| Arquivo | Papel provável / identificação estática | Evidência de import/export |
|---|---|---|
| `ASYCFILT.DLL` | OLE Automation marshaling/filter support | Importa OLE32, USER32, GDI32 e KERNEL32; exports incluem `DllCanUnloadNow` e `FilterCreateInstance`. |
| `COMCAT.DLL` | Component Categories Manager | Exports COM padrão `DllGetClassObject`, `DllRegisterServer` etc. |
| `MSDERUN.DLL` | Microsoft Data Environment Runtime | Importa OLEAUT32/OLE32; TypeLib MSFT embutida. |
| `MSSTDFMT.DLL` | Microsoft Data Formatting Object Library 6.0 | TypeLib MSFT; componente COM de formatação de dados. |
| `MSVBVM60.DLL` | Runtime Visual Basic 6 | Tabela de exports extensa no PE; duas assinaturas MSFT de TypeLib; dependência central do executável e dos controles próprios. |
| `MSVCRT.DLL` | Microsoft C Runtime | Tabela de exports extensa; depende de KERNEL32. |
| `OLEAUT32.DLL` | OLE Automation | Grande tabela de exports; contém recursos TypeLib MSFT/SLTG. |
| `OLEPRO32.DLL` | OLE Property/Type support | TypeLib SLTG; dependência de OLE32/OLEAUT32. |
| `SASMTP.dll` | ActiveX SMTP/Mail | Importa WSOCK32 e OLE; TypeLib MSFT; interface SMTP identificada por strings/TypeLib. |
| `SSPng2.dll` | Biblioteca de imagem PNG Sheridan | Exporta `SSPng01`; não apresenta o conjunto usual de quatro exports COM. |
| `ssmedt32.dll` | Sheridan Masked Edit support | PE32 DLL; imports OLE/Automation; exports COM e rotinas auxiliares. |
| `ssprn32.dll` | Sheridan printing support | Importa WINSPOOL.DRV e COMDLG32; exports COM padrão. |
| `ssr2c.dll` | Sheridan runtime/support | PE32 DLL; imports OLE/Automation e exports COM. |
| `tdbgpp.dll` | True DBGrid Pro support | PE32 DLL; exports extensos; dependências de COMCTL32/OLEAUT32. |
| `tibase6.dll` | Apex/TDB shared base runtime | PE32 DLL; dependências OLE/Automation; não tem exports nomeados no dump PE. |
| `tishare6.dll` | Apex/TDB shared library | TypeLib MSFT; exports COM padrão. |
| `todgub6.dll` | True DBGrid user/runtime support | PE32 DLL; exports COM padrão. |
| `VB6STKIT.DLL` | Visual Basic 6 Setup Toolkit | Bibliotecas de suporte à instalação VB6. |
| `mfc42.dll` | Microsoft Foundation Classes 4.2 | Tabela de exports extensa (predominantemente por ordinal); dependência MSVCRT. |
| `scrrun.dll` | Microsoft Scripting Runtime | TypeLib MSFT; exports `DLLGetDocumentation` e COM padrão. |

## OCXs (10)

| Arquivo | Identificação | TypeLib embutida |
|---|---|---|
| `SSLstBar.ocx` | Sheridan SSListBar | Sim — MSFT |
| `ctrlCartela15.ocx` | Controle próprio `ctrlCartela15` | Sim — MSFT |
| `ctrlPainel.ocx` | Controle próprio `ctrlPainel` | Sim — MSFT |
| `gtdate32.ocx` | GTMaskDate / controle de máscara de data | Sim — SLTG |
| `ssa3d30.ocx` | Sheridan Threed / controles 3D | Sim — MSFT |
| `ssdw3bo.ocx` | Sheridan Data Widgets / controles de dados | Sim — MSFT |
| `tidate6.ocx` | Apex TDBDate | Sim — MSFT |
| `tinumb6.ocx` | Apex TDBNumber | Sim — MSFT |
| `titime6.ocx` | Apex TDBTime | Sim — MSFT |
| `todg6.ocx` | Apex True DBGrid 6.0 | Sim — MSFT |

Todos os OCXs são servidores COM/ActiveX PE32 e apresentam exports padrão de registro COM, como `DllGetClassObject` e `DllRegisterServer`.

## TLB separado

- `STDOLE2.TLB`: biblioteca de tipos padrão OLE 2.0, PE32 x86 com assinatura TypeLib MSFT.
- Não é o TypeLib do aplicativo Sorteio; é uma dependência padrão de OLE Automation.

## Controles próprios

### `ctrlCartela15.ocx`

- ImageBase `0x11000000`; EntryPoint VA `0x11001344`.
- Importa `MSVBVM60.DLL`.
- Métodos públicos no dump: `Inicializa`, `TrocaCores`, `NumerosCartela`, `Sorteado`.
- Propriedades públicas: `CorTitulo`, `CorTitulo_Fundo`, `CorPadrao_Numero`, `CorPadrao_Fundo`, `CorSorteado_Numero`, `CorSorteado_Fundo`, `CorArmado_Numero`, `CorArmado_Fundo`.
- Há metadados de interface e endereços no `ctrlCartela15.txt`.

### `ctrlPainel.ocx`

- ImageBase `0x11000000`; EntryPoint VA `0x110011FC`.
- Importa `MSVBVM60.DLL`.
- Métodos públicos no dump: `Bola`, `ZeraPainel`.
- Propriedades públicas: `CorSorteada`, `CorUltimaSorteada`, `CorNaoSorteada`.
- Há metadados de interface e endereços no `ctrlPainel.txt`.

## O que esta análise recupera

- Arquitetura PE, ImageBase, EntryPoint, timestamps PE, imports e exports.
- Presença e formato de recursos TypeLib.
- Nomes públicos de classes, interfaces, métodos e propriedades quando preservados em TypeLib/dumps.
- Dependências prováveis de runtime.

## O que não recupera

- Corpos VB6/C++ originais.
- Nomes de variáveis locais e comentários de origem.
- Implementação completa dos controles de terceiros.
- Semântica de cada método COM sem análise individual de xrefs/assembly.
- Licença ou direito de redistribuição dos componentes.

A presença de uma TypeLib descreve o contrato COM; não contém o corpo da implementação. A descompilação de cada DLL/OCX exige análise por componente e, para alto nível, Ghidra/IDA ou ferramenta apropriada.
