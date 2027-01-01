# AUD-897 — correlacao do retorno `+0x39C` com o controle Bilhete

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Escopo:** reavaliar a identidade do objeto retornado pelos dois calls `+0x39C` de `frmSorteioRandomico`, cruzando o designer externo, o inventario late-bound e a TypeLib `ctrlCartela15.ocx`. Esta auditoria nao altera FRM/FRX nem promove os calls a accessors diretos confirmados.

## Evidencias convergentes

1. **Designer nominal e classe:** `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, linha 25, declara `Begin Cartela15.ctrlCartela15 Bilhete`; o bloco informa `Left=3255`, `Top=3255`, `Width=1965`, `Height=1155`, `TabIndex=65` e `OleObjectBlob` no FRX em `0x0066`. AUD-891 confirma que os dois candidatos externos possuem o mesmo bloco de designer normalizado e o mesmo FRX. O controle `Bilhete` existe, com tipo exato `Cartela15.ctrlCartela15`, no candidato externo completo; isso nao o localiza no arquivo local incompleto nem prova o retorno do getter.

2. **Callsite e retorno:** `004BDD1D` e `004D3C87` fazem `call [vtable+0x39C]` usando `arg_8` como receiver direto do formulario/procedimento. O resultado e passado por `__vbaObjSet` e, em seguida, a chamada late-bound usa os DISPIDs `0x60030009` e `0x6003000D`. Logo, `Bilhete` nao e o receiver direto desses calls; a questao e a identidade do objeto retornado.

3. **Inventario late-bound V2:** `COM_LATEID_CORRELACAO_V2.csv` associa as duas linhas aos candidatos de controle `Bilhete`, designer type `Cartela15.ctrlCartela15`, interface `_ctrlCartela15` e membros `Inicializa` / `NumerosCartela`, com status `new_unique_name_candidate` e base `ctrlCartela15.ocx:_ctrlCartela15`. A linha e uma correlacao de nome/classe/membro, nao uma prova independente de identidade do ponteiro retornado.

4. **TypeLib:** a TypeLib publica `_ctrlCartela15` declara `Inicializa` com DISPID `0x60030009` e offset `0x07A4`, e `NumerosCartela` com DISPID `0x6003000D` e offset `0x07AC`. Os DISPIDs observados nos calls late-bound coincidem exatamente. O slot `+0x39C` e um slot chamado no receiver do formulario; nao e o offset TypeLib dos dois membros e nao deve ser confundido com eles.

## Conclusao graduada

A combinacao de (a) um controle `Bilhete` declarado no designer externo com classe `Cartela15.ctrlCartela15`, (b) a classificacao V2 das duas chamadas late-bound para `_ctrlCartela15.Inicializa` e `_ctrlCartela15.NumerosCartela`, e (c) a igualdade exata dos DISPIDs na TypeLib fornece **forte correlacao estatica de que o objeto retornado pelo getter `+0x39C` e o controle `Bilhete`**. A hipotese e agora mais forte do que uma mera possibilidade genérica de retorno Cartela15.

Ainda nao e prova conclusiva de identidade do objeto: nao foi demonstrado o corpo/contrato do slot `+0x39C`, nem um fluxo de dados que vincule seu retorno ao registro persistido do controle `Bilhete` (FRX offset `0x0066` / ObjectInfo). Por isso:

- classificar `Bilhete` como **forte candidato de retorno indireto**, nao receiver direto;
- manter `004BDD1D` e `004D3C87` fora da contagem de accessors diretos confirmados de AUD-892;
- nao reinterpretar `0x39C` como field offset do designer;
- nao atribuir semantica aos argumentos adicionais `0` e `3` sem ABI/implementacao;
- nao renomear procedures `Proc_15_*` apenas com base nesses aliases;
- preservar a ressalva de AUD-258/AUD-259 sobre identidade nominal exclusiva do descriptor `004151B0`.

## Proxima prova necessaria

Resolver o getter `+0x39C` ou seu mecanismo de dispatch no runtime VB6 e demonstrar a origem do ponteiro retornado (tabela de controles/ObjectInfo/persistencia), ou obter uma cadeia independente que ligue o retorno a `Bilhete`. Ate la, a classificacao permanece indireta e de alta confiança, mas nao conclusiva.

## Fontes locais examinadas

- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm` (designer externo, linha 25 e bloco `Bilhete`).
- `D:\Ghidra_Loto\_analysis_sql_serialization_20261223\decompiler\15_SORTEIO_EXE\03_CONTRATOS\COM_LATEID_CORRELACAO_V2.csv`.
- `D:\Ghidra_Loto\_analysis_sql_serialization_20261223\decompiler\01_EVIDENCIAS\ctrlCartela15.metadata.txt`.
- `D:\Ghidra_Loto\_analysis_sql_serialization_20261223\decompiler\02_CODIGO_RECUPERADO\COM\ctrlCartela15.typelib.md`.
- `docs/audits/AUD-891-DESIGNER-RECONCILIATION-20270101.md`.
- `docs/audits/AUD-896-RECEIVER-CORRECTION-BILHETE-20270101.md`.

### Atualizacao pela AUD-898 — indice ControlInfo

A AUD-898 acrescenta uma correlacao estrutural: o registro ControlInfo de `Bilhete` em `004156E0` tem `control_id=41`, `raw_0c=00030029`, e o gerador do inventario calcula o slot candidato `0x2F8 + 4*41 = 0x39C`. As duas chamadas que usam `[Me+0x39C]` correspondem unicamente a esse registro. O gerador deixa explicito que o slot e candidato calculado e que o receiver real do getter nao foi provado; portanto, a conclusao agora e forte identificacao estrutural por indice de controle, nao prova absoluta do ponteiro em runtime. Ver `AUD-898-OBJECTINFO-CONTROL-GETTER-SLOT-CORRELATION-20270101.md` e CSV.
