# Inventário estático de TypeLib MSFT

Ferramenta genérica para examinar recursos TYPELIB/MSFT embutidos em PE (OCX/DLL), somente por leitura de bytes. Não usa LoadLibrary, COM, regsvr32, registro, execução ou instanciação de controles.

## Uso

```powershell
python tools/vb6_typelib_inventory.py --binary TDBNumber=Sorteio/tinumb6.ocx --binary TDBDate=Sorteio/tidate6.ocx --binary TDBTime=Sorteio/titime6.ocx --binary DataWidgets=Sorteio/ssdw3bo.ocx --out build/typelib-inventory
```

Para varrer um conjunto amplo de DLLs/OCXs, use `--skip-no-typelib`: arquivos PE sem recurso MSFT TypeLib são registrados em `skipped_binaries`; erros de leitura ou de parsing de um recurso encontrado continuam fatais. O modo não carrega nem registra módulos. Para uma TypeLib MSFT avulsa (por exemplo, um arquivo `.TLB` sem contêiner PE), use `--typelib NAME=PATH`; formatos avulsos diferentes de MSFT são registrados como ignorados quando `--skip-no-typelib` está ativo.

Saídas:
- `typelib-inventory.json`: recursos, SHA-256, TypeInfo/IID e membros.
- `typelib-members.csv`: uma linha por membro, distinguindo `FUNCTION` e `VARIABLE`, com DISPID e metadados estruturais disponíveis.

`function_count_parsed` e `variable_count_parsed` devem ser comparados com as respectivas contagens declaradas. Diferenças exigem revisão do layout/versão MSFT antes de usar os resultados. Tipos definidos pelo usuário, aliases, parâmetros opcionais e flags são representações estruturais; não equivalem a uma assinatura VB6 confirmada.

Recursos TypeLib em formato SLTG são extraídos sem execução e preservados em `sltg-resources/`. O workflow os decodifica com `winedump-stable` (pacote Ubuntu `wine64-tools`) para registrar TypeInfo, membros e campos `vtblpos`; falhas do decodificador permanecem explícitas no artefato. A saída é evidência estrutural, não prova de identidade de interface em runtime. Recursos com assinatura MSFT que o parser local não consegue decodificar também são preservados em `unsupported-msft-resources/` e enviados ao mesmo decodificador estático, evitando descartar silenciosamente um segundo recurso TypeLib no mesmo PE.

## Testes

```powershell
python -m py_compile tools/vb6_typelib_inventory.py
python -m unittest tools.tests.test_vb6_typelib_inventory -v
python -m unittest discover -s tools/tests -v
```

## Limites e segurança

- Não executa nem carrega EXE/DLL/OCX/TLB.
- Não registra nem instancia componentes COM.
- Não acessa banco de dados.
- O parser identifica recursos MSFT e lê tabelas TypeInfo/membros; não prova que o controle era usado em runtime.
- DISPID/invkind extraídos devem ser correlacionados com callsites e interfaces corretas antes de atribuir semântica.
- Formatos MSFT podem variar; qualquer parse truncado/inconsistente deve ser tratado como pendência, não preenchido por heurística.
- A validação Linux/bytes-only não substitui teste de compatibilidade COM em Windows.

## Estado de validação (AUD-780/AUD-781/AUD-786)

**Validação automatizada concluída com sucesso** no GitHub Actions, runner Ubuntu 24.04 / CPython 3.12:
- `py_compile`: PASS.
- Testes focados `tools.tests.test_vb6_typelib_inventory`: **10/10 PASS**.
- Suíte completa `tools/tests`: **25/25 PASS**.
- Inventário bytes-only dos quatro OCXs: **4/4 PASS**.
- Totais extraídos: **223 TypeInfos, 930 registros de função e 988 registros de variável**.
- JSON/CSV de saída e upload do artefato: PASS.

Execução de referência: [GitHub Actions run 52946660860](https://github.com/alexoaraujo/sorteio/actions/runs/52946660860), commit testado `f190cc1ce07c2e96c8510859de09efc8d08b159f`. Artefato: [vb6-typelib-inventory-52946660860-1](https://github.com/alexoaraujo/sorteio/actions/runs/52946660860/artifacts/18321953800), SHA-256 `3a6427b44c738361377a299dd3797fb52066d7e2a19470f1ceed3f71a58ceaeb`.

As correções cobertas pelo ciclo de validação incluem o layout da fixture integrada FUNCDESC/VARDESC, o offset do nome no recurso PE e o tratamento de segmentos MSFT de tamanho zero com offset sentinela. O histórico do Actions contém as tentativas anteriores que falharam antes da correção; o run de referência acima está verde.

A extração independente identificou recursos MSFT nos três OCXs True DBInput e em `ssdw3bo.ocx`. Os TypeInfo `ITDBNumber`, `ITDBDate` e `ITDBTime` tiveram contagens de funções coincidentes. Para `_DSSDBCombo`, foram extraídas 35 funções e 85 variáveis; os membros `Text` (DISPID `0xFFFFFDFB`) e `Value` (DISPID `0x2E`) foram identificados estruturalmente. A fixture sintética integrada cobre uma TypeInfo com uma função e uma variável; ainda é recomendável ampliar a cobertura para múltiplos membros, tamanhos e flags.

**Pendências explícitas:** execução/compatibilidade COM em Windows não validada; equivalência runtime não provada; os 15 callsites LateId de `cmdProcessar` continuam sem propriedade efetivamente confirmada. Contagens coincidentes não garantem, isoladamente, que cada nome/DISPID/assinatura esteja correto.

Consulte:
- `docs/audits/AUD-780-INVENTARIO-BINARIOS-TYPELIB-ESTADO-VALIDACAO-20261231.md`
- `docs/audits/AUD-781-EXTRACAO-TYPELIB-TRUE-DBINPUT-LATEBOUND-20261231.md`
- `docs/audits/AUD-786-VALIDACAO-GITHUB-PARSER-TYPELIB-20261231.md`
