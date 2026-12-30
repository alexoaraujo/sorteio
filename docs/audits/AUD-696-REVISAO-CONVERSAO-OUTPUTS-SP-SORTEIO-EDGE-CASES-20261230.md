# AUD-696 — Revisão estática das conversões de outputs de sp_SORTEIO

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Escopo e método

Revisão estática dos adapters C#/Python e de seus testes para a chamada `dbo.sp_SORTEIO`, considerando a evidência do binder VB6 registrada em AUD-688 e AUD-694. Nenhum teste ou build foi executado; nenhum provider, SQL Server ou banco foi acessado.

## Evidência atual nos adapters

- C#: `SorteioRepository.ReadResult` converte `@Cd_Jogada` e `@Qt_JogadoresParaBater` por `Vb6Compat.ToInt16`, `@FimRodada` por `ToBoolean` e mapeia `DBNull` de `@Cartela` para string vazia.
- Python: `SorteioRepository.register_ball` converte os dois outputs numéricos por `to_vb6_i2`, `FimRodada` por `to_vb6_boolean` e mapeia `Cartela is None` para string vazia.
- C# harness cobre outputs numéricos ordinários, `FimRodada=-1` e `DBNull` apenas para `Cartela`.
- Python teste de sucesso cobre um resultado fake ordinário (`Cd_Jogada=7`, `Qt_JogadoresParaBater=2`, `FimRodada=0`) e valida conversões I2 nos limites/overflow em teste separado.

## Lacunas identificadas

1. Não há teste explícito de output numérico nulo/ausente (`DBNull` no C# ou `None` no Python). O comportamento atual é lançar exceção de conversão, mas não há contrato primário que determine se tal output é impossível, inválido ou deve ter fallback.
2. Não há teste do limite/overflow dos valores numéricos através do método completo `ReadResult`/mapeamento de linha, embora a conversão I2 Python tenha teste unitário de intervalo.
3. O harness C# valida `@FimRodada` como `SmallInt`; o histórico documental registra binder ADO `adInteger` e assinatura SQL `smallint`. Esta auditoria não consegue determinar se a diferença vem de conversão intermediária, documentação, tipo de parâmetro ADO ou mudança de contrato. Não alterar o tipo por inferência.
4. Os testes não demonstram o comportamento de arredondamento/coerção dos outputs quando o provider retorna tipos numéricos diferentes dos esperados.
5. A descrição XML de `Vb6Compat` e a docstring Python atribuem a conversão ao copyback observado; a evidência de slots COM/ADO ainda é incompleta, portanto essa atribuição deve continuar tratada como compatibilidade reconstruída/documentada, não validação dinâmica do caminho legado.

## Decisão

Não modificar os adapters nem definir fallback para outputs nulos sem assinatura SQL original e evidência de runtime isolado. Melhorias de teste podem ser acrescentadas após definir um contrato válido para NULL, tipo numérico e arredondamento. A cobertura atual permanece offline e não comprova integração.

## Integridade

- C# `SorteioRepository.cs`: blob `36a34c973e9f22202a157a007c95269c3d914b5c`.
- C# `Vb6Compat.cs`: blob `8bd6550e55fd6c9ee6983f2498d2321a3268a963`.
- Python `repository.py`: blob `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`.
- Python `vb6_compat.py`: blob `3a64a89de462f94369bfdbd4a77244b149d0c7ca`.
- Harness C# e testes Python inspecionados em AUD-694.

Análise estática apenas. Sem execução de testes/build, SQL ou acesso ao banco.
