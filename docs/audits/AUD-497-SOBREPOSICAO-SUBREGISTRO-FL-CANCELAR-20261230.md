# AUD-497 — SOBREPOSICAO E COMPARTILHAMENTO DO SUBREGISTRO FL_CANCELAR

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 1ad9fdf5d9c7456954fd6d6acd1c9492b7130c75

## 1. Objetivo

Reexaminar os blocos apontados por `frmConfigGeralRodada` e `frmSorteioRandomico`, comparando os bytes diretamente para determinar se `0041891C` e `004188C0` sao estruturas independentes ou se ha sobreposicao/compartilhamento de um subregistro.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. O conteudo foi recuperado em base64 pela API do repositorio, decodificado em memoria e lido estaticamente. PE32 x86, ImageBase `00400000`; para os enderecos examinados na secao mapeada, offset de arquivo = VA - `00400000`.

Nenhum executavel foi iniciado. Nenhuma DLL/OCX/ActiveX foi carregada. A comparacao foi byte a byte; nao dependeu de interpretacao de nomes isolados.

## 3. Resultado principal: sobreposicao exata

O inicio `0041891C` esta contido no intervalo sequencial iniciado em `004188C0`:

`004188C0 + 0x5C = 0041891C`.

Os bytes a partir de `0041891C` sao, portanto, o mesmo trecho fisico visto como:
- inicio do alvo apontado pelo campo +0x20 do registro de `frmConfigGeralRodada`, conforme AUD-496; e
- subregistro interno do bloco iniciado em `004188C0`, associado a `frmSorteioRandomico`, conforme os registros de AUD-247/AUD-496.

Nao sao duas copias independentes do registro `Fl_Cancelar`. Ha uma unica sequencia de bytes no arquivo, referenciada por dois contextos estruturais.

## 4. Bytes e limites observados

### 4.1 Inicio do bloco 004188C0

| VA | Bytes/valor | Leitura estrita |
|---|---|---|
| `004188C0` | `14 00 28 00` | campos de 16 bits ainda sem semantica |
| `004188C4` | `00 00 02 00` | campos binarios |
| `004188CC` | `04 00 02 00 14 00 02 00` | campos binarios |
| `004188D4` | `B8 66 C4 A4 9F 49 1B 10 BB 78 00 AA 00 38 3C BB` | bytes de metadata/GUID; nao se atribui contrato |
| `004188E4` | `16 00 00 00` | comprimento observado antes de texto UTF-16LE |
| `004188E8` | texto `cmdOk_Click` | nome nominal |
| `00418900` | `12 00 00 00` | comprimento observado antes do proximo texto |
| `00418904` | texto `Form_Load` | nome nominal |

### 4.2 Subregistro compartilhado em 0041891C

| VA | Bytes/valor | Leitura estrita |
|---|---|---|
| `0041891C` | `0C 00 08 00` | campos iniciais |
| `00418920..0041892B` | zeros e inicio do GUID | campos binarios |
| `0041892C..0041893B` | `39 4F AD 33 99 66 CF 11 B7 0C 00 AA 00 60 D3 93` | GUID, representacao convencional `33AD4F39-11CF-6699-AA00-0CB793D36000` |
| `0041893C` | `02 00 00 00` | campo escalar |
| `00418940` | `73 00 00 00` | campo escalar |
| `00418944` | `16 00 00 00` | comprimento observado |
| `00418948` | texto UTF-16LE `Fl_Cancelar` | nome nominal |
| `0041895C` | texto ANSI `VBA6.DLL` | nome de runtime |

O trecho `0041891C..0041895B` aparece literalmente como bytes internos do intervalo que comeca em `004188C0`. A transicao para `VBA6.DLL` em `0041895C` tambem e observavel no fluxo contiguo.

## 5. Consequencia para a leitura de AUD-496

AUD-496 descreveu corretamente os bytes que comecam em `0041891C` e a referencia a esse endereco no registro de `frmConfigGeralRodada`. O que precisa ser refinado e a independencia dos blocos: o alvo `0041891C` e um subregistro compartilhado/embutido no fluxo maior iniciado em `004188C0`, e nao uma segunda copia isolada do mesmo formato.

Isso e evidencia de compartilhamento fisico de metadata ou de referencia a um limite interno de registro. Nao determina por si so:
- se o fluxo inteiro `004188C0` e uma lista de registros;
- se `0041891C` e um registro completo ou um subregistro;
- qual campo controla a iteracao ou o dispatch;
- se `Fl_Cancelar` e evento, propriedade, callback nominal ou outra categoria interna;
- qual handler de codigo corresponde a qualquer um dos nomes.

## 6. Hipoteses que permanecem abertas

A sequencia e compativel com uma colecao de registros variaveis, em que o endereco `0041891C` pode ser referenciado diretamente por outro registro/formulario. Entretanto, nao se atribui semantica aos campos iniciais `0x14`, `0x28`, `0x0C`, `0x08`, aos DWORDs `2` e `0x73`, nem ao GUID sem uma especificacao ou correlacao independente.

A coincidencia de bytes nao prova que os formularios compartilhem o mesmo objeto runtime; prova somente que os ponteiros/enderecos observados levam ao mesmo armazenamento estatico no PE.

## 7. Impacto na reconstrucao

Nenhuma alteracao funcional deve ser feita nos projetos VB6, C# ou Python. Manter os nomes e campos como metadata opaca, agora anotando que `0041891C` e um alvo interior ao fluxo iniciado em `004188C0`. Nao gerar handlers automaticamente nem inferir relacionamento de instancias.

## 8. Proxima etapa

1. Fazer varredura estatica de todos os campos de registros de modulo que apontem para enderecos interiores de blocos maiores.
2. Agrupar referencias por VA exata e identificar compartilhamento de armazenamento, sem confundir sobreposicao com duplicacao.
3. Comparar os comprimentos e os limites de cada string/regiao nos fluxos completos, sem atribuir semantica aos campos desconhecidos.
4. Procurar referencias de codigo que leiam os enderecos `004188C0` e `0041891C`; a busca literal de ponteiros absolutos, isoladamente, nao substitui xrefs de dados nem prova de consumo.
5. Se a ferramenta atual nao exportar referencias de dados, manter essa limitacao explicita e nao inferir dispatch.

## 9. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Binario SHA-256 conforme identidade estabelecida em AUD-245: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
