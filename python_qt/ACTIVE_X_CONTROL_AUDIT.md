# Auditoria dos controles ActiveX próprios

Escopo: contratos públicos e comportamento visual estaticamente recuperados de ctrlCartela15.ocx e ctrlPainel.ocx, cruzados com frmSorteioRandomico.frm. Nenhum OCX foi carregado, registrado ou executado. Este documento não substitui a implementação visual Qt nem afirma equivalência dinâmica.

## ctrlCartela15.ocx — Bilhete

TypeLib principal: _ctrlCartela15, IID {0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E}, 20 FUNCINFOs.

| Membro | Vtable offset | Contrato recuperado |
|---|---:|---|
| Inicializa | +0x7A4 | seis Optional ByRef Variant |
| TrocaCores | +0x7A8 | oito Optional ByRef Variant |
| NumerosCartela | +0x7AC | SAFEARRAY(BSTR) unidimensional de 15 posições, Integer e BSTR opcional |
| Sorteado | +0x7B0 | Long |

Propriedades OLE_COLOR (Let/Get): CorTitulo, CorTitulo_Fundo, CorPadrao_Numero, CorPadrao_Fundo, CorSorteado_Numero, CorSorteado_Fundo, CorArmado_Numero e CorArmado_Fundo.

Observações estáticas:
- Inicializa declara seis argumentos opcionais, mas o corpo recuperado não os lê; o formulário chama com argc=0 e o controle usa as cores já armazenadas.
- TrocaCores testa argumentos ausentes e reaplica a máscara por meio de Sorteado.
- NumerosCartela recebe quinze strings em vetor unidimensional, máscara Integer e identificador/título BSTR opcional; popula a cartela e chama Sorteado internamente.
- Sorteado reinicia o contador por grupo de cinco. Quando quatro ou cinco posições do mesmo grupo estão marcadas, as demais posições daquele grupo recebem CorArmado. Isto é comportamento visual observado, não prova de regra de premiação.
- No formulário, Bilhete é uma instância de Cartela15.ctrlCartela15. O caminho recuperado chama Inicializa e NumerosCartela; não há chamada direta encontrada para TrocaCores ou Sorteado.

## ctrlPainel.ocx — Painel de bolas

TypeLib principal: _ctrlPainel, IID {2490DFF7-10CB-4411-8094-7A394BAE4669}, cinco FUNCINFOs.

| Membro | Vtable offset | Contrato recuperado |
|---|---:|---|
| CorSorteada Let | +0x7A4 | ByRef Variant |
| CorUltimaSorteada Let | +0x7A8 | ByRef Variant |
| CorNaoSorteada Let | +0x7AC | ByRef Variant |
| Bola | +0x7B0 | Integer ByRef, Boolean ByRef |
| ZeraPainel | +0x7B4 | sem argumentos |

Observações estáticas:
- O painel contém 90 Labels indexados de 1 a 90, com legendas de dois dígitos.
- Bola usa o número como índice e o Boolean para escolher o caminho visual de destaque/restauração. O chamador recuperado passa Bola(numero_atual, True).
- ZeraPainel percorre 1..90, restaura ForeColor/BackStyle e zera o índice da última bola; não há evidência no corpo revisto de que Caption seja apagado.
- As três propriedades de cor são Property Let; os valores são preservados como Variant até a aplicação às propriedades dos Labels.
- O formulário configura CorSorteada=FFFFFF, CorUltimaSorteada=FFFFFF e CorNaoSorteada=C0C0C0 antes de chamar ZeraPainel. Como as duas cores de destaque coincidem, a diferença visual entre bola atual e anterior fica oculta nessa configuração.

## Relação com o formulário e implementação Python/Qt

- frmSorteioRandomico instancia Bilhete (ctrlCartela15) e Painel (ctrlPainel) dentro do painel principal.
- Os contratos COM públicos estão documentados em decompiler/02_CODIGO_RECUPERADO/COM/ctrlCartela15.typelib.md e ctrlPainel.typelib.md; os corpos nativos e excertos estão em decompiler/02_CODIGO_RECUPERADO/ctrlCartela15.123, ctrlPainel.123 e decompiler/08_DESASSEMBLY/.
- A etapa seguinte é criar modelos puros de estado para cartela e painel, com testes de vetor, máscara, cores e reset; em seguida, compor widgets Qt e validar renderização offscreen.
- Não converter a regra visual de CorArmado em regra de vitória, não inventar ordenação de cartela, e não tratar o controle como implementado só porque a TypeLib está recuperada.
- A compatibilidade final depende de comparar layout serializado FRX, índices dos controles, fontes, cores, eventos e renderização em ambiente Windows x86 com os OCXs originais. Essa validação dinâmica ainda não foi realizada.

## Fontes e limites

