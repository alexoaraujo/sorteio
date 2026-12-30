# AUD-503 — CORRELACAO DE __VBA NEW2 COM PADRAO DE CRIACAO DE OBJETO VB6

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: c15309f133307d61ab5f81ed3f62e4d8dd2293e8

## 1. Objetivo

Resolver a identidade da chamada indireta observada em AUD-502, confirmar o import PE que ocupa o slot `0040129C` e comparar a forma dos argumentos com referencias tecnicas independentes sobre o helper `__vbaNew2`.

## 2. Evidencia PE direta

Arquivo: `Sorteio/Sorteio.exe`, 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

O PE e PE32 (`Magic=0x10B`), ImageBase `00400000`. O diretorio IAT tem RVA `0x1000`, tamanho `0x3B8`. O slot RVA `0x129C` esta dentro desse intervalo e corresponde a VA `0040129C`.

A tabela de imports aponta para `MSVBVM60.DLL`. O slot IAT de indice 167 (RVA `0x129C`, base RVA `0x1000`) tem thunk de lookup para RVA `0xDB80E`, hint 0, nome `__vbaNew2`.

O DWORD atualmente gravado no slot em disco e `0x6601C28C`. Esse valor e compativel com o endereco de destino esperado de um import resolvido em memoria para uma versao especifica do runtime, mas o PE em disco nao prova a base ou o destino efetivo apos relocacao/carregamento. A identificacao do simbolo vem da tabela de imports, nao do valor bruto.

## 3. Padrao local de chamada

Nos 14 callsites documentados em AUD-502, o padrao e:

```asm
cmp  dword ptr [global_slot], 0
jne  short loc_have_instance
push offset global_slot
push offset module_descriptor
call dword ptr [0040129C] ; MSVBVM60.DLL!__vbaNew2
```

Exemplos:
- `frmFundo`: global slot `004DC110`, descriptor `0040D350`, callsite `0048224D`.
- `frmImgBola`: global slot `004DC16C`, descriptor `0040CF40`, callsite `004AD8DF`.
- `frmSenhaMes`: global slot `004DC19C`, descriptor `0040D5F0`, callsite `0048D803`.
- `frmProgramacao`: global slot `004DC1B0`, descriptor `00411288`, callsite `004B4731`.

Os global slots examinados estao zerados na imagem em disco. Isso e consistente com armazenamento de instancia ainda nao inicializado no arquivo, mas o valor em disco nao prova o estado em runtime.

## 4. Correlacao independente do padrao

David Zimmer, em exemplo publico de reverse engineering de VB6, documenta a sequencia:
- comparar se ja existe instancia;
- `PUSH` do endereco de armazenamento da instancia;
- `PUSH` do endereco da estrutura COMDEF;
- `CALL [MSVBVM60!__vbaNew2]`.

O exemplo identifica o primeiro argumento como endereco onde a instancia viva sera armazenada e o segundo como estrutura que descreve CLSID/IID do objeto COM. A sequencia e estruturalmente igual a observada no binario Sorteio. Fonte: `https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all` (secoes de disassembly e COMDEF).

Uma referencia tecnica independente tambem descreve `__vbaNew2` como helper de criacao de objeto em codigo nativo VB6: `https://www.vb-decompiler.org/vb_decompiler_262.htm`.

A comparacao sustenta a interpretacao de que o primeiro argumento e um slot global de instancia e o segundo e uma estrutura de criacao/identificacao de objeto consumida por `__vbaNew2`. A forma exata do descritor especifico do Sorteio ainda precisa ser decodificada; nao se assume que todos os seus campos coincidam com o exemplo COMDEF de quatro DWORDs.

## 5. Inspecao estatica dos descriptors locais

