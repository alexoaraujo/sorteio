# AUD-682 — análise cruzada de programação, próxima programação e apresentação temporal — 2026-12-30

## Escopo e método

Leitura estática de `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, sem executar o aplicativo, timers, componentes COM, SQL ou banco. Foram examinados os corpos de `Proc_15_44_4D5EC0`, `Proc_15_46_4D6DA0`, `Proc_15_45_4D64C0`, o trecho de `tmrHora_Timer` e as ocorrências lexicais dos campos de programação.

## 1. Proc_15_44_4D5EC0

- Corpo em `Sorteio.bas`, linhas 23348–23441, entrada VA aproximada `004D5EE9`.
- Configura estado/objetos auxiliares por `Proc_004A4860` e `Proc_004A7190`, executa late binding e chamadas `Unknown_VTable_Call` nos offsets `+0x38`, `+0x1C` e `+0x44`.
- Contém o identificador textual `ProxSorteio` e usa `Proc_004D89D0` para testar/consultar esse nome; no ramo correspondente, os slots `+0x1C` e `+0x44` continuam sem identidade.
- Não há, no corpo examinado, montagem textual explícita de SQL nem leitura explícita dos nomes `ID_ProgramacaoAtual`, `ID_ProxProgramacao`, `Dt_IniProxSorteio` ou `Dt_ProxTurno`.
- A ausência desses textos no corpo não prova ausência de acesso indireto por COM/helper.

## 2. Callers e Proc_15_46_4D6DA0

- `Proc_15_44_4D5EC0` é chamada em mais de um caminho, incluindo o handler em torno de VA `004B3DD6` (linha 13486) e `Proc_15_45_4D64C0` (linha 23454); há outras referências na listagem em linhas 15544, 17083 e 23348.
- `Proc_15_46_4D6DA0` é chamada pelo fluxo temporal em torno de VA `004B85F3` (linha 13884); outras referências estão nas linhas 14363, 16874, 17397 e 23594.
- Corpo de `Proc_15_46_4D6DA0`: linhas 23594–23794, entrada aproximada `004D6DC9`.
- O procedimento acessa lexicalmente `ID_Programacao` em dois blocos (linhas 23639–23641 e 23681–23683), com operações COM intermediárias e conversão `CInt`/ `CLng` em valores temporários. O objeto, a direção dos dados e a assinatura dos slots não estão resolvidos.
- Em seguida constrói texto de apresentação com `Próx`, `dd/mm` e `hh:mm:ss`, e escreve em um destino COM desconhecido (linha 23720); também verifica o nome `ProximaProgramacao` por `Proc_004D89D0` (linhas 23748–23755).
- O corpo demonstra acesso ao nome `ID_Programacao` e preparação visual da próxima programação; não demonstra qual registro é selecionado, qual é a regra de ordenação, se a propriedade representa programação atual ou seguinte, nem persistência SQL.

## 3. Atualização temporal e apresentação

- `tmrHora_Timer` (entrada VA `004B7C50`) chama `Proc_15_46_4D6DA0` em `004B85F3`, executa cálculos com `DateDiff` e, no ramo observado, monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...` em `004B8887`, encaminhando-o por `Unknown_VTable_Call[ecx+40h]` em `004B889D`.
- `Proc_15_45_4D64C0` (entrada VA `004D64E9`) chama `Proc_15_44_4D5EC0` em `004D6536`, executa cálculos temporais e monta a mesma família de UPDATE em `004D680E`, encaminhando em `004D6824`.
- Ambos os caminhos são evidência de montagem textual e despacho COM desconhecido. Não identificam conexão, executor, transação, WHERE, parâmetros, confirmação ou resultado persistido.
- Os ramos alternativos atualizam apresentação textual `Próx`/data/hora por slots COM desconhecidos; não equiparar apresentação a persistência.

## 4. Inventário lexical dos campos

| Nome | Ocorrência observada | Conclusão permitida |
|---|---|---|
| `ID_Programacao` | Consultas/atribuições late-bound em linhas 3478, 3892, 3897, 10743, 16984, 23639, 23681 | Campo/propriedade referenciado em vários fluxos; sem contrato de origem/destino |
| `ID_ProgramacaoAtual` | Lista de propriedades em linhas 23949–23954 | Nome persistido/carregado como propriedade do formulário; não prova identidade com `ID_Programacao` |
| `ID_ProxProgramacao` | Lista de propriedades em linhas 23961–23966 | Propriedade distinta; sem leitura/atribuição funcional resolvida nesta análise |
| `Cd_RodadaProgramacao` | Lista de propriedades em linhas 23972–23977 | Propriedade distinta; não inferir chave ou relação |
| `Cd_RodadaProxProgramacao` | Lista de propriedades em linhas 23983–23988 | Propriedade distinta; não inferir chave ou relação |
| `Dt_IniProxSorteio` | Lista de propriedades em linhas 23915–23920 | Propriedade de formulário; não é sinônimo comprovado de `Rodada_Config.Dt_ProxTurno` |
| `Dt_ProxTurno` | Três referências na região 836–875 e texto SQL montado nos dois callsites temporais | Campo textual do UPDATE; sem contrato primário de banco nem prova de execução |

As linhas 23915–23988 pertencem à construção da lista de propriedades serializadas/restauradas do formulário, incluindo ainda `Dt_IniRodada`, `Dt_IniSorteioAtual`, `Dt_UltSorteio`, `rsProgramacao`, `ID_Rodada` e `Cd_Rodada`. A coexistência na lista não prova mapeamento de colunas, relacionamento, chave estrangeira ou sincronização.

## 5. Consequências para a reconstrução

1. Não colapsar `ID_Programacao`, `ID_ProgramacaoAtual` e `ID_ProxProgramacao` em um único membro C#/Python/VB6.
2. Não equiparar `Dt_IniProxSorteio` a `Rodada_Config.Dt_ProxTurno`.
3. Não criar schema, DTO, query, adapter, regra de seleção de programação ou código de persistência com base apenas nos nomes e slots observados.
4. Manter a implementação funcional dos três projetos inalterada; adicionar apenas esta rastreabilidade documental.
5. Próxima evidência necessária: fonte primária do designer/projeto VB6 e export dbBingo correspondente, além de identificação independente das interfaces/typelibs e dos contratos dos slots COM usados nos dois fluxos.

## Limites de validação

Análise estática da listagem versionada. Nenhum build/teste foi executado nesta etapa. Nenhum timer foi ativado; nenhum executável, DLL, OCX, ActiveX ou typelibrary foi carregado; nenhum SQL ou banco foi acessado.