- decompiler/02_CODIGO_RECUPERADO/COM/ctrlCartela15.typelib.md
- decompiler/02_CODIGO_RECUPERADO/COM/ctrlPainel.typelib.md
- decompiler/10_COMPONENTES/INVENTARIO_DLL_OCX_TLB.md
- decompiler/08_DESASSEMBLY/ctrlCartela15.Inicializa.asm.excerpt.txt
- decompiler/08_DESASSEMBLY/ctrlPainel.Bola.asm.excerpt.txt
- sorteio/frmSorteioRandomico.frm

Análise estática somente. Nenhum binário foi modificado ou executado; nenhuma rotina de autorização/licenciamento foi alterada.

## Geometria dos hosts ActiveX no formulário

O formulário `sorteio/frmSorteioRandomico.frm` declara `ScaleMode = 1` (twips) e fornece a geometria externa dos dois controles. Esses valores são do host VB6; não representam a disposição interna dos Labels/posições serializados nos blobs FRX.

| Controle | Left | Top | Width | Height | FRX |
|---|---:|---:|---:|---:|---|
| `Painel` (`Painel.ctrlPainel`) | 2280 | 600 | 3930 | 2460 | `frmSorteioRandomico.frx:345F` |
| `Bilhete` (`Cartela15.ctrlCartela15`) | 3255 | 3255 | 1965 | 1155 | `frmSorteioRandomico.frx:0066` |

A área cliente do formulário é 8265 × 5775 twips. A declaração externa do controle Painel não expõe a grade interna dos 90 Labels; a do Bilhete tampouco revela o arranjo das 15 posições. A serialização FRX e a implementação OCX precisam ser decodificadas/analisadas antes de reproduzir coordenadas, espaçamentos, fontes e cores internas no Qt.

**Decisão:** os hosts e dimensões externas estão agora documentados, mas não converter twips para pixels por fator fixo nem implementar uma grade presumida. A conversão final deve respeitar DPI/escala e a geometria interna comprovada dos controles.


## Inventário binário dos registros FRX do formulário principal

Foi lido estaticamente o blob `sorteio/frmSorteioRandomico.frx` da branch de implementação (14.949 bytes; Git blob `31131ad6ae2b9c251ee160c739b4c26f6fc93779`). A leitura binária confirmou registros com cabeçalho `LB 09 00`, tamanho do payload e quatro coordenadas/tamanhos little-endian em twips. Os valores do cabeçalho foram cruzados com as declarações `OleObjectBlob` e a geometria do arquivo `.frm`.

