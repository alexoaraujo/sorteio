# Correlação dos controles ActiveX com frmSorteioRandomico.frm e TypeLibs

Data: 2026-12-13  
Branch de evidência: \`decompiler\`

## 1. Fontes primárias

- \`Sorteio/ctrlCartela15.ocx\`: recurso PE TYPELIB no offset \`0x10754\`, tamanho \`3532\` bytes.
- \`Sorteio/ctrlPainel.ocx\`: recurso PE TYPELIB no offset \`0xD520\`, tamanho \`2072\` bytes.
- \`decompiler/02_CODIGO_RECUPERADO/ctrlCartela15.123\` e \`ctrlPainel.123\`: métodos nativos e handlers privados.
- \`decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm\`: chamadores e montagem de VARIANTARGs.
- \`decompiler/08_DESASSEMBLY/XREF_META_DISPID_EXE.csv\`: bytes dos sete pushes de DISPID e dos respectivos helpers runtime.
- Referência VB6.OLB IDL: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a.

## 2. Associação dos objetos do formulário

| Getter interno | Objeto | Evidência |
|---|---|---|
| \`frmSorteioRandomico +0x39C\` | \`Bilhete\` / \`ctrlCartela15\` | O objeto recebe DISPIDs 60030009 e 6003000D, mapeados na TypeLib como Inicializa e NumerosCartela. |
| \`frmSorteioRandomico +0x3D0\` | \`Painel\` / \`ctrlPainel\` | O objeto recebe DISPIDs 68030002/1/0 e 60030006/05, mapeados como propriedades, ZeraPainel e Bola. |

Os controles estão declarados no designer como \`Cartela15.ctrlCartela15 Bilhete\` e \`Painel.ctrlPainel Painel\`.

## 3. Chamadas recuperadas

| Procedimento | Ação | DISPID | argc | Push VA | Helper VA |
|---|---|---:|---:|---:|---:|
| Proc_15_21_4BCDF0 | Bilhete.Inicializa() | 60030009 | 0 | 004BDD0F | 004BDD2F |
| Proc_15_21_4BCDF0 | Painel.CorSorteada=&HFFFFFF | 68030002 | — | 004BDD9D | 004BDDA9 |
| Proc_15_21_4BCDF0 | Painel.CorUltimaSorteada=&HFFFFFF | 68030001 | — | 004BDDE7 | 004BDDF3 |
| Proc_15_21_4BCDF0 | Painel.CorNaoSorteada=&HC0C0C0 | 68030000 | — | 004BDE31 | 004BDE3D |
| Proc_15_21_4BCDF0 | Painel.ZeraPainel() | 60030006 | 0 | 004BDE4C | 004BDE58 |
| Proc_15_38_4D0750 | Painel.Bola(numero_atual, True) | 60030005 | 2 | 004D0BCB | 004D0BEB |
| Proc_15_41_4D38A0 | Bilhete.NumerosCartela(array15, mask, bilhete) | 6003000D | 3 | 004D3C79 | 004D3C99 |

Bytes confirmados no EXE em \`XREF_META_DISPID_EXE.csv\`:
- Push de método: \`68 xx 00 03 60\`; push de propriedade: \`68 xx 00 03 68\`.
- \`__vbaLateIdCall\`: \`FF 15 44 10 40 00\`.
- \`__vbaLateIdSt\`: \`FF 15 7C 13 40 00\`.

## 4. Contratos COM recuperados

### ctrlCartela15

| Membro | DISPID | Slot | Parâmetros |
|---|---:|---:|---|
| Inicializa | 60030009 | 07A4 | 6 × Optional ByRef Variant |
| TrocaCores | 6003000A | 07A8 | 8 × Optional ByRef Variant |
| NumerosCartela | 6003000D | 07AC | ByRef SAFEARRAY(BSTR), Integer, Optional ByRef BSTR |
| Sorteado | 6003000E | 07B0 | Long |

Propriedades: CorTitulo (68030007), CorTitulo_Fundo (68030006), CorPadrao_Numero (68030005), CorPadrao_Fundo (68030004), CorSorteado_Numero (68030003), CorSorteado_Fundo (68030002), CorArmado_Numero (68030001), CorArmado_Fundo (68030000). Property Let recebe OLE_COLOR por referência; Property Get retorna Long.

### ctrlPainel

| Membro | DISPID | Slot | Parâmetros |
|---|---:|---:|---|
| CorSorteada Let | 68030002 | 07A4 | ByRef Variant |
| CorUltimaSorteada Let | 68030001 | 07A8 | ByRef Variant |
| CorNaoSorteada Let | 68030000 | 07AC | ByRef Variant |
| Bola | 60030005 | 07B0 | ByRef Integer, ByRef Boolean |
| ZeraPainel | 60030006 | 07B4 | nenhum |

## 5. Argumentos e estados transferidos

### Bilhete.Inicializa

A TypeLib declara seis Optional ByRef Variant, mas o corpo nativo não lê os argumentos. O formulário passa argc=0. A inicialização usa as propriedades de cor que já estão armazenadas no próprio controle.

### Painel.Bola

O formulário constrói dois VARIANTs:
- primeiro: VT_I2, valor derivado do campo do formulário em \`+0xA0\`;
- segundo: VT_BOOL, valor \`-1\` (True).

A implementação do OCX dereferencia Integer e Boolean. O número indexa um array de 90 Labels. O ramo True destaca a bola corrente e trata a anterior separadamente; o ramo False restaura a apresentação da bola indicada.

### Bilhete.NumerosCartela

O chamador constrói:
- \`VT_ARRAY | VT_BYREF | VT_BSTR\`: SAFEARRAY unidimensional com 15 BSTRs;
- \`VT_BYREF | VT_I2\`: máscara Integer;
- \`VT_BYREF | VT_BSTR\`: identificador/título opcional.

O controle popula os 15 elementos e chama \`Sorteado\` internamente pelo slot \`+0x7B0\`. A TypeLib confirma que \`+0x7B0\` é Sorteado, DISPID 6003000E.

## 6. CorArmado: regra por grupo

A rotina Sorteado percorre três grupos de cinco posições. O contador de marcas é zerado ao iniciar cada grupo. Se quatro ou cinco posições do mesmo grupo estão marcadas:
- posições marcadas usam CorSorteado;
- posições não marcadas desse grupo usam CorArmado.

O limiar não é uma contagem global de quatro posições em toda a cartela. É uma condição de renderização por grupo/linha. Não foi demonstrado que essa condição, por si só, determine ganhador ou pagamento.

## 7. Membros COM dos controles visuais internos

| Slot | Interface/objeto | Membro | Observação |
|---:|---|---|---|
| +0x40 | array de controles | Item(Index) | Inferência forte pelo índice passado e objeto retornado; IID_NULL no padrão de chamada |
| +0x54 | _Label | Caption put | Texto do Label |
| +0x64 | _Label | BackColor put | Cor de fundo do Label |
| +0x6C | _Label | ForeColor put | Cor do texto |
| +0x144 | _Label | BackStyle put | Estilo/transparência do fundo |
| +0x54 | _PictureBox | BackColor put | Cor de fundo do PictureBox |
| +0x64 | _PictureBox | Picture putref | Imagem do PictureBox |
| +0x6C | _PictureBox | ForeColor put | Cor de primeiro plano |

A ordem de membros e o alias OLE_COLOR foram conferidos contra o IDL de VB6.OLB indicado nas fontes. O slot +0x40 permanece como inferência forte do accessor do array de controles.

## 8. Eventos privados do UserControl

- \`UserControl_UnknownEvent_7\`: Resize, ordinal 7 da interface padrão UserControlEvents.
- \`UserControl_UnknownEvent_17\`: Initialize, ordinal 0x17/23 da interface padrão UserControlEvents.
- \`UserControl_UnknownEvent_1F\`: WriteProperties, classificado pelo corpo que chama PropertyBag.WriteProperty no slot +0x20.
- \`UserControl_UnknownEvent_20\`: ReadProperties, classificado pelo corpo que chama PropertyBag.ReadProperty no slot +0x1C.

Os handlers privados não são eventos exportados pelo source interface do OCX: \`__ctrlCartela15\` e \`__ctrlPainel\` continuam com zero métodos declarados.

## 9. Separação visual / negócio

O formulário mantém a orquestração e transfere os dados. Bilhete renderiza números/máscara; Painel renderiza bolas 1..90. Não há evidência de compartilhamento direto de memória entre os dois OCXs. CorArmado é regra visual; persistência, cancelamento, apuração e premiação permanecem na camada de negócio/SQL.

## 10. Lacunas remanescentes

- Identificar todos os chamadores de Proc_15_21, Proc_15_38 e Proc_15_41 para fechar a ordem temporal em cada cenário.
- Decodificar os valores de cor persistidos no OLE blob do formulário/PropertyBag do Bilhete.
- Verificar outros módulos/formulários que possam chamar TrocaCores ou Sorteado diretamente.
- Confirmar em execução controlada os ramos True/False de Painel.Bola.
