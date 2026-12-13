# Reconstrução nativa — painel e cartela (2026-12-13)

Escopo: reconstrução estática de apresentação visual; não código-fonte original. Os quatro recortes preservam o dump integral disponível, e os arquivos .bytes.txt associam cada endereço aos bytes lidos do PE original. Não houve nova decodificação independente nem execução do OCX. Os destinos de overflow após os epílogos permanecem fora dos recortes.

## Proveniência e cobertura

| Método | VA inicial / último RET | Linhas de instruções | Fonte original |
|---|---|---:|---|
| Bola | 1100B230 / 1100B61F | 396 | ctrlPainel.123 L2189–2586 |
| ZeraPainel | 1100B630 / 1100B7B9 | 145 | ctrlPainel.123 L2588–2734 |
| NumerosCartela | 1100C730 / 1100CB27 | 352 | ctrlCartela15.123 L2138–2491 |
| Sorteado | 1100CB30 / 1100D3B6 | 742 | ctrlCartela15.123 a partir de L2493 |

Blobs PE: ctrlPainel.ocx c4171d9e50eb3aa4cfe016d1a478ea44be3b24a4; ctrlCartela15.ocx fd9527b41b5db3dc44b74282bba3bd766b101dfe. ImageBase 0x11000000. A pasta [08_DESASSEMBLY](../../08_DESASSEMBLY/) contém os recortes *.asm.dump.txt e os correspondentes *.bytes.txt.

## 1. Painel — pseudocódigo baseado no fluxo integral disponível

```text
Bola(numero, flag):                     // B230; argumentos WORD por ponteiro
    if flag != 0:                       // B270–B273
        lblPainel(numero).ForeColor = I4(campo_5C)  // B2D8
        lblPainel(numero).BackStyle = 1            // B341
        lblPainel(numero).BackColor = I4(campo_6C) // B3BF
        if ultima != 0:                            // B3E6
            lblPainel(ultima).ForeColor = I4(campo_3C) // B446
            lblPainel(ultima).BackColor = I4(campo_4C) // B4BF
        ultima = numero                         // B4EC
    else:
        lblPainel(numero).ForeColor = I4(campo_7C) // B545
        lblPainel(numero).BackStyle = 0            // B5BE
    // B603–B61F: liberação da referência ao objeto e retorno

ZeraPainel():
    ultima = 0                            // B66D
    for numero = 1 to 90:                 // B674–B684
        lblPainel(numero).ForeColor = I4(campo_7C) // B6D1
        lblPainel(numero).BackStyle = 0            // B73F
    // B775–B77C incremento; B7B9 retorno
```

Campo ultima: WORD +0x8C. Campos +0x3C, +0x5C e +0x7C: setters públicos CorSorteada, CorUltimaSorteada, CorNaoSorteada. +0x4C e +0x6C são variantes de cor de fundo auxiliares; não inventar nomes originais. Ramo zero não altera ultima. O ramo positivo não testa se a bola anterior é igual à atual; a sequência acima preserva a ordem observada, sem presumir a intenção. O reset não escreve Caption nem BackColor.

## 2. Cartela — NumerosCartela

```text
NumerosCartela(array, mascara, bilhete):
    if rtcIsEmpty(BSTR por referência de bilhete):  // C78D–C7A0
        lblTitulo.Caption = "Bilhete"              // C7BF
    else:
        lblTitulo.Caption = "Bilhete Nº " & bilhete // C802–C818
    pos = 1
    for base in [10,20,30]:                         // C848, CAA8
        for coluna in [1..5]:                      // C85E, C86B
            idx = base + coluna
            validar SAFEARRAY unidimensional e limites para pos // CA00–CA34
            lblNum(idx).Caption = array(pos)       // CA49
            pos += 1                               // CA78
    chamar interface própria no slot +0x7B0 com mascara // CABE
```

A entrada de título é testada com rtcIsEmpty, não uma comparação direta com string vazia; o ramo é reproduzido sem alegar equivalência. O array é indexado a partir de 1, descontando o lower bound do SAFEARRAY; elementos de 4 bytes são encaminhados ao setter BSTR. O ramo C87F–C9BC, condicionado a pos > 15, realiza operação de imagem e caption vazio, mas não é atingido pelos dois laços de 3×5 em execução normal. O slot +0x7B0 é fortemente compatível com Sorteado pelo IID próprio 0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E em 11001A7C e pelo argumento; não houve resolução direta de seu destino nativo.

## 3. Cartela — Sorteado