| Controle | Offset FRX | Tamanho total do registro | Payload | Left | Top | Width | Height |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Bilhete` — `Cartela15.ctrlCartela15` | `0x0066` | 476 B | 452 B | 3255 | 3255 | 1965 | 1155 |
| `Painel` — `Painel.ctrlPainel` | `0x345F` | 96 B | 72 B | 2280 | 600 | 3930 | 2460 |

A conferência reproduz exatamente os quatro valores externos declarados no `.frm` para os dois OCXs. O arquivo FRX contém 28 offsets de blobs referenciados pelo formulário; os registros dos controles ActiveX próprios são os dois acima. Os registros de outros controles (Threed, SSOleDBCombo e recursos gráficos) também carregam geometria externa, mas não foram convertidos em especificações internas de widget.

**Conclusão delimitada:** o FRX confirma o envelope persistido dos dois controles e elimina a necessidade de inferir suas posições externas. Os payloads de 452 B e 72 B não descrevem, por si, a grade interna de 15 posições nem a distribuição dos 90 Labels; essas estruturas pertencem ao controle OCX e ao seu comportamento interno. Nenhuma coordenada interna foi presumida, nenhum fator fixo twips→pixels foi aplicado e nenhum binário foi alterado ou executado.

### Layout externo recuperado para a composição Qt

A hierarquia do formulário também confirma que os controles são filhos do `pnlTela`, dentro de uma área cliente de 8265 × 5775 twips. A geometria externa do painel e do bilhete permanece exatamente a da tabela acima. Assim, uma futura janela Qt pode posicionar os dois hosts usando um sistema de coordenadas escalável ancorado na área cliente, mas só deve desenhar o conteúdo interno após especificação independente do contrato visual dos OCXs.


## 21. Geometria interna recuperada de ctrlPainel.123

A inspeção do formulário-fonte recuperado `decompiler/02_CODIGO_RECUPERADO/ctrlPainel.123` revelou as declarações de todos os 90 Labels indexados — a grade interna já não depende de estimativa visual ou do FRX do formulário hospedeiro.

- `UserControl ctrlPainel`: `ScaleMode=1` (twips), `ClientWidth=3930`, `ClientHeight=2460`.
- `pnlPainel`: ocupa exatamente `Left=0, Top=0, Width=3930, Height=2460`.
- `lblPainel(1..90)`: 90 instâncias, todas `375 × 255` twips, captions iniciais `01` a `90`, alinhamento central, fonte Arial 9,75 pt em negrito.
- Organização: 10 colunas × 9 linhas, ordem row-major (índice cresce da esquerda para a direita e depois de cima para baixo).
- Fórmulas verificadas em todas as 90 declarações: `Left = 30 + 390 × coluna`, `Top = 30 + 270 × linha`, com coluna 0..9 e linha 0..8. Origem da primeira célula (30,30); última célula (3540,2190). Margem direita e inferior de 15 twips.
- Espaçamento livre entre Labels: 15 twips na horizontal e 15 twips na vertical.

A grade calculada foi conferida por extração das 90 declarações individuais: cada coluna contém nove índices `c+1, c+11, …, c+81`; largura e altura únicas são 375 e 255. A área cliente e o painel interno coincidem com a dimensão do controle hospedeiro `Painel.ctrlPainel` recuperada do FRX/FRM.

### Implicações para a reconstrução Qt

O painel pode ser reconstruído com 90 células em uma grade 9 × 10, mantendo as coordenadas e dimensões em twips como geometria-fonte e convertendo por escala DPI do dispositivo (não por fator fixo). A lógica de estado permanece separada: `Bola` recebe Integer + Boolean; `ZeraPainel` percorre 1..90, restaura ForeColor/BackStyle e zera o índice da última bola. As cores de design-time de cada Label não devem ser tratadas como regra de estado; a inicialização do host configura `CorSorteada=FFFFFF`, `CorUltimaSorteada=FFFFFF`, `CorNaoSorteada=C0C0C0` e chama `ZeraPainel`.

**Limite:** geometria, captions iniciais e tipografia estão recuperadas estaticamente. Ainda falta validar dinamicamente no Windows as cores/backstyle após cada chamada `Bola(numero, True/False)`, estados de falha e equivalência pixel a pixel. Nenhum OCX foi carregado ou executado.

## 22. Geometria interna recuperada de ctrlCartela15.123

A inspeção do formulário-fonte recuperado decompiler/02_CODIGO_RECUPERADO/ctrlCartela15.123 resolveu a geometria interna do Bilhete, que não estava codificada no envelope FRX do formulário hospedeiro:

- UserControl ctrlCartela15: área cliente declarada 1965 × 1155; contém picTitulo em (0,0,1965,255) e pnlCartela em (0,240,1965,915).
- lblTitulo: posição (105,0), tamanho 1680 × 255, alinhamento central, Arial 8,25 pt, negrito; Caption inicial "Cartela Nº XXXXX".
- O painel contém 15 PictureBox picFundo úteis, em 5 colunas × 3 linhas. Cada célula tem 400 × 320; coordenadas: Left=390 × coluna (0..4), Top=300 × linha (0..2). Índices de controle: 11..15, 21..25, 31..35.
- Cada PictureBox contém um Label lblNum com posição local (0,0), tamanho 405 × 255, alinhamento central, Arial 12 pt, negrito e fundo transparente. O Label estende 5 twips além da largura do PictureBox, conforme o formulário recuperado.
- Existe ainda um picFundo(0) auxiliar fora da área útil em (2835,1575), tamanho 400 × 360; não pertence à matriz 15-células.
- NumerosCartela percorre grupos-base 10, 20 e 30, cada um com índices 1..5, produzindo exatamente os índices 11..15, 21..25 e 31..35. Isso confirma a correspondência entre a sequência recebida e a grade 3×5.

A posição das PictureBoxes e a geometria local dos Labels foram extraídas das 15 declarações individuais; os métodos do OCX confirmam o percurso de índices. A geometria externa do UserControl (1965 × 1155) coincide com o host Bilhete do FRX/FRM.

### Contrato visual reconstruível

A composição Qt pode agora representar o bilhete como cabeçalho de 1965×255 twips e matriz 3×5 dentro do painel de 1965×915, com células de 400×320 twips e Labels internos 405×255. Manter a sobreposição observada (10 twips entre células na horizontal e 20 na vertical) em vez de redistribuir uniformemente as células. O método Sorteado e o estado de cores continuam sendo lógica separada; não inferir regras de premiação a partir do destaque visual.

**Limite:** a geometria estática e o mapeamento de índices estão recuperados; cores de estado e máscara visual exigem validação diferencial Windows antes de declarar equivalência. Nenhum OCX foi carregado ou executado.

## 23. Máscara Integer e limiar de grupo em ctrlCartela15.Sorteado

O rastreamento do loop nativo de Sorteado (VA 1100CB30–1100D3B6) fecha o mapa dos 15 bits que antes estava deliberadamente não decodificado:

- A rotina percorre três grupos com base 10, 20 e 30; cada grupo percorre posições 1..5 e resolve os índices de controle 11..15, 21..25 e 31..35.
- Um contador global de posição percorre 1..15. Para cada posição, calcula 2^(posição−1), converte para Integer e aplica AND com o argumento p_Numero (Integer). Quando o resultado é igual ao bit testado, a posição correspondente no vetor interno de 15 flags é marcada.
- Logo, o bit 0 da máscara corresponde à primeira posição (lblNum(11)); bit 1 à segunda (lblNum(12)); …; bit 14 à décima quinta (lblNum(35)). O bit de sinal 15 não corresponde a uma célula e não participa do laço de 15 posições.
- O contador de marcações é reiniciado por grupo. Após as cinco posições, o ramo compara a contagem com 4; somente grupos com quatro ou cinco posições marcadas entram no processamento de grupo armado.
- O ramo de grupo armado percorre as cinco células e aplica o estado visual de acordo com a flag individual. O significado exato de cada propriedade/cor (número versus fundo) continua separado do mapa lógico e deve ser validado contra a interface COM e o estado de cor configurado.

A máscara é um Integer VB6 assinado de 16 bits, preservado no contrato TypeLib. A regra de bits pode ser implementada sem inferir premiação: é somente a representação de flags visuais fornecida ao OCX. A contagem de quatro/cinco é evidência de destaque visual do grupo, não prova de regra de prêmio ou validação de vencedor.

**Resultado:** a ordem dos 15 bits e o limiar 4/5 estão comprovados pelo listing nativo. O estado lógico pode ser exposto no modelo Python como posições selecionadas e grupos visualmente armados; a reprodução exata de cores/backstyle permanece pendente de validação Windows.

## 24. Transição de estado de ctrlPainel.Bola

O dump nativo de Bola (VA 1100B230–1100B61F) permite distinguir o comportamento do argumento Boolean:

- Com p_Fl_Sorteada=True: obtém o Label do número recebido e aplica a cor armazenada em [UserControl+0x5C] (CorUltimaSorteada). Se o índice anterior em [UserControl+0x8C] for diferente de zero, obtém o Label anterior e aplica a cor de [UserControl+0x3C] (CorSorteada). Ao final, grava o número recebido em [UserControl+0x8C].
- Com p_Fl_Sorteada=False: obtém somente o Label do número informado e aplica a cor de [UserControl+0x7C] (CorNaoSorteada). O ramo não atualiza o índice de última bola em [UserControl+0x8C].
- ZeraPainel percorre os 90 Labels, restaura ForeColor/BackStyle e zera o índice de última bola; os captions numéricos são preservados.
- No host frmSorteioRandomico, CorSorteada e CorUltimaSorteada são ambas configuradas como FFFFFF, enquanto CorNaoSorteada é C0C0C0. Portanto, a distinção entre bola corrente e bolas anteriores fica visualmente oculta nessa configuração específica, embora permaneça no estado interno do controle.

O modelo Python pode manter o conjunto de números atualmente destacados e o ponteiro da última bola. Uma chamada False remove apenas o destaque daquele número sem alterar o ponteiro de última bola; o reset remove todos os destaques e zera o ponteiro. Essa modelagem descreve estado visual, não regras de sorteio ou premiação.
## Cores e valores OLE_COLOR — evidência e limite

A configuração do controle `Painel` no formulário `frmSorteioRandomico.frm` é explícita: `CorSorteada = &HFFFFFF`, `CorUltimaSorteada = &HFFFFFF` e `CorNaoSorteada = &HC0C0C0`. Esses valores são RGB branco, branco e cinza claro, respectivamente, e são aplicados antes de `ZeraPainel`. A camada Qt usa os mesmos valores como paleta padrão do painel.

Para `Bilhete`, o formulário declara a instância `Cartela15.ctrlCartela15` com `OleObjectBlob` no offset `0002C1DE` de `frmSorteioRandomico.frx`; não há atribuições textuais das oito propriedades OLE_COLOR no bloco `.frm`. O método `Inicializa` não lê seus seis argumentos opcionais no corpo nativo já auditado, e o OCX utiliza as cores armazenadas no próprio estado do controle. Portanto, os valores persistidos no blob/estado do OCX ainda não foram decodificados com segurança. Os valores de `TicketPalette` usados nos testes são fixtures sintéticas, não uma recuperação da paleta original.

**Regra de implementação:** manter `TicketPalette` obrigatória e injetada. Não substituir os fixtures por cores presumidas, não equiparar `&H800000` (cor de sistema OLE_COLOR) a um RGB fixo e não declarar equivalência cromática até a leitura validada do blob e comparação em Windows x86.