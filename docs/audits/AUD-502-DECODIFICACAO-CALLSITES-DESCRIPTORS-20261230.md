# AUD-502 — DECODIFICACAO DE OPERANDOS DE DESCRIPTORS NA SECAO TEXT

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 63e4bd0b5f9e5625f08c1c37d537c5034b115993

## 1. Objetivo

Decodificar o contexto das ocorrencias absolutas de descriptors identificadas em AUD-501, distinguindo operandos de instrucoes x86 de dados. Determinar o padrao de chamada observado e seus limites semanticos.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

Leitura estatica de janelas de bytes em torno das ocorrencias listadas em AUD-501. O padrao foi interpretado pelas codificacoes x86 de `83 3D disp32 imm8` (CMP), `75 rel8` (JNE), `68 imm32` (PUSH imm32) e `FF 15 disp32` (CALL indireto por memoria absoluta). Nenhum processo de disassembly dinamico foi iniciado. A classificacao se apoia no alinhamento dos bytes e na sequencia de opcodes completa.

## 3. Padrao de instrucao confirmado

Nas referencias de codigo abaixo, a ocorrencia DWORD do descriptor esta no imediato da instrucao `PUSH imm32`, seguida por `CALL dword ptr [0040129C]`. A janela anterior contem uma verificacao condicional e outro PUSH:

```asm
cmp  dword ptr [global_state], 0
jne  short loc_x
push offset global_state
push offset module_descriptor
call dword ptr [0040129C]
```

O pseudocodigo acima e apenas uma representacao das instrucoes observadas. `loc_x` varia por callsite. Nao se atribui nome a rotina indireta nem semantica aos argumentos.

## 4. Callsites decodificados

| Descriptor | Callsite (VA do imediato descriptor) | Global state passado no PUSH anterior | CALL indireto |
|---|---:|---:|---|
| `0040D350` (`frmFundo`) | `0048224D` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `00482875` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `00482A26` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `00482BF8` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `00482D10` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `00482EC1` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `00482FD9` | `004DC110` | `[0040129C]` |
| `0040D350` (`frmFundo`) | `004B71BA` | `004DC110` | `[0040129C]` |
| `0040CF40` (`frmImgBola`) | `004AD8DF` | `004DC16C` | `[0040129C]` |
| `0040CF40` (`frmImgBola`) | `004B729A` | `004DC16C` | `[0040129C]` |
| `0040CF40` (`frmImgBola`) | `004D09FA` | `004DC16C` | `[0040129C]` |
| `0040D5F0` (`frmSenhaMes`) | `0048D803` | `004DC19C` | `[0040129C]` |
| `0040D5F0` (`frmSenhaMes`) | `0048D8A2` | `004DC19C` | `[0040129C]` |
| `00411288` (`frmProgramacao`) | `004B4731` | `004DC1B0` | `[0040129C]` |

Total: 14 callsites confirmados nos quatro descriptors. As ocorrencias `004799F0`, `00479A70`, `00479A30` e `004799B0` listadas em AUD-501 estao em estruturas de metadata, nao neste padrao de codigo.

## 5. Slot indireto 0040129C

Bytes no endereco `0040129C`:

`8C C2 01 66`

Interpretados como DWORD little-endian, representam o valor `0x6601C28C` no arquivo. A instrucao usa `CALL dword ptr [0040129C]`, portanto o valor armazenado e o destino indireto observado no estado estatico do arquivo.

Uma busca literal pelo DWORD `0040129C` encontrou 125 ocorrencias no arquivo, incluindo varios callsites de codigo. Isso demonstra que o slot e usado por multiplas rotinas, nao apenas pelos descriptors analisados. Nao se atribui simbolo ao destino `0x6601C28C` nem se afirma a qual DLL/export pertence sem uma resolucao independente de imports/relocations.

## 6. O que fica demonstrado

1. Os quatro descriptors sao passados como operandos imediatos de instrucoes `PUSH imm32` em codigo da secao `.text`.
2. Em cada callsite confirmado, o descriptor e precedido por outro argumento imediato que aponta para um endereco global distinto.
3. A sequencia converge para uma chamada indireta atraves do slot `0040129C`.
4. O padrao e compatível com inicializacao/registro de estruturas de modulo, mas a funcao e os argumentos ainda nao foram identificados semanticamente.
5. Para `frmProgramacao`, a evidencia agora mostra uma passagem explicita do descriptor `00411288` a essa rotina indireta em `004B4731`.

## 7. O que NAO fica demonstrado

- Nao foi identificado o nome ou prototipo da funcao chamada por `[0040129C]`.
- Nao foi provado que o primeiro ou segundo argumento tenha contrato de descriptor/estado, apesar da ordem e dos valores.
- Nao foi provado que a rotina percorra o campo +0x20.
- Nao foi estabelecida relacao entre esses callsites e os handlers de eventos VB6.
- Nao foi identificado consumidor para `0041891C` ou `004188C0`.
- Nao se pode extrapolar o padrao para descriptors sem callsite decodificado.

## 8. Impacto na reconstrucao

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. A evidencia justifica modelar uma etapa nativa de passagem/registro de descriptor, mas nao permite implementar seu contrato. O campo +0x20 continua opaco. Nao gerar callbacks, dispatch ou inicializadores equivalentes nos projetos de reconstrucao.

## 9. Proxima etapa

1. Identificar estaticamente a origem do DWORD em `0040129C`, incluindo se ha tabela de imports/relocations que permita resolver o destino `0x6601C28C`.
2. Comparar callsites de outros descriptors e verificar se repetem o mesmo par de argumentos e a mesma chamada indireta.
3. Analisar a funcao de destino apenas por evidencia estatica de imagem/imports, sem carregar runtime.
4. Rastrear se a rotina recebe/usa o descriptor e se acessa +0x20 ou os subregistros.
5. Manter o limite de AUD-488: o CSV atual nao exporta data xrefs e nao pode sustentar conclusoes sobre leitores de metadata.

## 10. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