Primeiros DWORDs dos quatro descriptors:
- `0040D350`: `00040001, 00417D20, 00000000, 004799EC, FFFFFFFF, 00000000, 00417E34, 004DC108`.
- `0040CF40`: `00070001, 00417D20, 00000000, 00479A6C, FFFFFFFF, 00000000, 00417EC4, 004DC164`.
- `0040D5F0`: `00090001, 00417D20, 00000000, 00479A2C, FFFFFFFF, 00000000, 00417F24, 004DC194`.
- `00411288`: `000A0001, 00417D20, 00000000, 004799AC, FFFFFFFF, 00000000, 00417F54, 004DC1A8`.

Padroes observaveis:
1. O primeiro DWORD varia entre descriptors.
2. O segundo DWORD e o mesmo ponteiro `00417D20`.
3. O quarto DWORD aponta para uma regiao metadata distinta por descriptor.
4. O setimo DWORD aponta para o registro de modulo correspondente.
5. O oitavo DWORD aponta para um slot global proximo, mas nao igual ao primeiro argumento passado ao helper (ex.: descriptor `0040D350` contem `004DC108`, enquanto o callsite passa `004DC110`).

A diferenca entre o ponteiro global armazenado no descriptor e o endereco passado ao helper e relevante: nao devem ser tratados como o mesmo campo. A relacao entre `004DC108` e `004DC110` ainda nao foi demonstrada.

## 6. Conclusoes

- A chamada em `0040129C` foi identificada pelo import PE como `MSVBVM60.DLL!__vbaNew2`.
- Os 14 callsites de AUD-502 seguem o padrao de verificacao de slot, push do endereco de armazenamento, push do descriptor e chamada a `__vbaNew2`.
- A correlacao com o exemplo independente sustenta fortemente a leitura como inicializacao/criacao de objeto VB6/COM, nao como registro direto de tabela de eventos.
- O segundo argumento e um descritor de criacao/identificacao de objeto, mas a semantica de cada campo interno do descriptor Sorteio continua pendente.
- Nada nesta etapa demonstra que `__vbaNew2` percorra o campo +0x20 identificado em AUD-496..AUD-500. A relacao entre o campo +0x20 e a inicializacao do objeto continua sem prova direta.

## 7. Consequencia para as hipoteses anteriores

A hipotese de que as chamadas dos callsites fossem um registrador de handlers/eventos deve ser retirada para esses 14 pontos: a evidencia aponta para o helper de criacao de objeto `__vbaNew2`. Isso nao elimina a existencia de um mecanismo separado de ligacao de eventos, apenas separa a inicializacao de objetos da investigacao de dispatch.

O campo +0x20 dos registros de modulo nao deve ser interpretado com base nestas chamadas, pois o argumento passado e o descriptor indicado em AUD-501, nao o valor-alvo +0x20. A ligacao entre ambos exige seguir os ponteiros dentro do descriptor e identificar leituras pelo runtime.

## 8. Impacto na reconstrucao

Nenhuma alteracao funcional em VB6, C# ou Python. Nao implementar construtor COM, carregamento de formulario ou wiring de eventos com base apenas neste padrao. Registrar a existencia de uma etapa de inicializacao de objeto por `__vbaNew2` e manter o layout do descriptor parcial/opaque ate validar cada campo.

## 9. Proxima etapa

1. Rastrear os campos internos dos descriptors, em especial o ponteiro comum `00417D20`, os ponteiros de metadata em `004799EC/00479A6C/00479A2C/004799AC`, o registro de modulo e os global slots.
2. Comparar o slot passado como primeiro argumento (`004DC110`, etc.) com o slot no +0x1C do descriptor (`004DC108`, etc.) e descobrir o deslocamento de 8 bytes.
3. Procurar a mesma estrutura em outros descriptors e determinar se o DWORD inicial codifica ordinal/tipo/flag, sem nomear o campo antes da validacao.
4. Separar este caminho de criacao de objeto do mecanismo de ligacao de eventos, que exige investigar `OptionalObjectInfo`, `aMethodLinkTable` e thunks de eventos com evidencias do proprio binario.
5. Nao acessar runtime ao vivo nem carregar MSVBVM60.DLL.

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
