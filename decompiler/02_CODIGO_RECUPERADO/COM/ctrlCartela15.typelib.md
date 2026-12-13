# ctrlCartela15.ocx — contrato COM recuperado

- PE32 x86; file version 1.01; ProductName ctrlCartela15; CompanyName Meta.
- TypeLib MSFT Cartela15 5.0, LCID 1033, 3 TypeInfos.
- LIBID {F58E820D-BB1C-40E4-8223-6BC5DDE1E398}
- Coclass ctrlCartela15 CLSID {A727D19C-D32F-49BD-B7AB-F66430D7DAFA}
- Dispatch interface _ctrlCartela15 IID {0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E}, 20 funcs.
- Source/event interface __ctrlCartela15 IID {E4049465-83C2-45B3-B5D5-6C440FDBBD6A}, 0 funcs.

## API publica reconstruida

- Metodos: Inicializa (6 argumentos), TrocaCores (8), NumerosCartela (3),
  Sorteado (1).
- Propriedades: CorTitulo, CorTitulo_Fundo, CorPadrao_Numero,
  CorPadrao_Fundo, CorSorteado_Numero, CorSorteado_Fundo,
  CorArmado_Numero, CorArmado_Fundo.
- Total: 4 metodos + 8 pares Property Get/Let = 20 funcoes no TypeLib.

Enderecos no stub existente:
- Inicializa 0x1100BB40; TrocaCores 0x1100BE90.
- NumerosCartela 0x1100C730; Sorteado 0x1100CB30.
- Propriedades: 0x1100D3C0 a 0x1100DCB0 (ver ctrlCartela15.assinaturas.cls).

A form frmSorteioRandomico instancia Cartela15.ctrlCartela15 como Bilhete.
Nao ha corpo nativo recuperado. O dump textual ctrlCartela15.txt nao consta
em Sorteio/main; os tipos Variant e nomes sinteticos do stub sao placeholders.


## Revisão do binário — 2026-12-13

A inspeção PE confirmou PE32 x86, import de MSVBVM60.DLL e referências UserControl/VB6.OLB. O controle Meta é VB6 UserControl. Os dumps `.123`, `.ctx` e `.assinaturas.cls` continuam sendo a evidência disponível para os vinte membros; a tradução nativa completa ainda está pendente. Ver [RECUPERACAO_CODIGO_NATIVO.md](RECUPERACAO_CODIGO_NATIVO.md).

## Revisão nativa dos controles Meta — 2026-12-13

Consultar [reconstrução nativa e referências cruzadas](RECONSTRUCAO_NATIVA_XREFS_META.md). Os quatro dumps (Bola, ZeraPainel, NumerosCartela e Sorteado) têm 1.635 endereços associados aos bytes PE originais; não constituem nova decodificação independente nem fontes VB6 originais. O slot _Label +0x144 corresponde a BackStyle (short), por correlação com IID e IDL externa. O limiar visual de quatro marcações em Sorteado é por grupo de cinco posições. Os callsites individuais no EXE permanecem pendentes; o designer do formulário confirma as duas instâncias.


## Contrato confirmado diretamente no MSFT

[TYPELIB_MEMBROS_META.csv](TYPELIB_MEMBROS_META.csv): 20 registros. Inicializa/TrocaCores = Variant opcionais ByRef; NumerosCartela = SAFEARRAY(BSTR) ByRef, Integer ByVal e String ByRef (flag optional); Sorteado = Long ByVal; propriedades = OLE_COLOR. Slot 0x7B0 = Sorteado. A análise anterior de tipos desconhecidos foi superada. [Referências cruzadas e fontes](CONTRATOS_XREFS_E_FONTES_META.md).
