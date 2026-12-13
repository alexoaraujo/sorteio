# TypeLib — ctrlCartela15.ocx

## Proveniência

- Binário: \`Sorteio/ctrlCartela15.ocx\`.
- Recurso PE \`TYPELIB\`: file offset \`0x10754\`, tamanho \`3532\` bytes.
- TypeInfo principal \`_ctrlCartela15\`, IID \`{0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E}\`, 20 FUNCINFOs.
- Interface-fonte \`__ctrlCartela15\`: zero funções declaradas.

## Métodos públicos

| Membro | DISPID | VtableOffset | Parâmetros |
|---|---:|---:|---|
| Inicializa | 0x60030009 | 0x7A4 | 6 × Optional ByRef Variant |
| TrocaCores | 0x6003000A | 0x7A8 | 8 × Optional ByRef Variant |
| NumerosCartela | 0x6003000D | 0x7AC | ByRef SAFEARRAY(BSTR), Integer, Optional ByRef BSTR |
| Sorteado | 0x6003000E | 0x7B0 | Long |

## Propriedades

| Propriedade | DISPID | Let slot | Get slot | Tipo |
|---|---:|---:|---:|---|
| CorTitulo | 0x68030007 | 0x7B4 | 0x7B8 | Let ByRef OLE_COLOR; Get Long |
| CorTitulo_Fundo | 0x68030006 | 0x7BC | 0x7C0 | Let ByRef OLE_COLOR; Get Long |
| CorPadrao_Numero | 0x68030005 | 0x7C4 | 0x7C8 | Let ByRef OLE_COLOR; Get Long |
| CorPadrao_Fundo | 0x68030004 | 0x7CC | 0x7D0 | Let ByRef OLE_COLOR; Get Long |
| CorSorteado_Numero | 0x68030003 | 0x7D4 | 0x7D8 | Let ByRef OLE_COLOR; Get Long |
| CorSorteado_Fundo | 0x68030002 | 0x7DC | 0x7E0 | Let ByRef OLE_COLOR; Get Long |
| CorArmado_Numero | 0x68030001 | 0x7E4 | 0x7E8 | Let ByRef OLE_COLOR; Get Long |
| CorArmado_Fundo | 0x68030000 | 0x7EC | 0x7F0 | Let ByRef OLE_COLOR; Get Long |

## Semântica

- Inicializa declara seis Optional ByRef Variant na TypeLib, mas o corpo nativo não lê os argumentos. O formulário chama com argc=0; a rotina usa as cores já armazenadas.
- TrocaCores recebe oito Optional ByRef Variant, testa parâmetros ausentes e reaplica a máscara chamando Sorteado.
- NumerosCartela recebe SAFEARRAY(BSTR) unidimensional de 15 posições, máscara Integer e BSTR opcional para identificação/título. Popula a cartela e chama Sorteado internamente.
- Sorteado recebe Long. O contador é reiniciado por grupo de cinco. Com quatro ou cinco posições marcadas no mesmo grupo, as restantes daquele grupo recebem CorArmado. Regra visual, não prova de regra de premiação.

## Chamadores no formulário

- Getter interno \`frmSorteioRandomico +0x39C\` → Bilhete.
- Proc_15_21_4BCDF0 chama \`Bilhete.Inicializa()\`, DISPID 0x60030009, helper VA 0x004BDD2F.
- Proc_15_41_4D38A0 chama \`Bilhete.NumerosCartela\`, DISPID 0x6003000D, helper VA 0x004D3C99.
- Não há chamada direta localizada para TrocaCores ou Sorteado no listing do formulário. Sorteado é chamado internamente pelo slot +0x7B0.

Referências nativas: ctrlCartela15.123 linhas 1599–3236; relatório geral em \`decompiler/03_PSEUDOCODIGO/CORRELACAO_CONTROLES_FRM_TYPELIB.md\`.
