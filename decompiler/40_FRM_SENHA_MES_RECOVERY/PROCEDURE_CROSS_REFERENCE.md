# Cruzamento dos procedimentos — basSenhaMes e frmSenhaMes

## Inventário estrutural

Fonte: `INVENTARIO_ESTRUTURAL_SENHA.csv` e listagens recuperadas em `02_CODIGO_RECUPERADO`.

| Unidade | Entrada | Retorno | Instruções listadas | Chamadas listadas | Observação |
|---|---:|---:|---:|---:|---|
| `Proc_8_0` | `00489B40` | `0048D1D4` | 3.329 | 364 | Consulta ADO a `_TabCod`; coordena os demais procedimentos |
| `Proc_8_1` | `0048D1E0` | `0048D720` | 344 | 47 | Literais `CCLSW` e `CRIPTO`; sem decodificar algoritmo |
| `Proc_8_2` | `0048D730` | `0048DDC3` | 397 | 46 | Literal `PedeSenha` e mensagens de senha incorreta/acesso |
| `Proc_8_3` | `0048DDD0` | `0048F495` | 1.276 | 150 | Literal `GeraSenhaMetaNEW`; chama `Proc_8_5` |
| `Proc_8_4` | `0048F4B0` | `0048F840` | 244 | 30 | Literal `StrZero` |
| `Proc_8_5` | `0048F850` | `0048FE8E` | 394 | 42 | Literal `Modulo11` |
| `Proc_8_6` | `0048FEA0` | `004902B5` | 272 | 36 | Literal `GetIdentKey` |

Os nomes após os procedimentos são strings encontradas nos respectivos corpos, não necessariamente nomes públicos de funções VB6. A tabela descreve evidência estática; não atribui semântica criptográfica.

## Chamadas diretas confirmadas

```text
Proc_8_0 (00489B40)
  ├── CALL Proc_8_6 (0048FEA0)
  ├── CALL Proc_8_1 (0048D1E0)
  ├── CALL Proc_8_4 (0048F4B0)
  └── CALL Proc_8_2 (0048D730)
         └── CALL Proc_8_3 (0048DDD0)
                └── CALL Proc_8_5 (0048F850)
```

Esse encadeamento foi extraído de instruções `CALL rel32` no listing. Não significa que todos os ramos sejam sempre executados nem determina, por si só, a ordem de execução em todos os casos.

## Formulário

| Evento/procedimento | Entrada | Evidência resumida |
|---|---:|---|
| `cmdOK_Click` | `004902C0` | lê getter do controle `txtSenha`, transfere a BSTR para global `004DC180`, depois chama método COM por vtable em objeto global |
| `Form_Load` | `00490700` | consulta `Tentativa`; altera título quando o valor é maior que 1; usa tratamento de erro |
| `Proc_9_2` | `00490AB0` | constrói Variant array com a propriedade `Tentativa`; referência ao campo da instância em `+0x34`; move o array para a global `004DC038` |

O método COM no callsite `cmdOK_Click` está confirmado como `VB6.VBGlobal::Unload(Me)`; trata-se de ciclo de vida do formulário, não validação. O consumidor estático confirmado da global `004DC180` é `basSenhaMes.Proc_8_2`. A estrutura de metadados de `Proc_9_2` está detalhada em [FORM_STATE_METADATA.md](FORM_STATE_METADATA.md).

## RotinasSQL — procedimentos não pertencentes ao grupo Proc_8_*

| Procedimento | Entrada | Evidência literal/estrutural |
|---|---:|---|
| `Proc_3_0` | `00481A90` | DataEnvironment, coleção de controles, `Tag`, `ISGDATA`, `ConfiguraFormSQL`, propriedades visuais |
| `Proc_3_1` | `004833F0` | formatos `hhmmss`, `mm/dd/yyyy hh:mm:ss`, `mm/dd/yyyy`, `FormataData` |
| `Proc_3_2` | `00483880` | `META.INI`, `META_SISTEMAS`, consulta `Versao`, controle de versão e mensagens de divergência |

Nos três corpos, os CALLs diretos observados são runtime VB, `004ADD10` em Proc_3_2 e o handler de exceção; não há CALL direto para as entradas `00489B40`–`0048FEA0`. A ausência de CALL direto não exclui chamadas indiretas, callbacks ou referências por tabela de métodos; essas hipóteses exigem xref separado.

## Conclusões de cruzamento
1. `frmSenhaMes` e `basSenhaMes` compõem o conjunto de evidência mais próximo do fluxo da senha mensal.
2. `Proc_8_0` é o nó com maior volume de instruções e contém a consulta `_TabCod`.
3. Os sete procedimentos `Proc_8_*` têm ligações diretas internas demonstráveis; o grafo não precisa inventar arestas para completar o fluxo.
4. `RotinasSQL` fornece configuração de formulário, formatação e controle de versão, mas não há prova de dependência direta com o módulo de senha.
5. O catálogo MDF disponível é metadata-only e não prova a existência, definição ou conteúdo de `_TabCod`.
6. Nenhum procedimento de geração/derivação/validação de senha foi implementado no pacote independente.


## Metadados de estado — Proc_9_2

O procedimento exporta a propriedade `Tentativa` como entrada de um Variant array. O descritor do valor referencia o campo da instância em `arg_8 + 0x34`, correspondente ao campo público `Tentativa As Integer`, também acessado por `Form_Load`. A chamada `rtcArray` constrói o array e `__vbaVarMove` o transfere para a global `004DC038`. A documentação limita-se a nome, deslocamento, tipo de descritor e destino da transferência; não atribui ciclo de vida ou formato externo ao conteúdo da global. Ver [FORM_STATE_METADATA.md](FORM_STATE_METADATA.md).
