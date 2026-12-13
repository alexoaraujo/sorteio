# Reconstrucao parcial dos controles ActiveX proprios

**Data da revisao:** 2026-12-13  
**Branch:** `decompiler`  
**Escopo:** `ctrlPainel.*` e `ctrlCartela15.*` em `02_CODIGO_RECUPERADO`.

## 1. Fontes e proveniencia

| Artefato | Tamanho | Git blob SHA |
|---|---:|---|
| `Sorteio/ctrlPainel.ocx` | 61.440 bytes | `c4171d9e50eb3aa4cfe016d1a478ea44be3b24a4` |
| `Sorteio/ctrlCartela15.ocx` | 77.824 bytes | `fd9527b41b5db3dc44b74282bba3bd766b101dfe` |
| `02_CODIGO_RECUPERADO/ctrlPainel.123` | 70.796 bytes | `a3545c26d3875b93381763109096812722846ad2` |
| `02_CODIGO_RECUPERADO/ctrlPainel.ctx` | 30.164 bytes | `ad019ab9093794e2da0776ae3001c68ad2dd8ed2` |
| `02_CODIGO_RECUPERADO/ctrlCartela15.123` | 128.894 bytes | `1cfec3fbf553e383d34c5e3888557c15bdf652f1` |
| `02_CODIGO_RECUPERADO/ctrlCartela15.ctx` | 33.734 bytes | `62d84c66472808c22368e66df9b2cdd48becad16` |

Os arquivos `.123` contem designer/export e listagem de instrucoes x86 dos metodos publicos. Os arquivos `.ctx` sao blobs binarios de persistencia OLE/ActiveX referenciados por `OleObjectBlob`; nao sao fonte VB6. Os arquivos `.assinaturas.cls` sao stubs documentais, nao fontes originais.

O `Project.vbp` declara os dois controles proprios e a dependencia `ssa3d30.ocx` (Sheridan Threed). O formulario `frmSorteioRandomico.frm` hospeda `Painel.ctrlPainel` (instancia `Painel`, 3930 x 2460 twips) e `Cartela15.ctrlCartela15` (instancia `Bilhete`, 1965 x 1155 twips). Nenhum OCX foi executado nesta revisao.

## 2. ctrlPainel

### 2.1 Designer

O designer declara 90 labels `lblPainel`, indices 1..90, dentro de `pnlPainel` (`Threed.SSPanel`). A distribuicao e 10 colunas x 9 linhas:

- coluna visual = `(numero - 1) Mod 10`;
- linha visual = `(numero - 1) \ 10`;
- `Left` inicia em 30 twips e avanca 390 twips por coluna;
- `Top` inicia em 30 twips e avanca 270 twips por linha;
- cada legenda inicial e o numero com dois digitos (01..90).

Os valores de cor presentes no designer sao apenas o estado inicial; os metodos publicos recebem cores em runtime.

### 2.2 Propriedades e campos

| Propriedade | VA do Let | Campo interno observado |
|---|---:|---:|
| `CorSorteada` | `0x1100B0E0` | `Me+0x3C` |
| `CorUltimaSorteada` | `0x1100B150` | `Me+0x5C` |
| `CorNaoSorteada` | `0x1100B1C0` | `Me+0x7C` |

**Correcao de assinatura:** o arquivo de metadados preserva nomes de argumentos duplicados em Property Let. O export `.123` mostra um unico argumento explicito `pCor` em cada propriedade e epilogo `retn 8h`. Os stubs foram corrigidos para um parametro de valor por Property Let.

### 2.3 Metodo Bola — VA 0x1100B230

Evidencias do corpo x86:

1. O segundo argumento `p_Fl_Sorteada` e lido como WORD e comparado com zero.
2. No ramo nao zero, o controle da bola indicada recebe `CorUltimaSorteada` nos slots de cor observados (`+0x6C` e `+0x64`); o slot booleano COM `+0x144` recebe 1, mas seu nome nao foi identificado.
3. Se existe uma ultima bola armazenada, os slots de cor observados (`+0x6C` e `+0x64`) recebem `CorSorteada`. O ramo nao mostra reset explicito do slot booleano `+0x144` para essa bola anterior.
4. O numero atual e guardado no campo interno `Me+0x8C`.
5. No ramo zero, o numero indicado recebe `CorNaoSorteada` e o slot booleano COM `+0x144` recebe 0.

Nao atribuir o slot `+0x144` a `Font.Bold` sem confirmacao por TypeLib/DISPID/vtable. A distincao entre as tres cores e sustentada pelos nomes das propriedades e pelos campos que o metodo le.

### 2.4 Metodo ZeraPainel — VA 0x1100B630

