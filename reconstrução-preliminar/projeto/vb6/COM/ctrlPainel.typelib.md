# TypeLib — ctrlPainel.ocx

## Proveniência

- Binário: \`Sorteio/ctrlPainel.ocx\`.
- Recurso PE \`TYPELIB\`: file offset \`0xD520\`, tamanho \`2072\` bytes.
- TypeInfo principal \`_ctrlPainel\`, IID \`{2490DFF7-10CB-4411-8094-7A394BAE4669}\`, cinco FUNCINFOs.
- Interface-fonte \`__ctrlPainel\`: zero funções declaradas.

## Membros públicos

| Membro | DISPID | VtableOffset | Parâmetros |
|---|---:|---:|---|
| CorSorteada Let | 0x68030002 | 0x7A4 | ByRef Variant |
| CorUltimaSorteada Let | 0x68030001 | 0x7A8 | ByRef Variant |
| CorNaoSorteada Let | 0x68030000 | 0x7AC | ByRef Variant |
| Bola | 0x60030005 | 0x7B0 | ByRef Integer, ByRef Boolean |
| ZeraPainel | 0x60030006 | 0x7B4 | sem parâmetros |

As três propriedades de cor são somente Property Let na interface recuperada. O corpo mantém Variant e converte para valor de cor quando aplica as propriedades dos Labels.

## Comportamento e chamadores

- Bola dereferencia Integer e Boolean. O número indexa um array de 90 Labels; o flag escolhe destaque ou restauração visual.
- Campos: CorSorteada +0x3C; CorUltimaSorteada +0x5C; CorNaoSorteada +0x7C; última bola +0x8C.
- ZeraPainel percorre 1..90, restaura ForeColor/BackStyle e zera o índice da última bola. Não há evidência de que limpe Caption.
- Getter interno \`frmSorteioRandomico +0x3D0\` → Painel.
- Proc_15_21_4BCDF0 configura CorSorteada=FFFFFF, CorUltimaSorteada=FFFFFF, CorNaoSorteada=C0C0C0 e chama ZeraPainel (helper VA 004BDE58).
- Proc_15_38_4D0750 chama Bola(numero_atual, True), DISPID 0x60030005, helper VA 004D0BEB. O número vem do campo do formulário +0xA0; o segundo VARIANT é VT_BOOL=-1.
- Como as duas cores de destaque são iguais nessa configuração, a distinção entre bola corrente e anterior fica oculta.

Referências nativas: ctrlPainel.123 linhas 2189–2734; relatório geral em \`decompiler/03_PSEUDOCODIGO/CORRELACAO_CONTROLES_FRM_TYPELIB.md\`.
