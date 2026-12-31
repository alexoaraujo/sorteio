# AUD-783 — Validação integrada do parser MSFT com função e variável

Data: 2026-12-31  
Branch: `reconstruction/vb6-source-parser-20261230`  
Escopo: revisão estática do parser e criação de fixture sintética; sem execução de binários ou componentes.

## Objetivo

Fechar a lacuna identificada em AUD-780/AUD-781: o teste anterior exercitava `parse_var_record` isoladamente, mas não verificava o percurso integrado de uma TypeInfo que contém simultaneamente FUNCDESC e VARDESC, seguido dos arrays auxiliares de MEMBERID e offsets de nome.

## Alterações

1. Em `tools/tests/test_vb6_typelib_inventory.py`, foi criada a fixture `build_msft_typeinfo_with_function_and_variable()`.
2. A fixture contém uma TypeInfo, um FUNCDESC de 24 bytes e um VARDESC de 20 bytes, com `cFuncs=1` e `cVars=1`.
3. O teste integrado verifica:
   - nome da TypeInfo;
   - contagens declaradas e efetivamente percorridas;
   - nome e DISPID do membro de função;
   - nome, DISPID e VARKIND da variável;
   - ordenação dos dois MEMBERIDs antes dos dois offsets de nome.
4. `tools/README-vb6-typelib-inventory.md` foi corrigido para distinguir o teste unitário de VARDESC já existente da nova fixture integrada.

## Revisão estática do parser

- O início dos registros auxiliares é calculado como `mem + 4 + block_size`.
- O array de MEMBERIDs é indexado por `cFuncs + cVars`.
- O array de offsets de nomes começa depois de todos os MEMBERIDs.
- Os índices das variáveis começam em `cFuncs`, não em zero.
- O percurso de FUNCDESC e VARDESC está limitado por `block_end`.
- O parser mantém contagens declaradas e percorridas separadas; registros truncados não são completados por inferência.

## Resultado e limites

- Fixture integrada adicionada ao repositório: **sim**.
- README alinhado: **sim**.
- Suíte Python executada: **não**.
- `py_compile` executado: **não**.
- Parser executado contra OCX: **não**.
- Carregamento/execução/registro COM: **não realizado**.
- Prova de dispatch/runtime dos 15 callsites late-bound: **não obtida**.

A fixture sintética valida a estrutura que o teste constrói, mas não é uma especificação independente do formato MSFT nem substitui a execução da suíte. Permanecem necessárias fixtures com múltiplos membros, registros com parâmetros, tamanhos/flags variados e validação em ambiente Python disponível.

## Próximas ações

1. Executar `python -m unittest discover -s tools/tests -v` e `python -m py_compile tools/vb6_typelib_inventory.py` em ambiente autorizado.
2. Corrigir qualquer falha antes de executar o parser contra os quatro recursos MSFT, sempre por leitura de bytes.
3. Preservar os resultados como evidência estática; não atribuir DISPID a callsite sem recuperar o argumento efetivo da chamada late-bound.
4. Prosseguir com a investigação dos 15 callsites sem carregar OCX/DLL nem ativar COM.

## Commits

- Fixture integrada: `948fd65ed48d40620401c1b86bc4c47afc69cc7c`.
- README: `980f9ac4198058f56229e09227b6a217b5d664d3`.

