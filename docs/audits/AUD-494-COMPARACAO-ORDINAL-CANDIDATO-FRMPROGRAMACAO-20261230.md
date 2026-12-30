# AUD-494 — COMPARACAO DO CAMPO +3 EM REGISTROS DE FRMPROGRAMACAO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 49a2a22665cb96028590274b2fc74ba59322764b

## 1. Objetivo

Testar se o campo no deslocamento relativo +3 dos registros delimitados em AUD-491 a AUD-493 reaparece em outro formulario, e verificar se os valores observados sao compativeis com um espaco ordinal local ao formulario.

## 2. Fonte e metodo

Foi lido estaticamente o arquivo versionado `Sorteio/Sorteio.exe`, tamanho 909.312 bytes, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. O conteudo foi obtido pela API GitHub em base64 e decodificado em memoria para inspecao de bytes. Nenhum executavel foi iniciado.

A busca localizou a string `frmProgramacao` em mais de uma regiao do PE. A ocorrencia em `0x003B144` tem o formato de registro ja delimitado: nome a partir de +6, comprimento `0x000E` nos bytes +4..+5 e prefixo de seis bytes em `0x003B13E`. O byte +3 desse registro raiz e `0x00`.

Na mesma regiao foram reconhecidos registros de controles pelo padrao independente ja estabelecido: nome ASCII, terminador NUL, marcador `FF`, comprimento little-endian e classe textual. Os offsets abaixo sao offsets de arquivo.

## 3. Registros de frmProgramacao observados

| Offset do registro | Campo +3 | Controle | Classe |
|---:|---:|---|---|
| `0x003B1A3` | `0x14` | `SSPanel1` | `Threed.SSPanel` |
| `0x003B233` | `0x15` | `txtDataInicio` | `TDBDate6Ctl.TDBDate` |
| `0x003B580` | `0x16` | `cmdVisualizar` | `Threed.SSCommand` |
| `0x003B61B` | `0x17` | `txtHoraInicio` | `TDBTime6Ctl.TDBTime` |
| `0x003B81E` | `0x18` | `txtHoraFim` | `TDBTime6Ctl.TDBTime` |
| `0x003BA1E` | `0x19` | `txtVl_Cartela` | `TDBNumber6Ctl.TDBNumber` |
| `0x003BCE9` | `0x1A` | `txtQt_BolaMaxima` | `TDBNumber6Ctl.TDBNumber` |
| `0x003BF9E` | `0x1B` | `txtVl_Serie` | `TDBNumber6Ctl.TDBNumber` |
| `0x003C265` | `0x1C` | `txtVl_Linha` | `TDBNumber6Ctl.TDBNumber` |
| `0x003C52C` | `0x1D` | `cboTipoRodada` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |
| `0x003C75C` | `0x1E` | `cboTipoSerie` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |

Nos onze registros de controle listados, o campo +3 e contiguo de `0x14` a `0x1E`, sem repeticao. O registro raiz `frmProgramacao` apresenta `0x00`. Esta auditoria nao afirma que os registros `0x01..0x13` estejam ausentes: a tabela acima e a amostra de registros que foi reconhecida e validada nesta janela de bytes.

## 4. Comparacao entre formularios

Os mesmos nomes de controles presentes nos dois blocos fornecem valores diferentes:

| Controle | frmConfigGeralRodada (AUD-493) | frmProgramacao (AUD-494) |
|---|---:|---:|
| `cboTipoRodada` | `0x21` | `0x1D` |
| `cboTipoSerie` | `0x1B` | `0x1E` |
| `txtVl_Serie` | `0x0F` | `0x1B` |

A variacao demonstra que o campo +3 nao e um identificador global fixo derivado do nome do controle. O registro raiz com valor zero e a sequencia sem colisao observada em cada amostra sao compativeis com um ordinal/indice local do formulario. A comparacao nao demonstra, isoladamente, qual rotina consome o valor nem se ele indexa a colecao de controles, uma tabela de metadata ou outro arranjo interno.

## 5. Conclusoes controladas

1. O formato de registro com nome em +6 e classe textual apos o nome tambem ocorre na regiao que contem o registro raiz de `frmProgramacao`.
2. O registro raiz `frmProgramacao` tem campo +3 igual a zero.
3. Onze registros de controles reconhecidos nessa regiao apresentam valores consecutivos de `0x14` a `0x1E`.
4. Valores dos mesmos controles diferem entre `frmConfigGeralRodada` e `frmProgramacao`, favorecendo a interpretacao como ordinal local, nao ID global.
5. A evidencia fortalece o nome provisório `candidate_control_ordinal`, mas nao identifica a estrutura consumidora, o tipo de colecao, o mecanismo de dispatch ou qualquer DISPID.
6. Nao ha base para relacionar o ordinal a `UnknownEvent_9`, `UnknownEvent_10` ou ao imediato `0x2E` observado nos callsites de vtable +0x37C.

## 6. Proxima etapa

O proximo teste deve recuperar e validar os registros de controle anteriores a `0x14` no bloco de `frmProgramacao`, delimitar o bloco completo pelo descriptor e testar se a sequencia local e integral desde `0x01`. Em seguida, procurar referencias estruturais ao campo +3 ou a uma tabela com cardinalidade compativel. Sem essa evidencia, nao alterar os projetos VB6, C# ou Python.

## 7. Integridade e seguranca

- Leitura estatica do PE versionado e comparacao de bytes.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Nenhuma modificacao do binario.
- Branch exclusiva mantida; `main` intocada.
