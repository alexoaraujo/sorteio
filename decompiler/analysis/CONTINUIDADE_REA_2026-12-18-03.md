# Continuidade da engenharia reversa — DSX/COM (18-12-2026, checkpoint 03)

## Estado da branch
- Repositório: `alexoaraujo/sorteio`
- Branch: `decompiler`
- HEAD no momento do readback: `fa68b920723a42def334eb66bdb2353ae2476277`
- Commit de execução analisada: `a8f5c30540cb88e1b974938029a0a7e1b9f818d2`

## Execução recuperada
- Workflow: **Sorteio focused COM receiver and DSX resolution**
- Run: [50210970891](https://github.com/alexoaraujo/sorteio/actions/runs/50210970891)
- Job: `focused`, conclusão `success`
- Testes: 2 aprovados.
- Artefato: `recovery-dsx-focused`, ID `17188588364`
- Digest SHA-256 do ZIP: `5a064327933d9820856aa1909bf60d96b219fea3eb1cfd8936062bf7563cbe29`
- SQLite: `PRAGMA integrity_check = ok`

## Resultado
| Métrica | Resultado |
|---|---:|
| DSX pendentes | 23 |
| Novas chamadas DSX confirmadas | 0 |
| Candidatos literais DSX | 0 |
| Comandos com candidatos literais | 0 |
| Slots IStream com ponteiro verificado | 14 |
| Cadeias diretas do runtime verificadas | 7 |
| Method links estruturais | 2 |
| Candidatos de outros receptores | 3 |
| Chamadas CreateStreamOnHGlobal/GetHGlobalFromStream no MSDERUN | 5 |
| Produtor do stream ligado ao descritor | Não |
| Base absoluta do designer confirmada | Não |
| Receptor runtime confirmado | Não |
| Equivalência certificada | Não |

## Interpretação técnica
1. A tabela de 14 slots em `0x66028D10` é compatível com a ABI de `IStream`; os ponteiros dos slots foram verificados. Isso identifica a tabela/contrato de interface, mas não demonstra que o objeto seja o receptor dos comandos DSX.
2. Os sete saltos/calls da cadeia do runtime foram validados estaticamente, porém a cadeia não chega a uma identidade de receptor comprovada em `0x6606D4F3`.
3. Os dois method links em `0x40F1A8`/região adjacente têm ponteiro e salto verificados, mas a base absoluta do designer continua desconhecida.
4. Três sites adicionais de chamadas por slot (RVA `0x8D730`, `0xD89D0`, `0xD8A84`) são candidatos de outros receptores; os registradores-base e slots estão identificados, mas a proveniência do objeto não foi provada.
5. O MSDERUN contém cinco referências de chamadas à API COM `CreateStreamOnHGlobal` e `GetHGlobalFromStream`. Sem cadeia de dados que associe o stream ao descritor, essas referências não podem ser usadas para promover qualquer DSX.
6. Não houve novos candidatos literais de comandos; portanto, nenhuma das 23 pendências pode ser promovida por esta execução.

## Fila de continuidade
1. Prioridade P1: recuperar a cadeia def-use dos 11 descritores/receptores Recordset, sem usar proximidade textual ou PUSH/CALL isolado como prova.
2. Correlacionar os slots 1784/1788 e os method links com os objetos concretos em `Sorteio.exe`, demonstrando origem do ponteiro, vida útil e identidade do receptor.
3. Seguir a cadeia COM de `CreateStreamOnHGlobal`/`GetHGlobalFromStream` no MSDERUN e testar se algum stream alimenta o descritor `0x40EEDC`; a ausência de ligação deve continuar explicitamente registrada se não houver prova.
4. Manter P2 (binders independentes) e P3 (nomes/eventos) como inconclusivos até obter identidade do objeto e call site semântico.
5. Preservar os 11 DSX já confirmados anteriormente e os 23 pendentes sem reclassificação.

## Limites
Esta etapa é análise estática automatizada. Não executou o binário em Windows, não capturou tráfego/execução dinâmica, não acessou o SQL Server e não certificou equivalência funcional. Os originais permanecem intocados.