```text
Sorteado(mascara):
    pos = 1
    for base in [10,20,30]:               // CBA3–CBAE
        marcados = 0                      // CBB4
        for coluna in [1..5]:             // CBB7–CBC7
            idx = base + coluna
            picFundo(idx).BackColor = campo_68 // CC1C
            bit = 2^(pos-1)
            marcado = (mascara AND bit) == bit // CC81–CCF3
            flags[pos] = marcado          // CD10 / CEF0; array +0x4C
            if marcado:
                marcados += 1             // CD0B
                atribuir imagem de referência via slots +0x60/+0x64 // CD67–CDB2
                picFundo(idx).BackColor = campo_70 // CE37
                lblNum(idx).ForeColor = campo_6C   // CEB1
            else:
                limpar imagem (cast COM de nulo)  // CF44–CF57
                lblNum(idx).ForeColor = campo_64   // CFDC
            pos += 1                      // D00F
        if marcados >= 4:                 // D032–D037
            // rtcImmediateIf calcula posição inicial 1/6/11 para o grupo
            for coluna in [1..5]:          // D10C–D331
                if flags[posicao_do_grupo]:
                    aplicar campo_6C (número) e campo_70 (fundo)
                else:
                    aplicar campo_74 (número) e campo_78 (fundo)
    campo_58 = mascara                    // D34F
```

**Correção importante:** o contador var_28 é zerado por grupo em CBB4, e comparado com 4 antes de avançar a base em D338. Não é contagem global dos 15 bits. A segunda passagem atua nas cinco posições do grupo corrente. Campos +0x64/68: padrão; +0x6C/70: sorteado; +0x74/78: armado, conforme setters públicos. A natureza da imagem de referência e os nomes dos getters de imagem ainda requerem resolução.

## 4. Slots COM

A identificação usa receptor, IID, argumentos e designer. Offset é em bytes; índice = offset/4 em PE32. Não confundir slots iguais de interfaces diferentes.

| Interface/receptor | Offset | Interpretação | Confiança / evidência |
|---|---:|---|---|
| _Label (IID 33AD4ED9-6699-11CF-B70C-00AA0060D393) | 0x54 | Caption put | Alta: título C7BF/C818, BSTR; IDL externo |
| _Label | 0x64 | BackColor put | Alta: B3BF/B4BF; IDL externo |
| _Label | 0x6C | ForeColor put | Alta: B2D8/B545/CEB1; IDL externo |
| _Label | 0x144 | BackStyle put (short) | Alta: B341=1/B5BE=0; IDL externo slot 81 |
| coleção de controles | 0x40 | Item(index, out objeto), nome provável | Alta semântica; IID de erro nulo |
| PictureBox provável (IID 33AD4ED1-6699-11CF-B70C-00AA0060D393) | 0x54 | BackColor put | Alta semântica: CC1C, CE37 |
| PictureBox provável | 0x60 / 0x64 | obter/atribuir referência Picture | Alta semântica, nome a validar |
| próprio Painel | 0x3A8 | getter coleção lblPainel | Inferência forte pelo designer e uso |
| própria Cartela | 0x3AC / 0x3B0 / 0x3B4 | getters lblTitulo / picFundo / lblNum | Inferência forte pelo designer e uso |
| própria Cartela | 0x3B8 / 0x3BC | getters de objetos de imagem | Nome não resolvido |
| própria Cartela | 0x7B0 | candidato Sorteado | IID e argumento confirmados; destino não resolvido |

Bytes IID _Label em Painel VA 11001DC0 e Cartela VA 11001D68; PictureBox provável em Cartela 11001D78. Referência externa para ordenação de _Label: https://www.vbforums.com/showthread.php?899923-RESOLVED-How-can-I-read-the-value-of-a-label-from-an-external-app-made-in-vb6 (post #11, 01/05/2023, transcrição IDL, não TypeLib local). A contagem de slots confirma Caption 21, BackColor 25, ForeColor 27 e BackStyle 81. Não é um booleano genérico.

## 5. Correlação com frmSorteioRandomico.frm — chamadas confirmadas por DISPID

A busca literal por endereços nativos não era suficiente porque o formulário usa IDispatch/late binding. A correlação foi refeita pelos DISPIDs recuperados das TypeLibs e pelos getters internos do formulário.

