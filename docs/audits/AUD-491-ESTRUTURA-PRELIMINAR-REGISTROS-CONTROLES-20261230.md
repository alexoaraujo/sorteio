# AUD-491 — ESTRUTURA BINARIA PRELIMINAR DOS REGISTROS DE CONTROLES

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: b30433c843977176059a7d09cbabac2d9c389c44

## 1. Objetivo

Examinar os bytes dos registros de controles do formulario `frmConfigGeralRodada`, cujos offsets foram validados em AUD-490, e comparar os prefixos, nomes e identificadores de classe.

## 2. Amostra e metodo

Arquivo: `C:\Loto\Sorteio.exe`, 909.312 bytes.  
Fonte dos offsets e nomes: `CATALOGO_CONTROLES.csv`.  
Foram lidos 80 bytes a partir do offset de cada um dos 38 registros do formulario. A leitura foi estatica, sem executar o PE.

Os offsets catalogados estao na secao PE `.text`; para os registros examinados, a VA aritmetica correspondente e `0x00400000 + file_offset`.

## 3. Padrao recorrente observado

Os registros examinados apresentam a seguinte sequencia observavel:

1. prefixo binario de seis bytes;
2. string ASCII do nome do controle;
3. byte nulo terminador;
4. marcador/contador de comprimento e string ASCII do tipo/classe;
5. campos binarios adicionais.

Exemplos de bytes no inicio do registro:

| Controle | Offset | Prefixo (6 bytes) | Nome |
|---|---:|---|---|
| `cboTipoSerie` | `0x027375` | `02 00 00 1B 0C 00` | `cboTipoSerie` |
| `cboTipoRodada` | `0x027B59` | `02 00 00 21 0D 00` | `cboTipoRodada` |
| `cmdAtualizar` | `0x027680` | `00 00 00 1D 0C 00` | `cmdAtualizar` |
| `chkHabilitarPreVenda` | `0x027DE8` | `00 00 00 22 14 00` | `chkHabilitarPreVenda` |
| `txtVl_Cartela` | `0x0259C4` | `02 00 00 0D 0D 00` | `txtVl_Cartela` |
| `txtDt_ProxTurno` | `0x02809A` | `03 00 00 24 0F 00` | `txtDt_ProxTurno` |
| `lblVl_Cartela` | `0x025C8F` | `00 00 00 01 0D 00` | `lblVl_Cartela` |

Os bytes 4 e 5, em ordem little-endian, coincidem com o comprimento em bytes do nome ASCII nos exemplos acima. O nome comeca no sexto byte, como ja validado em AUD-490.

## 4. Identificadores textuais de classe

Apos o nome e o byte nulo, os registros contem identificadores textuais de classe, por exemplo:

| Controle | Classe textual |
|---|---|
| `cboTipoSerie` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |
| `cboTipoRodada` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |
| `cmdAtualizar` | `Threed.SSCommand` |
| `chkHabilitarPreVenda` | `Threed.SSCheck` |
| `txtVl_Cartela` | `TDBNumber6Ctl.TDBNumber` |
| `txtDt_ProxTurno` | `TDBDate6Ctl.TDBDate` |
| `SSPanel1` | `Threed.SSPanel` |

Isso confirma a presenca de identificadores textuais de classe nos registros, mas nao comprova que cada campo binario seguinte seja um CLSID, ponteiro ou identificador COM.

## 5. Campos que permanecem sem semantica comprovada

O primeiro byte do prefixo varia entre registros, por exemplo `00`, `02` e `03`. O quarto byte tambem varia, e ha valores repetidos entre controles de tipos diferentes. Embora alguns valores parecam acompanhar grupos/ordens de controles, a amostra nao demonstra que representem um ID global, indice de evento, tab order ou ordinal de colecao.

Por isso:
- o byte inicial e mantido como `prefix_byte_0`, sem nome semantico;
- os bytes 1 e 2 permanecem `prefix_bytes_1_2`;
- o byte 3 permanece `prefix_byte_3`;
- os bytes 4 e 5 sao identificados apenas como comprimento little-endian do nome, validado nos exemplos da tabela;
- os demais campos nao sao decodificados nesta auditoria.

A semelhanca entre um valor do prefixo e um numero de evento/procedimento nao e evidência suficiente de ligacao.

## 6. Conclusoes

1. Os registros binarios contem campos de prefixo antes da string do nome.
2. A string do nome comeca em `offset + 6`.
3. Os bytes 4-5 do prefixo correspondem ao comprimento ASCII do nome nos exemplos comparados.
4. O nome e seguido por terminador nulo e identificador textual de classe.
5. Os prefixos diferem entre classes de controles e apresentam valores repetidos; nao ha base para nomear os campos restantes como ID de controle ou evento.
6. A estrutura binaria e parcialmente delimitada, mas o mecanismo de ligacao entre controles e handlers ainda nao foi estabelecido.

## 7. Proxima etapa

Comparar os registros com controles de mesma classe em outros formularios e, em paralelo, examinar as tabelas/listas de eventos extraidas. A hipotese de qualquer campo ser ordinal deve ser testada em formularios independentes, incluindo controles com nomes/eventos conhecidos e sem evento catalogado.

A decodificacao de estruturas COM deve continuar separada da interpretacao de metadados internos VB6.

## 8. Integridade e seguranca

- Leitura estatica de bytes do PE e CSV de inventario.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
