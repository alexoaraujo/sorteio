# AUD-755 — Inventário de callsites do formatador fSQL 004AE990 — 2026-12-30

## Objetivo

Expandir a análise de AUD-753/AUD-754 para todos os callsites presentes no callgraph, identificar o contexto de cada texto SQL e separar caminhos de leitura de caminhos de escrita potencial. Nenhuma consulta ou comando foi executado.

## Fontes

- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `frmSorteioRandomico.frm`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`.
- `frmSelecConfig.frm`, export recuperado no branch `decompiler`.
- `qryBINGO.bas`, blob `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147`.

## Sete callsites registrados

| Origem | Callsite | Destino | Contexto SQL observado após fSQL | Classificação |
|---|---|---|---|---|
| `frmSelecConfig` `00488BC0` | `00488F42` | `004AE990` | `Select * From Programacao Where Data >= ...` | Leitura potencial |
| `frmProgramacao.cmdProcessar` `00494DD0` | `004952EC` | `004AE990` | `Data = ...` | Construção de filtro; execução não comprovada |
| `frmProgramacao.Ab​​re_rsGrid` `0049BB10` | `0049BEA8` | `004AE990` | `Data >= ...` | Leitura potencial |
| `frmProgramacao.Ab​​re_rsGrid` `0049BB10` | `0049BF25` | `004AE990` | `Data <= ...` | Leitura potencial |
| `frmSorteioRandomico.tmrHora_Timer` `004B7C50` | `004B884A` | `004AE990` | `UPDATE Rodada_Config SET Dt_ProxTurno = ...` | Escrita potencial |
| `frmSorteioRandomico.Proc_15_22_4BE0F0` | `004BE3BF` | `004AE990` | `Select Cd_Jogador, Qt_Cartela From PreReserva Where Dt_Sorteio = ... Order By Chave` | Leitura potencial |
| `frmSorteioRandomico.Proc_15_45_4D64C0` | `004D67D1` | `004AE990` | `UPDATE Rodada_Config SET Dt_ProxTurno = ...` | Escrita potencial |

A lista é o conjunto de linhas do callgraph com destino `004AE990`; os callsites não listados no grafo podem existir em outras regiões, porque o grafo é parcial.

## Argumentos observados

- `00488F42`: o array Variant recebe `arg_C` marcado como Date by-reference (`00004007h`).
- `004952EC`: o array Variant recebe `var_38` com descriptor Date by-reference.
- `0049BEA8` e `0049BF25`: os dois limites Date de `Abre_rsGrid` são serializados em chamadas separadas.
- `004B884A` e `004D67D1`: o array recebe `arg_8 + 44h`, com descriptor Date by-reference.
- `004BE3BF`: o array recebe `arg_8 + 44h`, também com descriptor Date by-reference.

Nos quatro últimos casos, o valor é derivado de campo interno do formulário/objeto; a identidade semântica do campo não deve ser inferida apenas pelo offset.

## Caminhos de escrita potencial

Nos callsites `004B884A` e `004D67D1`, o resultado de fSQL é concatenado ao texto `UPDATE Rodada_Config SET Dt_ProxTurno = `. A string é passada em seguida por uma chamada indireta em slot `+40h` do objeto local. A evidência disponível demonstra construção do comando e chamada indireta; não identifica de modo suficiente o receptor/membro nem prova que a atualização foi executada no banco.

Esses dois caminhos devem permanecer marcados como **POTENTIAL_SQL_WRITE** e sujeitos às salvaguardas de auditoria. Não executar nem testar contra banco real.

## Implicações

1. `004AE990` não é exclusivo de `Abre_rsGrid`; é um formatador compartilhado por vários módulos/formulários.
2. O contrato de array Variant e serialização Date precisa ser reutilizável em todos os chamadores, mas os valores e o SQL resultante são específicos de cada contexto.
3. O adaptador `basFSQLRecuperado.bas` é um modelo offline e não deve receber conexão ou executar comandos.
4. A presença de texto `UPDATE` seguida de call indireto indica caminho de escrita potencial, não confirmação de persistência.
5. Os SELECTs são igualmente apenas strings montadas até que o objeto/receptor de execução seja resolvido.

## Próximas ações

1. Rastrear os campos `arg_8+44h` nos chamadores `tmrHora_Timer` e `Proc_15_45_4D64C0` para identificar origem de cada Date.
2. Correlacionar os slots +40h com IID/receptor por evidência de typelib/descriptor, sem nomear por analogia.
3. Rastrear o argumento de `cmdProcessar` e `frmSelecConfig` até controles e filtros de data.
4. Classificar todos os callsites que usam fSQL como SELECT, UPDATE potencial ou outro texto, mantendo separado o efeito runtime.
5. Criar testes offline de serialização sem banco e sem chamar o aplicativo.

## Salvaguardas

Análise estática exclusivamente. Nenhum SQL foi executado, nenhum banco foi acessado, nenhum binário/COM/typelib foi carregado e nenhum arquivo original foi modificado.