| Procedimento | Getter/objeto | Membro | DISPID | Push VA/bytes | Helper VA/bytes |
|---|---|---|---:|---|---|
| Proc_15_21_4BCDF0 | +039C / Bilhete | Inicializa() | 60030009 | 004BDD0F / 68 09 00 03 60 | 004BDD2F / FF 15 44 10 40 00 |
| Proc_15_21_4BCDF0 | +03D0 / Painel | CorSorteada=&HFFFFFF | 68030002 | 004BDD9D / 68 02 00 03 68 | 004BDDA9 / FF 15 7C 13 40 00 |
| Proc_15_21_4BCDF0 | +03D0 / Painel | CorUltimaSorteada=&HFFFFFF | 68030001 | 004BDDE7 / 68 01 00 03 68 | 004BDDF3 / FF 15 7C 13 40 00 |
| Proc_15_21_4BCDF0 | +03D0 / Painel | CorNaoSorteada=&HC0C0C0 | 68030000 | 004BDE31 / 68 00 00 03 68 | 004BDE3D / FF 15 7C 13 40 00 |
| Proc_15_21_4BCDF0 | +03D0 / Painel | ZeraPainel() | 60030006 | 004BDE4C / 68 06 00 03 60 | 004BDE58 / FF 15 44 10 40 00 |
| Proc_15_38_4D0750 | +03D0 / Painel | Bola(numero_atual, True) | 60030005 | 004D0BCB / 68 05 00 03 60 | 004D0BEB / FF 15 44 10 40 00 |
| Proc_15_41_4D38A0 | +039C / Bilhete | NumerosCartela(array15, mask, bilhete) | 6003000D | 004D3C79 / 68 0D 00 03 60 | 004D3C99 / FF 15 44 10 40 00 |

Os bytes foram preservados em \`08_DESASSEMBLY/XREF_META_DISPID_EXE.csv\`. Os helpers são \`__vbaLateIdCall\` (FF 15 44 10 40 00) e \`__vbaLateIdSt\` (FF 15 7C 13 40 00). Os VtableOffsets das TypeLibs não são slots do formulário.

### Argumentos e estado

- \`Bilhete.Inicializa\`: argc=0. A TypeLib declara seis Optional ByRef Variant; o corpo nativo não lê esses parâmetros.
- \`Painel.Bola\`: VARIANT VT_I2 derivado do campo \`frm+0xA0\` e VT_BOOL=-1 (True). O método do OCX dereferencia Integer e Boolean.
- \`Bilhete.NumerosCartela\`: SAFEARRAY(BSTR) de 15 elementos (\`VT_ARRAY | VT_BYREF | VT_BSTR\`), máscara Integer (\`VT_BYREF | VT_I2\`) e BSTR opcional (\`VT_BYREF | VT_BSTR\`).
- O formulário transfere estado entre os controles; não foi observada memória compartilhada direta entre os dois OCXs.

### Chamadas internas/ausências

\`NumerosCartela\` e \`TrocaCores\` chamam \`Sorteado\` internamente pelo slot +07B0, confirmado pela TypeLib como DISPID 6003000E. Não há chamada direta do formulário para TrocaCores/Sorteado no listing recuperado.
## 6. Limites

Os arquivos preservam instruções e bytes, sem prometer decompilação original. Não executado Ghidra, não registrado OCX e não testado em ambiente VB6. Nenhuma inferência sobre geração de números, persistência ou pagamentos decorre dessas rotinas visuais.


## Revisão posterior: contratos e validação

[CONTRATOS_XREFS_E_FONTES_META.md](CONTRATOS_XREFS_E_FONTES_META.md) substitui as pendências de tipos, DISPIDs e callsites: 25 registros extraídos diretamente, 7 chamadas late binding correlacionadas e validação independente com GNU objdump. Slot Cartela +0x7B0 confirmado como Sorteado. Inicializa não lê os seis argumentos. Os getters de imagem são candidatos picSemNumero/picSorteada com recursos preservados. As implementações .ctl são reconstruções novas, ainda não compiladas.

## 7. Contratos TypeLib, slots internos e eventos — 2026-12-13

- ctrlCartela15: Inicializa 60030009/+07A4; TrocaCores 6003000A/+07A8; NumerosCartela 6003000D/+07AC; Sorteado 6003000E/+07B0. Propriedades de cor 68030007..68030000 nos slots +07B4..+07F0.
- ctrlPainel: CorSorteada 68030002/+07A4; CorUltimaSorteada 68030001/+07A8; CorNaoSorteada 68030000/+07AC; Bola 60030005/+07B0; ZeraPainel 60030006/+07B4.
- ctrlCartela15 NumerosCartela: ByRef SAFEARRAY(BSTR), Integer, Optional ByRef BSTR; Sorteado: Long.
- ctrlPainel Bola: ByRef Integer, ByRef Boolean; propriedades de cor ByRef Variant.
- Slots internos: +040 = Item(Index) do array de controles (inferência forte); _Label +054 Caption put, +064 BackColor put, +06C ForeColor put, +144 BackStyle put; _PictureBox +054 BackColor put, +064 Picture putref, +06C ForeColor put.
- Eventos: UnknownEvent_7=Resize; UnknownEvent_17=Initialize; UnknownEvent_1F=WriteProperties e UnknownEvent_20=ReadProperties, estes dois últimos classificados pelos métodos PropertyBag chamados nos corpos.
- Referência IDL VB6.OLB: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a.
