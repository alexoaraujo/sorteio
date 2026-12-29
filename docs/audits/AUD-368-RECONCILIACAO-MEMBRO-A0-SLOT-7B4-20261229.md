# AUD-368 — Reconciliacao do membro +0xA0 e do slot indireto +0x7B4

**Data:** 2026-12-29  
**Repositorio:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binario de referencia:** `main:Sorteio/Sorteio.exe`  
**Escopo:** callsite `Proc_15_38_4D0750`, inicializacao de metadados de membros no proprio `frmSorteioRandomico.frm`, e ocorrencia comparativa em `ctrlPainel.123`.

## 1. Membro +0xA0 identificado como NBolaAtual

No frame `004D0750`, o trecho `004D138C–004D13A4`:

- `004D138C`: carrega a instancia em `arg_8`;
- `004D138F`: le `[arg_8 + 0xA0]`;
- `004D1396`: converte o valor por `__vbaI2Str`;
- `004D139E`: converte o inteiro por `__vbaUI1I2`;
- `004D13A4`: grava o byte em `var_EC`.

Em seguida, `var_EC` e passado ao binder em `004D13CF`, cujo contrato ADO foi recuperado em AUD-365: parametro `BolaSorteada`, tipo ADO `adUnsignedTinyInt`, direcao Input.

A correlacao decisiva esta na rotina de inicializacao de metadados do mesmo arquivo, em `004D8659–004D86AB`:

- `004D8659`: grava a string `NBolaAtual`;
- `004D867E`: carrega a instancia;
- `004D8681`: calcula `[ebx + 0xA0]`;
- `004D8687`: prepara o indice ordinal `0x29`;
- `004D868C`: associa o endereco do membro a estrutura de metadados;
- `004D86AB`: chama o helper de inicializacao de metadados.

O bloco imediatamente anterior associa o nome `QtBolaSorteada` ao ordinal `0x28`; o bloco seguinte associa `qryAtu_DtHrSorteio` ao ordinal `0x2A`. A sequencia e contigua e reforca a correspondencia do ordinal `0x29` com o endereco `+0xA0`.

**Conclusao:** o membro de instancia em `+0xA0` e identificado pelo metadado VB6 como `NBolaAtual`. Seu valor e lido, convertido para byte e usado como entrada `BolaSorteada` no callsite auditado. Isso nao significa que o nome do parametro SQL e igual ao nome do membro: sao nomes em camadas diferentes.

## 2. Evidencia do slot indireto +0x7B4

No mesmo frame:

- `004D13DB–004D13DE`: prepara o endereco de `var_24`;
- `004D13DF–004D13E2`: carrega o ponteiro do objeto a partir de `arg_8`;
- `004D13E4–004D13E8`: passa a instancia e chama `[vtable + 0x7B4]`;
- `004D13F5`: executa `rtcDoEvents`.

A busca literal encontrou outra chamada ao mesmo deslocamento de vtable em `ctrlPainel.123`, em `0x1100AF48–0x1100AF4A`, seguida de verificacao de HRESULT e tratamento de erro. Isso confirma que o indice de slot aparece em outro modulo, mas nao prova identidade de IID, tipo concreto do receptor ou semantica do metodo.

## 3. Limites da identificacao COM

- Nao ha, nesta evidencia, IID, typelib, declaracao de interface ou contrato independente que permita nomear o metodo em `+0x7B4`.
- A ocorrencia em `ctrlPainel.123` nao autoriza transferir nome ou semantica de metodo para o receptor de `frmSorteioRandomico`.
- O parametro local `var_24` e passado por endereco ao metodo, mas seu significado nao e inferido apenas pela posicao na pilha.
- O slot deve permanecer como chamada COM indireta nao tipada na reconstrução ate surgir contrato verificavel.

## 4. Consequencia para C# e Python

O nome de dominio `NBolaAtual` pode ser usado para documentar a origem do argumento `BolaSorteada` na camada de compatibilidade, mantendo a separacao entre estado do formulario e contrato SQL. Nao adicionar abstracao com nome de negocio para o slot `+0x7B4`; manter a fronteira como colaborador/porta nao tipada ou ainda nao implementada.

## 5. Integridade e seguranca

Analise estatica de arquivos desassemblados. O executavel original nao foi executado. Nenhum OCX/ActiveX foi registrado ou carregado. Nenhum banco foi conectado, nenhuma stored procedure foi executada e nenhum DML foi realizado. Nenhuma alteracao foi feita em `main`.
