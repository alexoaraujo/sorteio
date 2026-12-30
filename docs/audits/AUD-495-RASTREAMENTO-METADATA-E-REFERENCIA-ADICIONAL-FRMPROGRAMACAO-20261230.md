# AUD-495 — RASTREAMENTO DA METADATA E DA REFERENCIA ADICIONAL DE FRMPROGRAMACAO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 452609ec70a9ef28e70ba4a948a6c4e68893cbcd

## 1. Objetivo

Retomar os dois campos ainda sem semantica do registro de modulo `frmProgramacao` em VA `00417F54`: a referencia `0041CF60` no deslocamento +8 e a referencia `00418148` no deslocamento +0x20. O objetivo e determinar o conteudo observavel e verificar se ha evidencia de tabela de handlers ou de consumo do ordinal candidato descrito em AUD-494.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. O binario foi recuperado em base64 pela API do repositorio e decodificado em memoria. PE32 x86, ImageBase `00400000`; os enderecos examinados pertencem a regiao mapeada diretamente na secao `.text` conforme a conversao VA/file offset ja validada.

A busca literal por DWORDs little-endian encontrou:
- `0041CF60`: uma ocorrencia, no campo `00417F5C` (registro +8);
- `00418148`: uma ocorrencia, no campo `00417F74` (registro +0x20);
- `00417F54`: uma referencia reversa no descriptor `00411288+0x18`.

A busca literal e limitada a referencias absolutas nao codificadas. Nao exclui referencias relativas, indiretas, relocadas ou construidas em runtime.

## 3. Conteudo apontado por 0041CF60

O bloco em `0041CF60` nao comeca com uma sequencia de ponteiros para codigo. Os primeiros DWORDs observados sao:

| VA | DWORD |
|---|---:|
| `0041CF60` | `00F40014` |
| `0041CF64` | `00020000` |
| `0041CF68` | `00000000` |
| `0041CF6C` | `00030034` |
| `0041CF70` | `0003003C` |
| `0041CF74` | `0000001E` |

A regiao contem texto UTF-16LE, incluindo os seguintes segmentos observados:

| VA inicial | Texto |
|---|---|
| `0041CF78` | `cmdApagar_Click` |
| `0041CF9C` | `Confirma exclusão da programação ?` |
| `0041CFE8` | `Programação Diária` |
| `0041D014` | `Confirma Atualização da Programação ?` |
| `0041D064` | `DELETE FROM Programacao Where Data >= '` |
| `0041D0B8` | `' and Data <= '` |
| `0041D0EC` | `data` |
| `0041D0FC` | `Situacao` |
| `0041D114` | `Atualizado com sucesso !!!` |
| `0041D150` | `cmdChecaInconsistencia_Click` |
| `0041D190` | `00:00:00` |
| `0041D1A8` | `Fl_Inconsistente` |
| `0041D1D0` | `Há ` |
| `0041D1DC` | `Inconsistências` |
| `0041D200` | `cmdProcessar_Click` |
| `0041D22C` | `Gerar programação com o Va` (texto continua alem da janela destacada) |

Os nomes com sufixo `_Click` sao compatíveis com nomes de procedimentos/eventos no texto, mas sua presenca nessa metadata nao demonstra que o bloco seja uma tabela operacional de callbacks. Nao foi encontrada, nesta etapa, uma correspondencia estrutural entre cada string e um endereco de handler. Os textos SQL e de interface tambem mostram que o bloco nao e composto exclusivamente por nomes de eventos.

## 4. Conteudo apontado por 00418148

A regiao `00418148..0041821F` (0xD8 bytes) e integralmente zero. A partir de `00418220` aparecem dados nao nulos:

| VA | DWORD | Leitura textual do alvo |
|---|---:|---|
| `00418220` | `00419B00` | ANSI `AchaJogoRodadaAtual` |
| `00418240` | `00419B14` | ANSI `AtuInfoRodada` |
| `0041829C` | `004230A4` | ANSI `SetProgrammerData` |
| `004182A0` | `004230B8` | ANSI `ErrDetails` |

Os enderecos `00419B00` e `00419B14` apontam para o mesmo trecho de strings concatenadas, com inicios distintos. Os alvos `004230A4` e `004230B8` tambem sao inicios de strings ANSI concatenadas. A mesma regiao contem mais texto ANSI nominal, incluindo nomes de formularios e modulos, por exemplo `frmDtIniSorteio`, `frmConfigGeralRodada`, `RotinasSQL`, `frmFundo`, `basRotinasBingo`, `frmSenhaMes`, `frmImgBola`, `basSenhaMes`, `frmProgramacao`, `qryBINGO`, `basCONST`, `basSORTEIO` e `Rotinas`.

Os valores apresentados sao referencias para texto, nao VAs de codigo. A presenca de nomes de funcoes/procedimentos em strings nao os converte em ponteiros de handlers. A regiao contem dados nominais heterogeneos e nao foi delimitada como tabela de dispatch.

## 5. Relacao com o ordinal candidato de AUD-494

AUD-494 identificou valores consecutivos no byte +3 dos registros de controles reconhecidos em `frmProgramacao`, de `0x14` a `0x1E`. Nesta etapa:
- nao foi identificada referencia literal aos valores `0x14..0x1E` que estabeleca um vetor indexado por ordinal;
- nao foi identificado acesso de codigo que use o byte +3 como indice;
- os campos +8 e +0x20 do registro de modulo levam a regioes de metadata/texto, mas nao demonstram que uma delas consuma o ordinal;
- os nomes `cmdApagar_Click`, `cmdChecaInconsistencia_Click` e `cmdProcessar_Click` nao foram ligados a VAs de handlers por esta cadeia.

Portanto, a classificacao `candidate_control_ordinal` permanece provisoria. O resultado de AUD-494 continua sendo evidencia de ordenacao local, nao prova de mecanismo de dispatch.

## 6. Conclusoes controladas

1. `0041CF60` aponta para uma regiao de metadata com campos binarios iniciais e textos UTF-16LE de interface, SQL e nomes de procedimentos/eventos.
2. A metadata contem strings com sufixo `_Click`, mas nao foi demonstrada uma tabela de callbacks ou uma ligacao nome→VA.
3. `00418148` inicia uma regiao com 0xD8 bytes zerados; dados posteriores incluem referencias para strings ANSI e nomes nominais heterogeneos.
4. Os alvos observados a partir de `00418220` e `0041829C` sao texto, nao handlers de codigo.
5. Nenhuma das duas referencias resolve a semantica do byte +3 dos registros de controles.
6. Nao ha suporte suficiente para alterar a reconstrução VB6, C# ou Python com base nesta etapa.

## 7. Proxima etapa

A investigacao deve mudar de dados textuais para referencias de codigo: recuperar xrefs de leitura dos enderecos `0041CF60`, `00418148` e dos campos internos relevantes, distinguindo instrucoes que leem ponteiros de metadata de instrucoes que calculam enderecos de handlers. Se a ferramenta de xrefs atual nao exporta referencias de dados, isso deve ser tratado como limitacao explicita; nao substituir a prova por correspondencia de strings ou busca de DWORD isolada.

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
