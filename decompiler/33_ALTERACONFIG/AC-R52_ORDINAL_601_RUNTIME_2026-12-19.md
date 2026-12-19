# AC-R52 — resolução do ordinal 601 do runtime VB6

Data: 2026-12-19  
Branch: `decompiler`  
Runtime alvo: `decompiler/utilitários/MSVBVM60.DLL`  
SHA-256 esperado: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## Motivação

A função `FUN_0040B130` chama `MSVBVM60.DLL` por ordinal 601 em `0040B575`. A sequência prepara dois ponteiros locais:
- `0040B56D`: endereço do Variant/array local em `[EBP-0x24]`;
- `0040B570`: endereço do Variant local em `[EBP-0x20]`;
- `0040B575`: chamada indireta pela IAT para ordinal 601.

A identificação nominal do ordinal não será inferida a partir de listas de imports de outros executáveis. Algumas fontes públicas misturam símbolos nomeados com ordinais desconhecidos e não substituem a tabela de exports da cópia exata do runtime.

## Alteração reproduzível

O script `decompiler/33_ALTERACONFIG/msvbvm60_ordinal_lookup.py` foi ampliado de `{681,689,690}` para `{601,681,689,690}`. O SHA-256 esperado do runtime continua validado antes de ler a tabela PE de exports.

O workflow `.github/workflows/MSVBVM60-ordinal-lookup.yml` foi atualizado para:
- `actions/checkout@v7`;
- `actions/setup-python@v7`;
- `actions/upload-artifact@v7`;
- incluir ordinal 601 na etapa de resolução.

Commits:
- Script: `bbafa63c7632ad269a7a867d2c8947dbd79335fb`
- Workflow: `71d9e77c2eb137dac0b8418e4732a2f3fe17de2c`

## Estado

<badge> PENDENTE </badge> A consulta do export ainda não foi executada contra a cópia do runtime. O commit via API não produziu um novo workflow run observável até este checkpoint. O run anterior `50332665886` resolveu apenas 681, 689 e 690; não prova o ordinal 601.

## Próximo passo

Executar manualmente o workflow `MSVBVM60 ordinal lookup for AlteraConfig persistence` na branch `decompiler`, confirmar a exportação exata do ordinal 601 e então atualizar a interpretação de `FUN_0040B130`. Até essa validação, manter o destino como `Ordinal_601` e não atribuir semântica à chamada.
