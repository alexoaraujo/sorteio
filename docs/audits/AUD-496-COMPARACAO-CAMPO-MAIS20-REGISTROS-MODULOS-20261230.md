# AUD-496 — COMPARACAO DO CAMPO +0x20 NOS REGISTROS DE MODULOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 949d0481420575978c7df4bb2c36aec64d2d9f3f

## 1. Objetivo

Comparar o campo +0x20 de registros de modulos previamente reconciliados, especialmente `frmProgramacao`, `frmConfigGeralRodada` e `frmSorteioRandomico`, para determinar se o campo aponta uniformemente para metadata de eventos ou se admite estados distintos.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Leitura estatica de DWORDs little-endian e bytes nos VAs indicados, usando ImageBase `00400000` e mapeamento PE previamente validado. Nenhum executavel foi iniciado.

Os enderecos dos registros e valores de +0x20 foram conferidos diretamente nos bytes:

| Modulo | Registro | Campo +0x20 | Estado inicial observado |
|---|---:|---:|---|
| `frmConfigGeralRodada` | `00417DEC` | `0041891C` | bloco estruturado nao nulo |
| `frmFundo` | `00417E34` | `0041811C` | zeros |
| `basRotinasBingo` | `00417E64` | `00000000` | campo nulo |
| `frmImgBola` | `00417EC4` | `00418134` | zeros |
| `basSenhaMes` | `00417EF4` | `00000000` | campo nulo |
| `frmSenhaMes` | `00417F24` | `0041813C` | zeros |
| `frmProgramacao` | `00417F54` | `00418148` | zeros |
| modulo associado a `frmSorteioRandomico` | `00418044` | `00418194` | zeros |
| registro interno complementar de `frmSorteioRandomico` | `0041805C` | `004188C0` | bloco estruturado nao nulo |

A linha `00418044` e o registro de modulo reconciliado em AUD-247; `0041805C` e a estrutura complementar que repete a referencia de metadata em +0x20. Os dois registros nao devem ser confundidos.

## 3. Blocos nao nulos

### 3.1 frmConfigGeralRodada — 0041891C

O bloco comeca com:
- +0x00: `0008000C`;
- +0x04 e +0x08: zero;
- +0x0C..+0x18: GUID em quatro DWORDs `33AD4F39-11CF-6699-AA00-0CB793D36000`;
- +0x1C: `00000002`;
- +0x20: `00000073`;
- +0x24: comprimento `00000016`;
- +0x28 em diante: texto UTF-16LE `Fl_Cancelar`.

A presenca de um GUID, campos escalares e nome UTF-16LE confirma que o alvo e metadata estruturada. O nome e coerente com um nome de evento/propriedade, mas esta leitura nao mapeia o registro a um handler.

### 3.2 frmSorteioRandomico — 004188C0

O bloco comeca com:
- +0x00: `00280014`;
- +0x04: `00020000`;
- +0x08: zero;
- +0x0C: `00020004`;
- +0x10: `00020014`;
- +0x14..+0x20: quatro DWORDs nao nulos que formam bytes de GUID/metadata;
- +0x24: comprimento `00000016`;
- +0x28 em diante: texto UTF-16LE `cmdOk_Click`.

Em posicoes posteriores do mesmo bloco ja documentadas em AUD-247 aparecem `Form_Load` e `Fl_Cancelar`, tambem precedidos por comprimentos. O bloco contem, portanto, metadata estruturada e nomes de eventos/procedimentos. Nao ha nesta comparacao ligacao explicita entre esses nomes e VAs de handlers.

## 4. Alvos zerados

Os alvos `0041811C`, `00418134`, `0041813C`, `00418148` e `00418194` pertencem a uma regiao contigua de bytes zerados. Em particular, `00418148..0041821F` contem 0xD8 bytes zero, conforme ja observado em AUD-495. Os demais alvos examinados tambem iniciam em enderecos dentro dessa area zerada; o trecho nao apresenta assinatura textual nem estrutura de evento no inicio.

O campo pode, portanto, conter um endereco mesmo quando o conteudo apontado nao apresenta dados inicializados no arquivo. Isso nao prova se o endereco e placeholder, buffer reservado, area preenchida em runtime ou outra estrutura. Tambem nao prova que os modulos correspondentes nao tenham eventos: a ausencia de bytes inicializados nesse alvo nao e prova de ausencia de metadata em outros campos.

Os casos com campo literalmente zero (`basRotinasBingo` e `basSenhaMes`) sao distintos dos casos em que o campo contem um endereco para uma regiao zerada.

## 5. Comparacao e limites semanticos

1. O campo +0x20 nao e universalmente nulo nem universalmente aponta para um bloco inicializado.
2. Alguns registros apontam para blocos estruturados que contêm nomes UTF-16LE compatíveis com nomes de eventos/procedimentos.
3. Outros apontam para uma area zerada; outros deixam o campo em zero.
4. A variacao e compatível com um campo opcional ou dependente do tipo/estado do modulo, mas o contrato exato nao foi identificado.
5. Nao ha evidencia suficiente para renomear +0x20 como `event_table`, `callback_table` ou `handler_map`.
6. A presenca de `Fl_Cancelar`, `cmdOk_Click` e `Form_Load` em blocos estruturados nao estabelece o destino de codigo, indice de dispatch ou relacao com o ordinal candidato de controles.
7. O campo +0x20 nao pode ser usado sozinho para classificar um modulo como formulario com/sem eventos.

## 6. Impacto na reconstrução

Nenhuma alteracao funcional deve ser feita nos projetos VB6, C# ou Python com base neste campo. Para a reconstrução, manter a representacao como referencia opaca opcional, preservando a distincao entre:
- campo nulo;
- ponteiro para regiao zerada no arquivo;
- ponteiro para metadata estruturada nao nula.

Nao serializar esses valores como eventos nem gerar handlers automaticamente.

## 7. Proxima etapa

A proxima etapa deve comparar o formato interno dos blocos nao nulos `0041891C` e `004188C0` em nivel de registro: limites, comprimentos, GUIDs, campos escalares e nomes. Em seguida, procurar xrefs de codigo para os inicios dos blocos e para os offsets dos nomes, com contexto de instrucoes de leitura. O objetivo e estabelecer se ambos compartilham um formato de metadata ou se sao estruturas distintas que apenas incluem nomes de eventos.

## 8. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- Branch exclusiva mantida; `main` intocada.
