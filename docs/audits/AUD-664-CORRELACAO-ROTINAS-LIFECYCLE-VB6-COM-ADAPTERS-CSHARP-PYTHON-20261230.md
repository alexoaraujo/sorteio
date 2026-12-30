# AUD-664 — Correlação das rotinas lifecycle VB6 com adapters C#/Python

**Data:** 30/12/2026  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fonte VB6:** `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`  
**Inventário:** `Sorteio/decompile/Sorteio.txt`

## Objetivo

Consolidar a correspondência por endereço entre as rotinas VB6 de finalização/interrupção, os nomes ordinais dos objetos e os nomes de procedures usados pelos adapters C# e Python. Esta auditoria não executa procedures nem valida o schema de servidor.

## Mapeamento VB6 confirmado por endereço

| VA | Nome sintético visto em chamadas | Nome declarado | Objeto | Texto SQL/procedure no corpo |
|---|---|---|---|---|
| `004A3EE0` | `Proc_004A3EE0` | `Proc_14_2_4A3EE0` | `Rotinas` | `sp_FinalizaRodada` |
| `004AA570` | `Proc_004AA570` | `Proc_14_9_4AA570` | `Rotinas` | `sp_InterrompeRodada` |

O inventário `Sorteio.txt` lista ambos os endereços sob o objeto `Rotinas`; o BAS contém as declarações correspondentes. Os corpos também identificam lexicalmente `ID_Rodada` e acessam objetos por slots COM ainda desconhecidos.

## Correlação com adapters atuais

### C#

`RoundLifecycleRepository` despacha:
- `dbo.sp_FinalizaRodada` com `@ID_Rodada` do tipo SQL `Int`;
- `dbo.sp_InterrompeRodada` com `@ID_Rodada` do tipo SQL `Int`;
- `dbo.sp_RestartaVendaRodada` com `@ID_Rodada` do tipo SQL `Int`.

### Python

`lifecycle_repository.py` declara os mesmos três nomes qualificados e executa chamadas ODBC com um argumento posicional. O módulo não reproduz DML e deixa as regras dentro das procedures.

## Conclusões sustentadas

1. Há correspondência nominal forte entre o texto `sp_FinalizaRodada` no corpo de `Proc_14_2_4A3EE0` e o adapter C#/Python de finalização.
2. Há correspondência nominal forte entre o texto `sp_InterrompeRodada` no corpo de `Proc_14_9_4AA570` e o adapter C#/Python de interrupção.
3. Ambos os corpos VB6 identificam lexicalmente `ID_Rodada`; o inventário ADO anterior também registra esse nome como parâmetro Input para o binder de interrupção.
4. Os adapters atuais preservam o nome formal SQL `@ID_Rodada` e tipo SQL `Int`, conforme a documentação e os testes offline existentes.

## Limites e lacunas

- A presença da string procedure no corpo decompilado, somada ao endereço e ao binder, não resolve a identidade/IID do objeto COM nem o slot exato que executa a chamada.
- Não foi provada a assinatura formal VB6 nem a conversão completa dos argumentos no call site.
- A equivalência operacional com SQL Server não foi testada; os testes C# existentes usam executor fake.
- A rotina `sp_RestartaVendaRodada` do adapter não foi correlacionada a um corpo VB6 nesta auditoria. Não atribuir a ela uma rotina apenas por similaridade de nomes.
- Não se conclui sobre transações, efeitos laterais, retorno, número de linhas ou idempotência das procedures.

## Decisão de reconstrução

Manter os adapters existentes como wrappers finos, sem mover regras de negócio para VB6/C#/Python. Não alterar seus contratos nesta etapa. Para avançar, obter a assinatura do objeto COM/binder, correlacionar a chamada efetiva e revisar separadamente o caminho de reinício de venda.

## Segurança

Leitura estática de arquivos versionados. Nenhuma conexão de banco, SQL, procedure, executável, DLL, OCX, ActiveX ou Registry foi utilizada. Nenhum build/teste dinâmico foi executado.

## Aditivo — atualização paralela dos fontes (AUD-665)
Os arquivos `RoundLifecycleRepository.cs` e `lifecycle_repository.py` receberam comentários/docstrings que registram as correspondências por VA e a lacuna de `sp_RestartaVendaRodada`. As implementações executáveis não foram alteradas. As matrizes de rastreabilidade C#, Python e VB6 foram atualizadas. Ver AUD-665. Não houve build/teste nesta etapa.

## Errata AUD-666 — correlação de restart sale
A rotina VB6 correspondente a `sp_RestartaVendaRodada` foi localizada: `Rotinas.Proc_14_10_4AAF50`, VA `004AAF50`. A conclusão anterior de ausência de correspondência está substituída por essa correlação nominal/por VA. Slots COM e assinatura efetiva continuam pendentes. Ver AUD-666.
