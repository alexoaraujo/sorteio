# AUD-333 — Origem de StatusRodada em AchaJogoRodadaAtual: reconciliação e limite de evidência

**Data:** 2026-12-29
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário de referência:** `Sorteio/Sorteio.exe`, ref `main`
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, VA `004CE2B0`.

## 1. Objetivo

Dar continuidade à AUD-331, identificando a origem semântica do valor enviado ao parâmetro ADO `StatusRodada` do wrapper `Rotinas.Proc_14_8_4A9530`.

## 2. Evidência consolidada

A AUD-331 registra a sequência de instruções em `004CE902–004CE92D`:

- `004CE902`: zera a palavra baixa do local `[EBP-0xD0]`;
- `004CE90A`: prepara `[EBP-0x68]` como argumento de uma chamada indireta via IAT em `0040127C`;
- `004CE915`: grava `AX` em `[EBP-0xCC]`;
- `004CE91B–004CE92A`: prepara os três argumentos do wrapper;
- `004CE92D`: chama `Proc_14_8`.

A associação posicional confirmada é:

| Parâmetro ADO | Origem no chamador | Conclusão |
|---|---|---|
| `StatusRodada` | local `[EBP-0xCC]`, alimentado pelo retorno em `AX` da chamada indireta | valor derivado; não é imediato literal no ponto da chamada |
| `Fl_Interrompida` | local `[EBP-0xD0]`, palavra baixa zerada em `004CE902` | argumento preparado com zero |
| `ID_Rodada` | argumento `pID_Rodada` da função | identidade do registro-alvo |

O wrapper recebe `StatusRodada` como `adTinyInt` de entrada, `Fl_Interrompida` como `adInteger` de entrada e `ID_Rodada` como `adInteger` de entrada. Seu SQL textual é:

```sql
UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?
```

## 3. Resultado desta sequência

A cadeia de dados está fechada apenas até o retorno da chamada indireta em `0040127C`. A análise disponível não identifica com segurança:

1. o símbolo/import associado ao slot IAT `0040127C`;
2. a atribuição que inicializa ou altera o Variant/local `[EBP-0x68]`;
3. a transformação aplicada por essa chamada auxiliar para produzir `AX`;
4. o valor numérico efetivamente enviado como `StatusRodada` em cada caminho de execução.

A presença da string `Select StatusRodada From Rodadas Where ID_Rodada = ` no contexto da rotina é evidência de uma consulta textual referenciada pela função, mas, isoladamente, não prova que o Variant `[EBP-0x68]` seja preenchido por esse SELECT, nem qual campo de Recordset é lido, nem se há conversão antes do UPDATE.

## 4. Não inferências

Não atribuir rótulo de negócio ou enum ao valor de `StatusRodada`. Não equiparar o resultado auxiliar a um status constante. Não concluir que o UPDATE foi executado, aceito pelo servidor ou confirmado em transação. A preparação de `Fl_Interrompida=0` também não comprova persistência.

## 5. Próxima evidência necessária

Para fechar a origem, a próxima etapa deve reconstruir, em nível de instrução, o bloco completo da rotina entre a preparação do Variant `[EBP-0x68]` e a chamada em `004CE90A`, identificando:

- todos os stores para `[EBP-0x68]` e os respectivos caminhos de controle;
- o slot IAT `0040127C` e seu símbolo importado no diretório de imports do PE;
- a origem do objeto/Recordset associado ao SELECT de `StatusRodada`;
- o método de leitura do campo e a conversão até `AX`.

Até que esses elos estejam demonstrados, a conclusão correta permanece **origem semântica não resolvida**.

## 6. Segurança e integridade

Trabalho de inspeção estática e leitura do repositório. O executável não foi iniciado; nenhum banco de dados foi conectado; nenhum SQL/DML foi executado; não houve alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`.


### Superseding resolution ? source field identified (AUD-924)

The open item in sections 3 and 5 is partially closed. For the UPDATE call at `004CE92D`, Variant `[EBP-0x68]` is the value returned by `Recordset.Fields.Item("Cd_Jogada").Value` at `004CE8C0`, then converted by `__vbaI2Var` at `004CE90A`. The ADO slots are confirmed by AUD-307. The late-bound Recordset acquisition and the business meaning of `Cd_Jogada` remain unresolved. AUD-924 supersedes the earlier statement that the source field itself was unknown.
