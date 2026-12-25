# AUD-73 — Reavaliação da rotina Proc_15_48 e do suposto salvamento do estado — 2026-12-24

## Escopo
Revisão do final de `frmSorteioRandomico.frm`, em especial `Proc_15_48_4D7D70`, após a correção do mapeamento dos identificadores no AUD-72.

## Evidência
A busca literal por `Proc_15_48_4D7D70` no snapshot de fontes do projeto encontrou somente a definição da rotina, sem callsites explícitos nos arquivos `.bas`, `.frm` ou `.cls` pesquisados.

A rotina cria uma estrutura local de 52 posições e preenche nomes/valores associados a estado da forma, entre eles:
- `ID_ProgramacaoAtual` e `ID_ProxProgramacao`;
- `Cd_RodadaProgramacao` e `Cd_RodadaProxProgramacao`;
- `rsProgramacao`;
- `ID_Rodada`, `Cd_Rodada`, `TipoRodada`, `StatusRodada`;
- flags e valores temporais do sorteio.

Ao final, declara/libera referências tipadas locais (`Recordset()`, `Command()`) e atribui `Array("qryRodada_EmailGanhador")` a um global auxiliar. O corpo recuperado não mostra `SaveSetting`, escrita em arquivo, comando SQL de persistência ou chamada explícita a uma rotina de serialização.

## Conclusão limitada
Não há base para chamar `Proc_15_48_4D7D70` de rotina de persistência durável. O nome dos campos que ela agrega não prova gravação persistente. A função pode ser auxiliar de diagnóstico, limpeza ou preparação de contexto; o papel exato não está demonstrado.

O AUD-71 descreveu essas associações como "persistência do estado". Essa caracterização fica retirada. O AUD-72 continua sendo a fonte correta para o mapeamento dos dois globais, mas as chaves vistas dentro de `Proc_15_48` não comprovam que o estado seja salvo ou restaurado entre execuções.

## Implicações para a reconstrução
- Tratar a seleção da programação como estado em memória até localizar evidência explícita de persistência durável.
- Não implementar recuperação automática entre sessões com base somente nesses nomes.
- Preservar a associação confirmada na rotina de seleção: `global_96 = ID_Programacao`, `global_102 = Cd_Rodada`.
- Investigar o fluxo de inicialização de rodada e os usos de `global_92`, `global_96`, `global_100`, `global_102` para determinar a transição entre programação escolhida e rodada criada.
- A busca de callsites foi limitada ao snapshot recuperado; referências indiretas por eventos COM, callbacks ou código não incluído não estão excluídas.

## Integridade
Somente leitura de fontes recuperadas no workspace. Nenhum banco original, executável, Registro ou componente COM foi modificado.
