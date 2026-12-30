# AUD-490 — VALIDACAO DOS OFFSETS DO CATALOGO DE CONTROLES NO PE

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 26a3db8ab68c5afd19c00d4ec42cc5b3987ff0c4

## 1. Objetivo

Validar se os valores da coluna `Offset` em `CATALOGO_CONTROLES.csv` correspondem a posicoes reais no arquivo PE de `Sorteio.exe`, sem confundi-los com enderecos virtuais, DISPIDs ou indices de controles.

## 2. Arquivo e secoes PE

Arquivo: `C:\Loto\Sorteio.exe`  
Tamanho: 909.312 bytes.

Inventario de secoes obtido estaticamente:

| Secao | PointerToRawData | SizeOfRawData | VirtualAddress | VirtualSize |
|---|---:|---:|---:|---:|
| `.text` | `0x00001000` | `0x000DB000` | `0x00401000` | `0x000DB000` |
| `.data` | `0x000DC000` | `0x00001000` | `0x004DC000` | `0x00005000` |
| `.rsrc` | `0x000DD000` | `0x00001000` | `0x004E1000` | `0x00001000` |

Os offsets dos registros de `frmConfigGeralRodada` estao dentro do intervalo raw da secao `.text`. Para esse intervalo, a correspondencia aritmetica entre offset de arquivo e VA e:
`VA = 0x00400000 + file_offset`.

Essa relacao decorre dos valores de mapeamento da secao; nao atribui significado aos campos internos dos registros.

## 3. Teste de correspondencia dos nomes

Fonte: `CATALOGO_CONTROLES.csv`, bloco `frmConfigGeralRodada.frm`.

Foram lidos os 38 registros catalogados. Para cada linha:
1. o valor hexadecimal da coluna `Offset` foi convertido em posicao de arquivo;
2. a partir dessa posicao, foram pesquisados os bytes ASCII do `NomeControle` em uma janela de 128 bytes;
3. em todos os 38 casos, o nome foi encontrado exatamente no deslocamento relativo `+6`.

Exemplos:

| Controle | Offset de arquivo | VA aritmetica | Delta do nome |
|---|---:|---:|---:|
| `frmConfigGeralRodada` | `0x025836` | `0x00425836` | `+6` |
| `SSPanel1` | `0x0258A0` | `0x004258A0` | `+6` |
| `txtVl_Cartela` | `0x0259C4` | `0x004259C4` | `+6` |
| `cboTipoSerie` | `0x027375` | `0x00427375` | `+6` |
| `cmdAtualizar` | `0x027680` | `0x00427680` | `+6` |
| `cboTipoRodada` | `0x027B59` | `0x00427B59` | `+6` |
| `chkHabilitarPreVenda` | `0x027DE8` | `0x00427DE8` | `+6` |
| `txtDt_ProxTurno` | `0x02809A` | `0x0042809A` | `+6` |

Resultado: 38 de 38 correspondencias positivas, sem excecao no bloco examinado.

## 4. Bytes observados nos registros

Nos registros de `cboTipoSerie` e `cboTipoRodada`, os bytes a partir do offset catalogado comecam por prefixos binarios antes da string do nome. A string do nome comeca seis bytes apos o inicio catalogado. Em seguida aparecem outras strings, incluindo a classe declarada `SSDataWidgets_B_OLEDB.SSOleDBCombo`.

Exemplos de strings de classe presentes nos registros:
- `cboTipoSerie`: `SSDataWidgets_B_OLEDB.SSOleDBCombo`;
- `cboTipoRodada`: `SSDataWidgets_B_OLEDB.SSOleDBCombo`;
- `cmdAtualizar`: `Threed.SSCommand`;
- `chkHabilitarPreVenda`: `Threed.SSCheck`.

Os bytes do prefixo e os demais campos ainda nao foram decodificados. Nenhum campo e rotulado como controle ID, evento ID, DISPID, ponteiro ou indice sem validacao adicional.

## 5. Conclusoes

1. A coluna `Offset` do catalogo aponta para posicoes de arquivo que contem registros binarios associados aos controles.
2. A correspondencia foi validada em todos os 38 registros do bloco de `frmConfigGeralRodada`.
3. Em todos os registros, o nome do controle comeca exatamente seis bytes depois do offset catalogado.
4. Os offsets estao na secao PE `.text`; a VA correspondente pode ser calculada para esse intervalo com a transformacao indicada.
5. O campo `Offset` nao e, por si so, um endereco de procedimento, um DISPID COM ou um indice semantico.
6. A validacao estabelece a localizacao dos registros, mas nao decodifica a estrutura interna nem a ligacao entre controles e handlers de evento.

## 6. Proxima etapa

Usar os offsets validados para comparar os prefixos binarios e os campos posteriores dos registros, identificar limites/formatos de cada tipo de controle e localizar as tabelas adjacentes de eventos. Validar cada hipotese por repeticao em controles de classes diferentes e por correspondencia com o inventario de eventos.

A proxima decodificacao deve preservar separacao entre:
- registro do controle no descritor do formulario;
- classe COM declarada;
- procedimento de evento extraido;
- objeto receiver entregue ao procedimento;
- contrato COM efetivamente invocado.

## 7. Integridade e seguranca

- Leitura estatica do PE e dos CSVs locais.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
