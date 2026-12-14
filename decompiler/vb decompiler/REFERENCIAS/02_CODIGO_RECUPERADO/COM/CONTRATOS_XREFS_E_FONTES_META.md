# Contratos COM, fontes VB6 reconstruídos e referências cruzadas — 13/12/2026

## Extração direta da TypeLib

A leitura dos recursos MSFT nos binários originais encontrou as interfaces em:
- ctrlPainel.ocx: offset físico 0xD520; blob c4171d9e50eb3aa4cfe016d1a478ea44be3b24a4.
- ctrlCartela15.ocx: offset físico 0x10754; blob fd9527b41b5db3dc44b74282bba3bd766b101dfe.

Foram recuperados 25 registros de funções (5 + 20), incluindo Property Get/Let como registros distintos, com memid, VtableOffset, INVOKEKIND, tipo de retorno e descritores de parâmetro. Ver [TYPELIB_MEMBROS_META.csv](TYPELIB_MEMBROS_META.csv). A leitura foi feita diretamente em little-endian, sem registrar OCXs. Referência do formato: [Wine typelib.h](https://github.com/wine-mirror/wine/blob/master/dlls/oleaut32/typelib.h) e [typelib.c, MSFT_DoFuncs](https://github.com/wine-mirror/wine/blob/master/dlls/oleaut32/typelib.c#L2340-L2488).

| Interface | Membro | DISPID | Offset vtable | Assinatura de alto nível |
|---|---|---|---|---|
| Painel | CorSorteada (Let) | 68030002 | 7A4 | Variant por referência |
| Painel | CorUltimaSorteada (Let) | 68030001 | 7A8 | Variant por referência |
| Painel | CorNaoSorteada (Let) | 68030000 | 7AC | Variant por referência |
| Painel | Bola | 60030005 | 7B0 | Integer, Boolean, ambos por referência |
| Painel | ZeraPainel | 60030006 | 7B4 | sem argumentos |
| Cartela | Inicializa | 60030009 | 7A4 | 6 Variant opcionais por referência |
| Cartela | TrocaCores | 6003000A | 7A8 | 8 Variant opcionais por referência |
| Cartela | NumerosCartela | 6003000D | 7AC | SAFEARRAY(BSTR) por referência; I2 por valor; BSTR por referência |
| Cartela | Sorteado | 6003000E | 7B0 | Long por valor |
| Cartela | CorTitulo até CorArmado_Fundo | 68030007 até 68030000 | 7B4 até 7F0 | pares Let/Get, OLE_COLOR |

O tipo VT_USERDEFINED aponta ao HREFTYPE 0xD: GUID importado 66504301-BE0F-101A-8BBB-00AA00300CAB (OLE_COLOR). Retorno COM VT_HRESULT (25). Flags 0x3 = in/out, 0x13 = in/out/optional, 0xA = out/retval. NumerosCartela traz flag 0x13 no BSTR final, mas cParamsOpt=0; a declaração Optional com default vazio é escolha de reconstrução, não confirmação da sintaxe original.

## Referências cruzadas no formulário

A busca anterior por IIDs literais não identificava chamadas porque o formulário usa late binding por DISPID. Os dois getters de objeto do próprio formulário foram correlacionados com os métodos/argumentos recuperados.

| Procedimento do dump | VA de push do DISPID | VA da chamada ao runtime | Objeto/getter | Membro |
|---|---|---|---|---|
| Proc_15_21_4BCDF0 | 004BDD0F | 004BDD2F | Bilhete / +39C | Inicializa (0 args) |
| Proc_15_21_4BCDF0 | 004BDD9D | 004BDDA9 | Painel / +3D0 | CorSorteada = FFFFFF |
| Proc_15_21_4BCDF0 | 004BDDE7 | 004BDDF3 | Painel / +3D0 | CorUltimaSorteada = FFFFFF |
| Proc_15_21_4BCDF0 | 004BDE31 | 004BDE3D | Painel / +3D0 | CorNaoSorteada = C0C0C0 |
| Proc_15_21_4BCDF0 | 004BDE4C | 004BDE58 | Painel / +3D0 | ZeraPainel |
| Proc_15_38_4D0750 | 004D0BCB | 004D0BEB | Painel / +3D0 | Bola (2 args) |
| Proc_15_41_4D38A0 | 004D3C79 | 004D3C99 | Bilhete / +39C | NumerosCartela (3 args) |

Evidência: frmSorteioRandomico.frm (blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840), linhas 18200–18285, 35109–35119 e 38230–38240. Runtime __vbaLateIdCall (IAT 00401044) e __vbaLateIdSt (0040137C). Os nomes de getters são inferidos com alta confiança pelo objeto retornado, sequência de membros e designer; os thunks exatos ainda não foram resolvidos. Não confundir o slot 7B0 do próprio formulário com o slot 7B0 de Cartela.

NumerosCartela chama Sorteado internamente: 1100CABE (slot 7B0) e TrocaCores também: 1100C0ED. Ambos agora têm correspondência formal pelo contrato COM. Não foi encontrado push literal do DISPID 6003000E no dump do formulário; ausência de chamada direta não é prova de ausência de uso.

## Imagens e inicialização

- O designer declara picSemNumero e picSorteada. Recursos em ctrlCartela15.ctx: 0x7904 (BMP de 2334 bytes), 0x822E (GIF89a de 396 bytes), com cabeçalho de persistência de imagem. Os getters +3B8 e +3BC são candidatos respectivamente a essas imagens pelo uso em NumerosCartela (C8C1) e Sorteado (CD67). Nomes inferidos, não extraídos da tabela privada.
- Inicializa tem seis argumentos opcionais, mas o corpo BB40–BE7D não os lê: usa campos de cor existentes. Limpa caption e imagem, repõe fundo e máscara; a escrita de flags em BE0D ocorre somente nos índices 11..15, por condição BDE7. A reconstrução preserva essa particularidade sem corrigi-la.
- Eventos desconhecidos 17 em 1100AEC0 e 1100B9E0 contêm as cores iniciais. A associação a UserControl_Initialize nos novos arquivos é uma escolha de integração não demonstrada pelo dump.

## Validação de desmontagem independente

Foi executado GNU objdump com `-D -b binary -m i386 -Mintel --adjust-vma=<VA> --insn-width=16` sobre fatias extraídas dos OCXs via GitHub, sem executar os binários.

| Método | Faixa VA [início,fim exclusivo) | Bytes | Instruções incluindo padding/overflow | SHA256 da fatia |
|---|---|---:|---:|---|
| Bola | 1100B230–1100B622 | 1010 | 396 | 251afa010008c91aa41ae1c373b3d1cb3b40b2f3aa7774f3f7a78d5f7d1b0f65 |
| ZeraPainel | 1100B630–1100B7C3 | 403 | 147 | d3191eb3ed8b01dc8f3b3620d5b91170a756c342ff951a7442a22cc8abebe8be |
| NumerosCartela | 1100C730–1100CB30 | 1024 | 353 | 6bf438b7743fba255b68591672f16e2ba42a67fc62d29ab796e47484b8911d3e |
| Sorteado | 1100CB30–1100D3C0 | 2192 | 744 | f14c4be28baf133e2af915ed78ae9932d05cf4069684ee116ea6c618da9c4da3 |

As contagens até o RET coincidem com os quatro dumps existentes. Novos blocos: ZeraPainel 1100B7BC call [11001064]; NumerosCartela 1100CB2A call [11001080]; Sorteado 1100D3B9 call [11001080]. Ainda não houve comparação automatizada mnemônico por mnemônico. Ghidra não estava instalado no ambiente de análise; a validação acima usa objdump, não Ghidra.

## Fontes

- [ctrlPainel.reconstruido.ctl](../ctrlPainel.reconstruido.ctl)
- [ctrlCartela15.reconstruido.ctl](../ctrlCartela15.reconstruido.ctl)

Implementações VB6 novas, não fontes originais. Designer substitui SSPanel por controles VB nativos, geometria aproximada, nomes de UserControl distintos e sem promessa de compatibilidade binária, CLSID ou DISPIDs gerados pelo VB6. A cartela referencia o .ctx original (validar carregamento no IDE). Não há compilação/registro VB6 nem teste de paridade em runtime nesta etapa. As assinaturas documentais são mantidas separadamente; não substituir OCXs de produção nem Project.vbp.

Próximo passo: abrir em VM VB6 isolada, criar projeto de teste separado, validar recursos e chamadas com dados sintéticos; executar Ghidra headless quando disponível e resolver thunks/getters privados. Não inferir regras de sorteio, banco ou premiação a partir dos controles visuais.

## Evidências adicionais verificadas

- [XREF_META_DISPID_EXE.csv](../../08_DESASSEMBLY/XREF_META_DISPID_EXE.csv): os 7 pushes de DISPIDs e as 7 chamadas de runtime foram conferidos diretamente nos bytes do Sorteio.exe (blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49).
- GNU objdump 2.44: sequência dos endereços até o RET conferida por contagem e FNV-1a de 32 bits dos endereços em little-endian: Bola 484ccbd1; ZeraPainel 7f2d7ce3; NumerosCartela 4c50ede0; Sorteado b2bcd3ad. Todos coincidiram com o dump anterior. Não equivale a comparação de semântica de cada instrução.
- [validar_meta_objdump.py](../../08_DESASSEMBLY/validar_meta_objdump.py): utilitário para reproduzir a extração PE e comparar as listas completas de endereços diretamente no checkout. Executar `python decompiler/08_DESASSEMBLY/validar_meta_objdump.py --output /tmp/meta-asm`. O utilitário publicado ainda não foi executado de ponta a ponta no checkout completo; a execução independente descrita acima foi feita sobre as fatias extraídas.

## Revisão dos fontes: eventos e estado das cores

Releitura dos listings ctrlCartela15.123 e ctrlPainel.123 em 13/12/2026. Esta revisão corrige a implementação anterior, não substitui os dumps.

| Trecho nativo | Correção aplicada |
|---|---|
| Cartela BE90–C0ED, BF12/BF4E e BFCD/C009 | TrocaCores altera e atualiza visualmente o título somente se o argumento correspondente existir. Não grava os campos +5C/+60; os getters e a serialização continuam retornando as cores armazenadas. Os outros seis argumentos atualizam campos +64..+78; Sorteado é chamado ao final. |
| Cartela D66B/D6F2 e D800–D8D2 | Os setters de cor padrão gravam o campo e chamam TrocaCores com todos os oito argumentos ausentes. |
| Cartela C140–C5C2 | ReadProperties lê as oito chaves CorTitulo..CorArmado_Fundo, usa o campo corrente como default, grava o campo e chama seu setter, na ordem original. |
| Cartela DD20–E0A6 | WriteProperties grava os oito campos, com default omitido (VT_ERROR 80020004 em DD69–DD70), sem serializar máscara ou flags. |
| Cartela C66D/C681 e C6C5/C6D9 | Resize compara e impõe altura 1150, largura 1965; constantes IEEE754 448FC000 e 44F5A000. Corrige altura anterior 1155. |
| Painel B01D/B031 e B075/B089 | Resize compara e impõe altura 2460, largura 3930; constantes IEEE754 4519C000 e 4575A000. |

Slots de atualização visual +1C8 (_Label) e +264 (_PictureBox) interpretados como Refresh, com apoio da declaração IDL externa já referenciada. As propriedades Height/Width correspondem aos pares +88/+8C e +80/+84, respectivamente. A implementação VB6 usa UserControl.Height/Width; validar a interação com o container e arredondamento em runtime.

Cenários de regressão a executar em VM VB6 isolada:
- Definir CorTitulo por setter, chamar TrocaCores com outra cor de título e conferir que a cor visual muda, mas o getter preserva o valor armazenado; chamar TrocaCores sem argumentos não deve restaurar a cor visual do título.
- Serializar e reler as oito propriedades com valores distintos; confirmar que apenas as cores padrão disparam a repintura por TrocaCores no setter.
- Redimensionar cada controle e conferir as dimensões fixas, sem laço de Resize.
- Confirmar máscara com quatro bits em uma linha (0x000F) versus quatro bits distribuídos (0x0423); apenas a primeira arma a posição restante.

Commits dos fontes: Cartela 05622a24adb6fb8d79703628aed70e3a2e0573f2; Painel 54b4d9a11195225b2cde3785d2416330de2bb1fc. Não compilado em VB6; eventos, recursos, atualização visual e equivalência COM ainda precisam de validação dinâmica.
