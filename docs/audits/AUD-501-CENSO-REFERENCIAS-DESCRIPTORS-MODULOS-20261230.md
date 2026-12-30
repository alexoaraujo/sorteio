# AUD-501 — CENSO DE REFERENCIAS ABSOLUTAS A DESCRIPTORS DE MODULOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 95ac3aa76b3f2a0659be77ab8f9b8a3fe7dc8c58

## 1. Objetivo

Como AUD-500 nao encontrou referencias absolutas literais em codigo para os alvos +0x20, esta etapa volta um nivel na cadeia e inventaria ocorrencias DWORD absolutas dos descriptors de modulo. A intencao e identificar candidatos a pontos de consumo/registro, sem confundir ocorrencia de bytes com xref de instrucao.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

Busca literal por cada DWORD little-endian em todo o arquivo. Para offsets da secao `.text`, VA = `00400000 + file_offset`. Os enderecos abaixo sao localizacoes de bytes coincidentes; nao foram todos decodificados como instrucoes. Ocorrencias em metadata/records foram separadas das localizacoes na secao `.text`.

## 3. Resultados

### 3.1 Descriptor 0040CCD8 — frmConfigGeralRodada

Ocorrencias:
- `0040CCD4` — regiao do proprio descriptor/metadata;
- `00417E04` — registro de modulo associado a `frmConfigGeralRodada`.

Nenhuma ocorrencia literal adicional na secao `.text` foi encontrada nesta varredura.

### 3.2 Descriptor 0040D350 — frmFundo

Ocorrencias:
- `0040D454`, `0040D4E8`, `0040D568` — regiao de descriptors/metadata;
- `00417E34` — registro de modulo;
- `004799F0`, `0048224D`, `00482875`, `00482A26`, `00482BF8`, `00482D10`, `00482EC1`, `00482FD9`, `004B71BA` — offsets convertidos em VAs na secao `.text`.

### 3.3 Descriptor 0040CC68 — basRotinasBingo

Ocorrencia:
- `00417E64` — registro de modulo.

Nenhuma outra ocorrencia DWORD literal encontrada no arquivo.

### 3.4 Descriptor 0040CF40 — frmImgBola

Ocorrencias:
- `0040D020`, `0040D06C` — regiao de descriptors/metadata;
- `00417EC4` — registro de modulo;
- `00479A70`, `004AD8DF`, `004B729A`, `004D09FA` — offsets convertidos em VAs na secao `.text`.

### 3.5 Descriptor 0040CDB8 — basSenhaMes

Ocorrencias:
- `0040CDB4` — regiao imediatamente adjacente ao descriptor;
- `00417EF4` — registro de modulo.

Nenhuma ocorrencia literal adicional na secao `.text` foi encontrada nesta varredura.

### 3.6 Descriptor 0040D5F0 — frmSenhaMes

Ocorrencias:
- `0040D704`, `0040D798`, `0040D7F4` — regiao de descriptors/metadata;
- `00417F24` — registro de modulo;
- `00479A30`, `0048D803`, `0048D8A2` — offsets convertidos em VAs na secao `.text`.

### 3.7 Descriptor 00411288 — frmProgramacao

Ocorrencias literais encontradas:
- `00411A14`, `00411A94`, `00411AF4`, `00411B98`, `00411C3C`, `00411CC0`, `00411D44`, `00411DC8`, `00411E6C`, `00411EFC`, `00411F90`, `00412034`, `00412094`, `00412138`, `00412198`, `004121F8`, `00412258`, `004122B8`, `00412318`, `004123C0`, `00412420`, `00412480`, `00412520`, `00412580`, `004126D4`, `00412734`, `004127DC`, `0041283C`, `0041289C`, `004128FC`, `0041295C`, `004129BC`, `00412A5C`, `00412B00`, `00412BA8`, `00412C48`, `00412CF0`, `00412D90`, `00412DF0`, `00412E94`, `00412F18`, `00412FA8`, `0041302C` — regiao de metadata/descriptor;
- `00417F54` — registro associado a `frmProgramacao`;
- `004799B0`, `004B4731` — localizacoes na secao `.text`.

A quantidade maior de ocorrencias para `00411288` sugere que o descriptor participa de uma estrutura de metadata com multiplas referencias. Nao prova que cada ocorrencia seja uma chamada ou acesso de codigo.

## 4. Interpretacao e limites

1. Os descritores `0040D350`, `0040CF40`, `0040D5F0` e `00411288` possuem ocorrencias absolutas adicionais na faixa da secao `.text`; sao candidatos para disassembly contextual.
2. `0040CCD8`, `0040CC68` e `0040CDB8` nao apresentaram ocorrencias adicionais na secao `.text` nesta busca literal.
3. Uma sequencia de quatro bytes pode aparecer em dados embutidos, operandos, immediates ou acidentalmente; a classificacao como xref de codigo exige decodificar a instrucao e seu contexto.
4. A busca nao detecta referencias relativas, indiretas, relocadas ou valores calculados em runtime.
5. A presenca de referencias a descriptors nao demonstra que o codigo consuma o campo +0x20 do registro; sao niveis distintos da estrutura.
6. Nao foi executado Ghidra headless nem produzido novo CSV de data references.

## 5. Proxima etapa

Priorizar a validacao de contexto das localizacoes `004799F0`, `00479A70`, `00479A30`, `004799B0`, `004B71BA`, `004B729A`, `004D09FA` e `004B4731`. Para cada uma, decodificar bytes suficientes antes/depois e determinar se o DWORD e parte de uma instrucao valida ou de dados. Somente depois registrar xref de codigo e identificar o fluxo de consumo do descriptor.

## 6. Impacto na reconstrucao

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. Os descriptors permanecem referencias de metadata; o campo +0x20 continua opaco. Nao criar codigo de enumeracao de controles/eventos ou callbacks com base apenas nas ocorrencias aqui listadas.

## 7. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
