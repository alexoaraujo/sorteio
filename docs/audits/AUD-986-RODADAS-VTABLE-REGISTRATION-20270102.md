# AUD-986 - registro dos oito builders Rodadas na tabela de ponteiros de metodo de frmSorteioRandomico

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary: Sorteio/Sorteio.exe
PE SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-955, AUD-960, AUD-984 e Sorteio/decompile/Sorteio.bas.

## 1. Resultado

Os oito builders Proc_15_27 a Proc_15_34 estao registrados em oito slots consecutivos da tabela de ponteiros de metodo (vtable-like) iniciada em 00415D00, identificada em AUD-960. Os slots zero-based 31 a 38 apontam para oito stubs JMP distintos, cada um redirecionando para o corpo nativo do builder correspondente.

A tabela contem 53 ponteiros nao nulos, seguidos pelo terminador nulo no slot 53. A presenca dos oito metodos na tabela demonstra registro na tabela de dispatch de metodos; nao prova que cada um seja invocado durante uma execucao concreta. A associacao com frmSorteioRandomico e corroborada pelos nomes de formulario preservados nos oito blocos de procedimento e pelos dois metodos-ancora de formulario ja identificados em AUD-960.

## 2. Crosswalk tabela -> stub -> procedimento

| Slot | Endereco da entrada | Ponteiro da tabela | Stub JMP | Corpo nativo |
|---:|---|---|---|---|
| 31 | 00415D7C | 00417BEF | JMP 004C1B80 | Proc_15_27_4C1B80 |
| 32 | 00415D80 | 00417BFC | JMP 004C31C0 | Proc_15_28_4C31C0 |
| 33 | 00415D84 | 00417C09 | JMP 004C4800 | Proc_15_29_4C4800 |
| 34 | 00415D88 | 00417C16 | JMP 004C5E40 | Proc_15_30_4C5E40 |
| 35 | 00415D8C | 00417C23 | JMP 004C7480 | Proc_15_31_4C7480 |
| 36 | 00415D90 | 00417C30 | JMP 004C8C10 | Proc_15_32_4C8C10 |
| 37 | 00415D94 | 00417C3D | JMP 004CA3A0 | Proc_15_33_4CA3A0 |
| 38 | 00415D98 | 00417C4A | JMP 004CBB30 | Proc_15_34_4CBB30 |

O ponteiro da tabela e igual ao endereco da instrucao JMP do stub. Os oito alvos foram confirmados por disassembly estatico e comparados com procedure_start_va no inventario AUD-955.

## 3. Prefixos adjustor e endereco real de dispatch

Cada stub tem, oito bytes antes da instrucao JMP, uma instrucao:

~~~asm
sub dword ptr [esp + 4], 0xffff
~~~

A tabela, entretanto, aponta para a instrucao JMP, nao para o endereco do SUB. Portanto, o caminho que usa o ponteiro da tabela entra diretamente no JMP e nao executa o SUB anterior. O prefixo adjacente e bytes anteriores ao entrypoint registrado; nao deve ser incorporado ao comportamento da chamada por essa entrada.

Esta distincao e consistente com a fronteira de thunk documentada em AUD-959/AUD-960: a identidade do entrypoint deve ser obtida do ponteiro real da tabela, e nao inferida a partir de bytes imediatamente anteriores.

## 4. Reconciliacao com os chamadores no BAS

AUD-984 encontrou quatro chamadas nomeadas na listagem BAS: duas para Proc_15_29 e duas para Proc_15_33, ambas originadas em Proc_15_24_4C1220. Os outros seis nao tem referencia direta nomeada nessa listagem.

AUD-986 acrescenta a evidencia de que os oito procedimentos estao registrados na tabela de ponteiros de metodo. Assim:

- Proc_15_29 e Proc_15_33: registrados na tabela e chamados diretamente pelo dispatcher decompilado.
- Proc_15_27, Proc_15_28, Proc_15_30, Proc_15_31, Proc_15_32 e Proc_15_34: registrados na tabela, sem chamada direta nomeada encontrada no BAS examinado.

A ausencia de chamada nomeada nao autoriza classificacao como codigo morto. Os metodos podem ser alcancados por dispatch indireto ou outros caminhos que nao aparecem como chamada simbolica direta na listagem BAS.

## 5. Artefatos e limites

- Script: tools/vb6_rodadas_vtable_registration_audit.py.
- Teste: tools/tests/test_vb6_rodadas_vtable_registration_audit.py.
- Saidas: AUD-986-RODADAS-VTABLE-REGISTRATION-20270102.json/.csv.
- A auditoria e estaticamente reproduzivel a partir do PE, do inventario AUD-955 e dos campos owner_form do AUD-984.
- Nenhum metodo foi chamado, nenhum formulario foi iniciado e nenhum banco foi conectado.
- Registro na tabela de ponteiros prova dispatch-table membership, nao invocacao em runtime.