O metodo zera `Me+0x8C`, percorre os indices 1..90, aplica `CorNaoSorteada` e escreve zero no slot booleano COM `+0x144` de cada controle. O trecho examinado nao apaga as legendas 01..90.

## 3. ctrlCartela15

### 3.1 Designer

O designer declara 15 labels `lblNum` em tres linhas e cinco colunas. Os indices sao 11..15, 21..25 e 31..35. Cada celula tem um `picFundo` indexado pelo mesmo indice. Tambem existe `picFundo(Index=0)`, alem de `picSemNumero` e `picSorteada`, ambos inicialmente invisiveis e com imagens persistidas em `ctrlCartela15.ctx`.

As legendas do designer (13, 20, 43, 60, 81; 23, 33, 57, 70, 84; 08, 17, 38, 58, 66) sao valores de exemplo do recurso, nao prova de uma cartela real em runtime.

### 3.2 Inicializa — VA 0x1100BB40

O codigo zera `Me+0x58` e executa loops observados:

- grupo externo: 10, 20, 30;
- posicao interna: 1..5;
- indice de controle: grupo + posicao.

Isso percorre exatamente 11..15, 21..25 e 31..35. A TypeLib declara seis argumentos Optional ByRef Variant. O corpo nativo recuperado não lê esses argumentos; o formulário chama Bilhete.Inicializa sem argumentos e usa as propriedades de cor já armazenadas.

### 3.3 TrocaCores — VA 0x1100BE90

A rotina verifica `IsMissing` para cada um dos oito argumentos. Portanto, todos os argumentos sao opcionais no contrato observado. Os dois primeiros correspondem as cores do titulo; os seis seguintes correspondem a numero/fundo padrao, sorteado e armado.

Campos internos confirmados pelos acessores Property Let/Get:

| Propriedade | VA do Let | Campo |
|---|---:|---:|
| `CorTitulo` | `0x1100D3C0` | `Me+0x5C` |
| `CorTitulo_Fundo` | `0x1100D4F0` | `Me+0x60` |
| `CorPadrao_Numero` | `0x1100D620` | `Me+0x64` |
| `CorPadrao_Fundo` | `0x1100D800` | `Me+0x68` |
| `CorSorteado_Numero` | `0x1100D9E0` | `Me+0x6C` |
| `CorSorteado_Fundo` | `0x1100DAB0` | `Me+0x70` |
| `CorArmado_Numero` | `0x1100DB80` | `Me+0x74` |
| `CorArmado_Fundo` | `0x1100DC50` | `Me+0x78` |

**Correcao de assinatura:** os metadados textuais mostram argumentos duplicados ou `Unknown` nas propriedades Let. O `.123` declara um argumento explicito por Let e os acessores terminam com `retn 8h`. Os stubs foram corrigidos para um parametro em cada Let. Tipos e convencao ByVal/ByRef continuam desconhecidos.

### 3.4 NumerosCartela — VA 0x1100C730

O corpo trata `p_NumerosBilhete` como SAFEARRAY, percorre os 15 indices e preenche os controles. O titulo recebe `Bilhete` quando a entrada esta vazia; no outro ramo, recebe `Bilhete Nº ` concatenado com `p_Bilhete`.

Ao final, o metodo encaminha `p_Sorteado` por uma chamada COM indireta. A associacao formal do slot dessa chamada ao membro publico `Sorteado` ainda precisa ser fechada pelo mapeamento TypeLib/vtable.

### 3.5 Sorteado — VA 0x1100CB30

O parametro `p_Numero` e usado como mascara de 15 bits. Para cada posicao `i` de 1 a 15, o codigo testa `2^(i-1) And p_Numero`. Assim, o bit 0 representa a primeira celula, e o bit 14 representa a decima quinta.

O metodo materializa os estados em um array interno indexado e guarda a mascara recebida em `Me+0x58`. A contagem de bits marcados e comparada com 4. Quando a contagem atinge pelo menos quatro, ocorre uma segunda passagem visual: posicoes marcadas recebem `CorSorteado_Numero/Fundo`; posicoes nao marcadas recebem `CorArmado_Numero/Fundo`.

A condicao de quatro bits e observada no assembly. A interpretacao de negocio exata de "armado" (por exemplo, proximidade de uma linha premiada) ainda nao foi provada pelos chamadores.

## 4. Divergencias de metadados e stubs corrigidos

Os arquivos `01_EVIDENCIAS/*metadata.txt` e TypeLib preservam nomes repetidos ou `Unknown` em parametros de Property Let. Para os dois controles, a listagem nativa `.123` mostra um argumento explicito por Property Let e epilogo `retn 8h`. Os arquivos `.assinaturas.cls` foram atualizados para refletir essa evidencia, sem alterar os metadados brutos.

