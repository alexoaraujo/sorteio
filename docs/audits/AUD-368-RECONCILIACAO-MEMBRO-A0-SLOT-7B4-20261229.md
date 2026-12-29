# AUD-368 — Reconciliacao do membro +0xA0 e do slot indireto +0x7B4

**Data:** 2026-12-29  
**Repositorio:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binario de referencia:** `main:Sorteio/Sorteio.exe`  
**Escopo:** callsite `Proc_15_38_4D0750`, arquivo desassemblado `frmSorteioRandomico.frm`, e ocorrencia comparativa em `ctrlPainel.123`.

## 1. Evidencia do membro +0xA0

No frame `004D0750`, o trecho `004D138C–004D13A4` executa:

- `004D138C`: carrega o receptor/argumento de instancia em `arg_8`;
- `004D138F`: le `[arg_8 + 0xA0]`;
- `004D1396`: converte o valor por `__vbaI2Str`;
- `004D139E`: converte o inteiro resultante por `__vbaUI1I2`;
- `004D13A4`: grava o byte em `var_EC`.

Em seguida, `var_EC` e passado ao binder em `004D13CF`, cujo contrato ADO foi recuperado em AUD-365: parametro nominal `BolaSorteada`, tipo ADO `adUnsignedTinyInt`, direcao Input. O binder tambem recebe o endereco `arg_8 + 0x70`, ja correlacionado a `ID_Rodada` em AUD-328.

**Conclusao limitada:** o conteudo do membro `+0xA0` e a origem imediata do valor convertido para o argumento `BolaSorteada` nessa chamada. O nome simbolico original do membro e sua origem funcional anterior nao foram recuperados. Nao se atribui nome de controle ao offset.

## 2. Evidencia do slot indireto +0x7B4

No mesmo frame:

- `004D13DB–004D13DE`: prepara o endereco de `var_24`;
- `004D13DF–004D13E2`: carrega o ponteiro do objeto a partir de `arg_8`;
- `004D13E4–004D13E8`: passa a instancia e chama `[vtable + 0x7B4]`;
- `004D13F5`: executa `rtcDoEvents`.

A busca literal no conjunto desassemblado encontrou outra chamada ao mesmo deslocamento de vtable em `ctrlPainel.123`, em `0x1100AF48–0x1100AF4A`, seguida de verificacao de HRESULT e tratamento de erro. Isso confirma que o indice de slot tambem aparece em outro modulo, mas nao prova identidade de IID, tipo concreto do receptor ou semantica do metodo.

## 3. Limites e decisao de reconstrução

- Nao ha, nesta evidencia, IID, typelib, declaracao de interface ou contrato independente que permita nomear o metodo em `+0x7B4`.
- A ocorrencia em `ctrlPainel.123` nao autoriza transferir o nome ou semantica de um metodo para o receptor de `frmSorteioRandomico`.
- O parametro local `var_24` e passado por endereco ao metodo, mas seu significado nao e inferido apenas pela posicao na pilha.
- O slot deve permanecer como chamada COM indireta nao tipada na reconstrução ate surgir contrato verificavel.
- O campo `+0xA0` deve permanecer como membro de origem do valor `BolaSorteada`, sem nome simbolico inventado.

## 4. Consequencia para C# e Python

Nao adicionar uma abstracao com nome de negocio para o slot `+0x7B4`. Manter a fronteira como colaborador/porta nao tipada ou ainda nao implementada, documentando a lacuna de equivalencia. A conversao do valor de `+0xA0` para byte pode ser testada isoladamente, mas a origem do valor deve continuar explicitamente nao resolvida. Nenhuma nova chamada SQL e justificada por esta auditoria.

## 5. Integridade e seguranca

Analise estatica de arquivos desassemblados. O executavel original nao foi executado. Nenhum OCX/ActiveX foi registrado ou carregado. Nenhum banco foi conectado, nenhuma stored procedure foi executada e nenhum DML foi realizado. Nenhuma alteracao foi feita em `main`.
