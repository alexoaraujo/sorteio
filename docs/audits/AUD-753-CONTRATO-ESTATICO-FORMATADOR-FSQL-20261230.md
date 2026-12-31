# AUD-753 — Contrato estático do formatador fSQL (004AE990) — 2026-12-30

## Objetivo

Caracterizar a rotina `004AE990` chamada duas vezes por `Abre_rsGrid` para serializar os limites de data em texto SQL. A análise limita-se ao corpo nativo exportado e não executa o SQL.

## Fontes

- `decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas`, blob `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147`.
- `decompiler/02_CODIGO_RECUPERADO/frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.

## Estrutura da rotina

A entrada `004AE990` corresponde a `Proc_11_19_4AE990` no módulo `qryBINGO`. O corpo:
- lê o limite inferior e superior de um array Variant unidimensional via `LBound/UBound`;
- percorre os elementos pelo índice;
- verifica `VarType` de cada elemento;
- produz fragmentos textuais com separadores e concatenação;
- encerra com o texto produzido, preservando o caminho de erro comum por `004D89D0`.

A assinatura exportada não contém parâmetros VB6 legíveis; a evidência de ABI é o acesso a `arg_8` como descriptor de array Variant e as chamadas `__vbaUbound`, `__vbaLbound`, `__vbaAryLock`, `rtcVarType` e `__vbaVargParmRef`.

## Ramos de tipo observados

| VarType | Evidência | Tratamento estático observado |
|---:|---|---|
| 8 — String | Comparação com `8`; `rtcReplace`; literais `'`, `''`, `,Null` | Escapa apóstrofo duplicando-o e envolve texto em aspas simples; ramo inclui tratamento de nulo |
| 7 — Date | Comparação com `7`; formatos `HH:MM:SS` e `yyyy-mm-dd`; comparação com `00:00:00` | Converte data/hora para formato textual estável; distingue o componente horário zerado |
| 6 — Currency | Comparação com `6` | Conversão por `__vbaCyErrVar` e `__vbaStrCy`; normalização de separador decimal por `rtcReplace` |
| 4 — Single | Comparação com `4` | Ramo numérico com conversão textual e normalização decimal |
| 5 — Double | Comparação com `5` | Ramo numérico com conversão textual e normalização decimal |
| 14 — Decimal | Comparação com `14` | Compartilha o ramo numérico de conversão/normalização |
| 1 — Null | Tratamento explícito com literal `,Null` em ramo de array/valor nulo | Emite o token SQL `Null` em vez de string vazia |

O mapa não demonstra que todos os subtipos Variant possíveis sejam aceitos; os demais caem em caminhos de fallback/erro e não devem ser tratados como serializados com equivalência comprovada.

## Uso em Abre_rsGrid

O destino `0049BB10` constrói dois arrays Variant de um elemento, marcados com `VT_BYREF | VT_DATE`:
- primeiro argumento Date (`arg_C`, data/hora inicial) → chamada `004AE990` em `0049BEA8` → texto `var_38`;
- segundo argumento Date (`arg_10`, data/hora final) → chamada `004AE990` em `0049BF25` → texto `var_48`.

O chamador concatena:
`Select * From Programacao Where Data >= {var_38} and Data <= {var_48} Order By Data`.

Se o primeiro argumento é zero, há ramo alternativo `Select Top 0 * From Programacao`; nesse ramo o filtro por intervalo não é construído.

## Contrato estático permitido

É sustentado que `004AE990` é um formatador genérico de elementos Variant para fragmentos SQL, com tratamento explícito de String, Date, Currency, Single, Double, Decimal e Null. No caminho de `Abre_rsGrid`, ele recebe um limite Date por chamada e produz o literal correspondente para a comparação inclusiva de data.

Não se deve converter esse achado em uma função VB6 completa sem validar:
- todas as coerções de Variant e arredondamentos;
- comportamento de Null/Empty/array vazio;
- locale e regras de separador decimal;
- tratamento de data sem componente de hora;
- limites e ordem de avaliação dos arrays;
- caminhos de erro e limpeza.

## Não afirmar

- Que a string resultante é executada com sucesso no banco.
- Que o formato reproduz integralmente o comportamento ADO/SQL Server em todos os locales.
- Que tipos Variant não observados são suportados.
- Que o método COM +70h de `Abre_rsGrid` foi nomeado ou que seu receptor está resolvido.
- Que existe equivalência dinâmica com o VB6 original.

## Próximas ações

1. Confrontar o formatador com os adaptadores de teste já existentes para verificar se preservam a mesma lista de tipos e os casos de data.
2. Criar testes unitários de serialização apenas para os ramos sustentados pela evidência, mantendo casos não resolvidos como pendentes.
3. Correlacionar o ramo Date com a convenção de data/hora do SQL Server documentada no projeto, sem executar consulta.
4. Continuar a resolução do receptor e slot +70h em `Abre_rsGrid` com fontes estáticas de typelib/descriptor.

## Salvaguardas

Somente análise estática da listagem exportada. Nenhum EXE/DLL/OCX/typelib/COM foi carregado ou executado; nenhum SQL foi executado e nenhum banco foi acessado. Nenhum original foi alterado.
