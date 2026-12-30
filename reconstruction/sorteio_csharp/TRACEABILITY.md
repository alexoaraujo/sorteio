# Sorteio em C# — reconstrução parcial

Projeto .NET 8 independente com classificador parcial do frame VA `0x004D0750`, sequência estrutural de 90 bolas, RNG VB6 reconstruído e adaptador dbBingo protegido.

## Executar

```sh
dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test
```

O modo `--self-test` cobre valores 3, 4, 5, casos padrão, conversões VB6, mapeamento Single, recorrência LCG e invariantes do vetor de 90 bolas. AUD-616 registra build Release com 0 avisos/erros e self-test aprovado em SDK 8.0.428/runtime .NET 8.0.34 nativos, sem roll-forward (target net8.0). AUD-613 documenta a validação anterior com runtime .NET 10 e roll-forward, superada pela execução nativa posterior.

## Sequência de bolas (AUD-370)

`LegacyBallSequence` inicializa os textos `1..90`, aplica trocas descendentes com índice injetado e avança o contador antes de ler o próximo slot. `LegacyVb6Random` implementa a recorrência 24-bit, a mistura do Timer e a seed padrão 0x00050000 identificadas em MSVBVM60 6.00.9782. AUD-378 correlaciona o construtor, o membro +0x2C e o accessor TLS; AUD-379 registra vetores determinísticos e validação.

## Mapeamento confirmado

| DWORD | Destino VA |
|---:|---:|
| 3 | `0x004D1872` |
| 4 | `0x004D19D6` |
| 5 | `0x004D19E7` |
| demais | `0x004D19F6` |

## Limites

Isto não é o fonte original nem uma aplicação Sorteio funcional. Os efeitos dos blocos, a semântica de negócio do DWORD, os contratos COM dos slots `+0x1C` e `+0x44`, e alguns helpers IAT continuam sem identificação independente. Nenhum desses comportamentos é inventado neste projeto.

Evidência primária: `docs/audits/AUD-360-DECODIFICACAO-RAMOS-LIMPEZA-FRAME-4D0750-20261229.md` e disassembly/xrefs em `decompiler/00_SORTEIO_FRAME_4D0750/output/`.


| Integração SQL C# | AUD-363; definição exportada de dbo.sp_SORTEIO | Alta para assinatura | Adaptador chama a procedure; sem execução SQL; build e self-test C# aprovados em staging |
| Parâmetros de entrada/saída | @Id_Rodada int; @BolaSorteada tinyint; @Cancelar int; quatro parâmetros OUTPUT | Alta | Contrato recuperado do módulo SQL, não do slot COM 004D0750 |
| Guarda de escrita CLI | --confirm-write e variável de ambiente | Projeto | Segurança adicional da aplicação nova, não comportamento VB6 |


## RNG legado (AUD-376)

| Componente | Evidência | Estado |
|---|---|---|
| LCG 24-bit | MSVBVM60 6.00.9782, rtcRandomNext RVA 0xDC234 | Implementado; testes de transição aprovados |
| Saída Single | estado × 2^-24 | Implementado |
| Randomize sem argumento | AUD-380: KERNEL32!GetLocalTime → SYSTEMTIME; AUD-376: Single e mistura de bits | Implementado; seed inicial 0x00050000 conforme AUD-378 |
| Inicialização do estado por contexto/thread | AUD-378/AUD-380: construtor, alocador, membro +0x2C e KERNEL32!TlsGetValue | Seed padrão 0x00050000 confirmada; vetores de estado e Timer aprovados (AUD-379) |

## AUD-664 — evidência lifecycle VB6
- `RoundLifecycleRepository.FinalizeRoundAsync`: anotado com `Rotinas.Proc_14_2_4A3EE0`, VA `004A3EE0`, cujo corpo contém a string `sp_FinalizaRodada`.
- `RoundLifecycleRepository.InterruptRoundAsync`: anotado com `Rotinas.Proc_14_9_4AA570`, VA `004AA570`, cujo corpo contém `sp_InterrompeRodada`.
- `RestartSaleAsync`: explicitamente marcado como sem rotina VB6 correspondente estabelecida até AUD-664.
- As anotações não resolvem slots COM nem comprovam execução/semântica SQL. Os testes offline existentes verificam apenas o despacho do adapter.

## AUD-666 — reinício de venda
`RoundLifecycleRepository.RestartSaleAsync` agora registra `Rotinas.Proc_14_10_4AAF50`, VA `004AAF50`, cujo corpo contém `sp_RestartaVendaRodada`. A correlação é nominal/por VA; os slots COM e o contrato efetivo permanecem pendentes.

## AUD-667 — contrato ADO lifecycle
Os três binders lifecycle usam `ID_Rodada`, `adInteger`, Input, tamanho 4. O call site de restart em torno de VA `004BBF3B` é condicional; AUD-392 descreve `arg_C` como ponteiro para Int16 signed usado como guarda zero/não-zero, sem semântica de negócio conhecida. Comentários XML no adapter refletem essa evidência sem alterar execução.
