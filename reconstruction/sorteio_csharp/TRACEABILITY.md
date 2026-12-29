# Sorteio em C# — reconstrução parcial

Projeto .NET 8 independente para documentar e reproduzir somente a classificação DWORD confirmada no frame VA `0x004D0750`.

## Executar

```sh
dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test
```

O modo `--self-test` cobre valores 3, 4, 5, casos padrão, conversões VB6, mapeamento Single, recorrência LCG e invariantes do vetor de 90 bolas. Build Release: 0 avisos/erros; self-test aprovado com roll-forward para runtime .NET 10 (target net8.0).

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


| Integração SQL C# | AUD-363; definição exportada de dbo.sp_SORTEIO | Alta para assinatura | Adaptador chama a procedure; sem execução SQL ou build C# |
| Parâmetros de entrada/saída | @Id_Rodada int; @BolaSorteada tinyint; @Cancelar int; quatro parâmetros OUTPUT | Alta | Contrato recuperado do módulo SQL, não do slot COM 004D0750 |
| Guarda de escrita CLI | --confirm-write e variável de ambiente | Projeto | Segurança adicional da aplicação nova, não comportamento VB6 |


## RNG legado (AUD-376)

| Componente | Evidência | Estado |
|---|---|---|
| LCG 24-bit | MSVBVM60 6.00.9782, rtcRandomNext RVA 0xDC234 | Implementado; testes de transição aprovados |
| Saída Single | estado × 2^-24 | Implementado |
| Randomize sem argumento | mistura dos bits do Timer convertido para Single | Implementado com estado inicial explícito |
| Inicialização do estado por contexto/thread | AUD-378: construtor 0x660EA815, alocador 0x660093AB, membro +0x2C e accessor 0x660DD32D/0x660EA889 | Seed padrão 0x00050000 confirmada no caminho de criação; vetores estáticos aprovados |
