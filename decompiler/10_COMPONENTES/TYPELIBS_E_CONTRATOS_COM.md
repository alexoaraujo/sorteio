# TypeLibs embutidas e contratos COM

## Descoberta

A análise dos recursos PE identificou `TYPELIB` nos 10 OCXs. Nove recursos usam o formato `MSFT`; `gtdate32.ocx` usa `SLTG`. Também há TypeLibs em DLLs de runtime e terceiros: `MSDERUN.DLL`, `MSSTDFMT.DLL`, `MSVBVM60.DLL`, `OLEAUT32.DLL`, `OLEPRO32.DLL`, `SASMTP.dll`, `scrrun.dll` e `tishare6.dll`. O arquivo `STDOLE2.TLB` é uma biblioteca de tipos separada.

A extração de strings dos recursos TypeLib revelou nomes de interfaces, classes, métodos e propriedades. Isso recupera o contrato de automação, não os corpos dos métodos.

## Interfaces dos controles próprios

### ctrlCartela15

Metadados preservados no `ctrlCartela15.txt` e TypeLib:
- `Inicializa(p_CorPadrao_Numero, p_CorPadrao_Fundo, p_CorSorteado_Numero, p_CorSorteado_Fundo, p_CorArmado_Numero, p_CorArmado_Fundo)` — VA `0x1100BB40`.
- `TrocaCores(p_CorTitulo, p_CorTitulo_Fundo, p_CorPadrao_Numero, p_CorPadrao_Fundo, p_CorSorteado_Numero, p_CorSorteado_Fundo, p_CorArmado_Numero, p_CorArmado_Fundo)` — VA `0x1100BE90`.
- `NumerosCartela(p_NumerosBilhete, p_Sorteado, p_Bilhete)` — VA `0x1100C730`.
- `Sorteado(p_Numero)` — VA `0x1100CB30`.
- Propriedades de cor `CorTitulo`, `CorTitulo_Fundo`, `CorPadrao_Numero`, `CorPadrao_Fundo`, `CorSorteado_Numero`, `CorSorteado_Fundo`, `CorArmado_Numero`, `CorArmado_Fundo`.

### ctrlPainel

Metadados preservados no `ctrlPainel.txt` e TypeLib:
- `Bola(p_NumBola, p_Fl_Sorteada)` — VA `0x1100B230`.
- `ZeraPainel()` — VA `0x1100B630`.
- Propriedades `CorSorteada`, `CorUltimaSorteada`, `CorNaoSorteada`.

## TypeLibs de terceiros e runtime

| Arquivo | Contrato/identificação recuperada |
|---|---|
| `gtdate32.ocx` | `GTMaskDate`, `GTMaskDatePropPage`; TypeLib SLTG. |
| `SSLstBar.ocx` | Sheridan SSListBar; TypeLib MSFT. |
| `ssa3d30.ocx` | Sheridan Threed; inclui SSPanel e controles 3D; TypeLib MSFT. |
| `ssdw3bo.ocx` | Sheridan Data Widgets; objetos de binding/data controls; TypeLib MSFT. |
| `tidate6.ocx` | Apex TDBDate; TypeLib MSFT. |
| `tinumb6.ocx` | Apex TDBNumber; TypeLib MSFT. |
| `titime6.ocx` | Apex TDBTime; TypeLib MSFT. |
| `todg6.ocx` | Apex True DBGrid 6.0; TypeLib MSFT. |
| `SASMTP.dll` | SMTPMail/coleções de destinatários e anexos; TypeLib MSFT. |
| `MSDERUN.DLL` | Objetos de Data Environment; TypeLib MSFT. |
| `MSSTDFMT.DLL` | Microsoft Data Formatting Object Library; TypeLib MSFT. |
| `scrrun.dll` | Microsoft Scripting Runtime; TypeLib MSFT. |
| `tishare6.dll` | Biblioteca compartilhada Apex/TDB; TypeLib MSFT. |
| `OLEPRO32.DLL`, `OLEAUT32.DLL` | Bibliotecas padrão OLE/Automation; TypeLibs SLTG/MSFT. |
| `MSVBVM60.DLL` | Runtime VB6 e biblioteca de tipos do runtime. |
| `STDOLE2.TLB` | Tipos padrão OLE 2.0. |

## Observações de ABI e limites

- As assinaturas textuais não contêm os tipos originais de todos os parâmetros.
- As propriedades `Let` exibem nomes repetidos ou `Unknown` nos dumps; os stubs renomeiam parâmetros apenas para manter sintaxe e não devem ser tratados como nomes originais.
- Chamadas indiretas por vtable foram observadas nos corpos x86 dos dois controles próprios.
- O TypeLib informa nomes e contratos públicos, mas não revela a implementação interna.
- Os métodos dos controles de terceiros não foram decompilados integralmente.

## Próxima etapa para recuperação completa

1. Extrair e parsear cada TypeLib para CLSID, IID, ProgID, DISPIDs, tipo de parâmetro e eventos.
2. Correlacionar os DISPIDs/IDs de interface com as chamadas IDispatch/vtable no PE.
3. Desmontar cada método público dos dois controles próprios.
4. Analisar os controles de terceiros apenas no limite necessário para compatibilidade e integração, respeitando licenças.
5. Testar contratos COM em VM Windows isolada com os componentes originais.


## Segunda passagem — desmontagem nativa dos controles próprios

Foi gerada desmontagem x86 de faixa completa para 25 métodos/acessores públicos:
- 20 métodos/acessores de `ctrlCartela15.ocx`.
- 5 métodos/acessores de `ctrlPainel.ocx`.

O índice de endereços e limites está em `INDICE_DISASSEMBLY_CONTROLES_PROPRIOS.md`. Um suplemento ZIP com os 25 arquivos de assembly foi gerado para esta sessão.

**Status corrigido:** os corpos nativos desses 25 métodos/acessores estão disponíveis como assembly x86; a tradução completa para pseudocódigo VB6/C-like e a reconstrução de tipos/semântica ainda estão pendentes. Eventos privados desconhecidos não foram incluídos.