Em `ctrlCartela15.TrocaCores`, as oito verificacoes `rtcIsMissing` demonstram argumentos opcionais. O stub passou a marcar os oito parametros como `Optional`.

Os tipos exatos e a convencao de passagem dos parametros nao foram recuperados. `Variant` e `ByVal` nos stubs sao placeholders de documentacao, nao declaracoes ABI certificadas.

## 5. Limites e pendencias

1. Mapear slots COM usados (`+0x40`, `+0x54`, `+0x64`, `+0x6C`, `+0x144`) para nomes de propriedades/DISPIDs a partir da TypeLib e da interface concreta.
2. Fechar o mapeamento do slot COM chamado ao final de `NumerosCartela` para o membro publico correspondente.
3. Identificar os quatro `UserControl_UnknownEvent_*` de `ctrlCartela15` e os dois de `ctrlPainel`.
4. Correlacionar os metodos dos controles com os chamadores do formulario `frmSorteioRandomico`; a presenca dos controles no designer esta confirmada, mas a matriz completa de call sites ainda nao foi reconstruida.
5. Confirmar em VM Windows isolada as cores, enfase, transicao da ultima bola e comportamento da mascara; nenhum OCX foi executado nesta revisao.
6. Correlacionar o limiar de quatro bits e o estado "armado" com as regras de premio/linha do jogo.

## 6. Referencias internas

- `02_CODIGO_RECUPERADO/ctrlPainel.123` e `ctrlCartela15.123`: designer e listagens nativas.
- `02_CODIGO_RECUPERADO/ctrlPainel.ctx` e `ctrlCartela15.ctx`: blobs OLE/ActiveX.
- `02_CODIGO_RECUPERADO/ctrlPainel.assinaturas.cls` e `ctrlCartela15.assinaturas.cls`: stubs atualizados.
- `01_EVIDENCIAS/ctrlPainel.metadata.txt` e `ctrlCartela15.metadata.txt`: metadados brutos preservados.
- `08_DESASSEMBLY/ctrlPainel.Bola.asm.excerpt.txt` e `ctrlCartela15.Inicializa.asm.excerpt.txt`: corroboracao independente por objdump.
- `10_COMPONENTES/INDICE_DISASSEMBLY_CONTROLES_PROPRIOS.md`: faixas de endereco dos 25 metodos/acessores.
- `10_COMPONENTES/TYPELIBS_E_CONTRATOS_COM.md`: TypeLibs e contratos COM.

## 7. Consolidação TypeLib + formulário — 2026-12-13

Esta seção substitui as declarações provisórias anteriores.

### Contratos

- ctrlCartela15.Inicializa: seis Optional ByRef Variant; corpo nativo não lê os parâmetros.
- ctrlCartela15.TrocaCores: oito Optional ByRef Variant.
- ctrlCartela15.NumerosCartela: ByRef SAFEARRAY(BSTR) de 15 posições, Integer-mask, Optional ByRef BSTR.
- ctrlCartela15.Sorteado: ByVal Long.
- Property Let de cores ctrlCartela15: ByRef OLE_COLOR; Get: Long.
- ctrlPainel.Bola: ByRef Integer, ByRef Boolean.
- Property Let de cores ctrlPainel: ByRef Variant.
- ctrlPainel.ZeraPainel: sem parâmetros.

### Chamadores

- Proc_15_21_4BCDF0: Bilhete.Inicializa(); configura CorSorteada=FFFFFF, CorUltimaSorteada=FFFFFF, CorNaoSorteada=C0C0C0; Painel.ZeraPainel().
- Proc_15_38_4D0750: Painel.Bola(numero_atual, True).
- Proc_15_41_4D38A0: Bilhete.NumerosCartela(array15, mask, identificador).
- Getters: frm+039C=Bilhete; frm+03D0=Painel. Chamadas por IDispatch e DISPIDs confirmados em XREF_META_DISPID_EXE.csv.

### CorArmado

Contagem por grupo/linha de cinco posições, reiniciada ao iniciar cada grupo. Com >=4 marcadas no mesmo grupo, as posições restantes desse grupo usam CorArmado. Regra visual, não condição de vitória comprovada.

### Eventos privados

UnknownEvent_7=Resize; UnknownEvent_17=Initialize; UnknownEvent_1F=WriteProperties; UnknownEvent_20=ReadProperties. Os dois últimos foram classificados pelo uso de PropertyBag.WriteProperty (+20) e ReadProperty (+1C). Source interfaces dos OCXs continuam com zero métodos.
