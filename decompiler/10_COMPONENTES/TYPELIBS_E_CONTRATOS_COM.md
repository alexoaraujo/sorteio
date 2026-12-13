# TypeLibs embutidas e contratos COM

## Descoberta

A análise dos recursos PE identificou `TYPELIB` nos 10 OCXs. Nove recursos usam o formato `MSFT`; `gtdate32.ocx` usa `SLTG`. Também há TypeLibs em DLLs de runtime e terceiros: `MSDERUN.DLL`, `MSSTDFMT.DLL`, `MSVBVM60.DLL`, `OLEAUT32.DLL`, `OLEPRO32.DLL`, `SASMTP.dll`, `scrrun.dll` e `tishare6.dll`. O arquivo `STDOLE2.TLB` é uma biblioteca de tipos separada.

A extração de strings dos recursos TypeLib revelou nomes de interfaces, classes, métodos e propriedades. Isso recupera o contrato de automação, não os corpos dos métodos.

## Interfaces dos controles próprios

### ctrlCartela15

Metadados preservados em `ctrlCartela15.metadata.txt`, TypeLib e export nativo `ctrlCartela15.123`:
- `Inicializa(p_CorPadrao_Numero, p_CorPadrao_Fundo, p_CorSorteado_Numero, p_CorSorteado_Fundo, p_CorArmado_Numero, p_CorArmado_Fundo)` — VA `0x1100BB40`.
- `TrocaCores(p_CorTitulo, p_CorTitulo_Fundo, p_CorPadrao_Numero, p_CorPadrao_Fundo, p_CorSorteado_Numero, p_CorSorteado_Fundo, p_CorArmado_Numero, p_CorArmado_Fundo)` — VA `0x1100BE90`.
- `NumerosCartela(p_NumerosBilhete, p_Sorteado, p_Bilhete)` — VA `0x1100C730`.
- `Sorteado(p_Numero)` — VA `0x1100CB30`.
- Propriedades de cor `CorTitulo`, `CorTitulo_Fundo`, `CorPadrao_Numero`, `CorPadrao_Fundo`, `CorSorteado_Numero`, `CorSorteado_Fundo`, `CorArmado_Numero`, `CorArmado_Fundo`.

### ctrlPainel

Metadados preservados em `ctrlPainel.metadata.txt`, TypeLib e export nativo `ctrlPainel.123`:
- `Bola(p_NumBola, p_Fl_Sorteada)` — VA `0x1100B230`.
- `ZeraPainel()` — VA `0x1100B630`.
- Propriedades `CorSorteada`, `CorUltimaSorteada`, `CorNaoSorteada`.


## Comportamento interno parcialmente correlacionado — 2026-12-13

A análise dos exports `.123` e dos excertos objdump recuperou mais do que os nomes do contrato:

- `ctrlPainel.Bola`: testa `p_Fl_Sorteada`, aplica a paleta `CorUltimaSorteada` ao índice atual, reclassifica a bola anteriormente armazenada com `CorSorteada` (sem reset explícito do slot booleano `+0x144` nesse ramo), e guarda o índice atual em `Me+0x8C`. O ramo zero usa `CorNaoSorteada`. O slot booleano COM `+0x144` recebe 1/0 conforme o ramo, mas seu nome não foi identificado; não atribuir a `Font.Bold` sem mapear a TypeLib/vtable.
- `ctrlPainel.ZeraPainel`: zera `Me+0x8C`, percorre 1..90 e restaura a cor de não sorteada.
- `ctrlCartela15.Inicializa`: percorre 3 grupos x 5 posições, formando índices 11..15, 21..25 e 31..35; zera `Me+0x58`.
- `ctrlCartela15.NumerosCartela`: lê um SAFEARRAY de 15 posições, monta o título "Bilhete" ou "Bilhete Nº " + identificador e encaminha o argumento `p_Sorteado` por chamada COM indireta.
- `ctrlCartela15.Sorteado`: interpreta `p_Numero` como máscara de 15 bits; quando quatro ou mais bits estão marcados, uma passagem adicional usa a paleta `CorArmado` nas posições não marcadas.

O documento `03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md` registra offsets, designer, evidências e limites. A presença de chamadas COM/vtable não basta para nomear todos os membros; ainda falta mapear slots para DISPIDs/propriedades e confirmar a semântica de "armado" com os chamadores.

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
- Os metadados brutos exibem nomes repetidos ou `Unknown` em Property Let. A listagem nativa `.123` mostra um único argumento explícito por Let (epílogo `retn 8h`); os stubs foram corrigidos para um parâmetro de valor. Tipos e convenção ByVal/ByRef continuam não recuperados.
- `ctrlCartela15.TrocaCores` testa `rtcIsMissing` para os oito argumentos; os oito são opcionais no stub documental.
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

## Terceira passagem — contratos e chamadores confirmados (2026-12-13)

TypeLibs extraídas dos recursos MSFT dos OCXs, incluindo MemberID/DISPID, NameOffset, VtableOffset e ParamInfo.

- ctrlCartela15: Inicializa 60030009/+07A4; TrocaCores 6003000A/+07A8; NumerosCartela 6003000D/+07AC; Sorteado 6003000E/+07B0; propriedades 68030007..68030000.
- ctrlPainel: CorSorteada 68030002/+07A4; CorUltimaSorteada 68030001/+07A8; CorNaoSorteada 68030000/+07AC; Bola 60030005/+07B0; ZeraPainel 60030006/+07B4.
- Chamadores identificados: Proc_15_21, Proc_15_38 e Proc_15_41.
- Assinaturas corrigidas nos .assinaturas.cls e documentos TypeLib.
- Relatório: \`decompiler/03_PSEUDOCODIGO/CORRELACAO_CONTROLES_FRM_TYPELIB.md\`.
- Bytes: \`decompiler/08_DESASSEMBLY/XREF_META_DISPID_EXE.csv\`.
- Ferramenta: \`decompiler/14_FERRAMENTAS/analisar_typelib_msft.py\`.
