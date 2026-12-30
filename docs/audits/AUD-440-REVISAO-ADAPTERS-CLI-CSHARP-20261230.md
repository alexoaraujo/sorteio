# AUD-440 — Revisão estática dos adapters e CLI C#

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Método: leitura GitHub somente leitura dos adapters, entrypoint e projeto.

## Arquivos examinados

- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj`

## Achados

### 1. Contrato ADO de sorteio

O adapter usa `CommandType.StoredProcedure`, `dbo.sp_SORTEIO`, três inputs (`Int`, `TinyInt`, `Int`) e quatro outputs (`Int`, `Int`, `VarChar(255)`, `SmallInt`). O mapeamento está alinhado ao contrato documentado nas auditorias AUD-364/365. Os outputs inteiros passam por `Vb6Compat.ToInt16`; `FimRodada` passa por `ToBoolean`.

### 2. Contratos de ciclo de vida

O adapter chama apenas três procedures explicitamente listadas nos métodos públicos: `sp_FinalizaRodada`, `sp_RestartaVendaRodada` e `sp_InterrompeRodada`. O ID é passado como parâmetro `SqlDbType.Int`; o nome da procedure é passado ao construtor de `SqlCommand` e não vem de input do usuário nos métodos públicos.

### 3. Caminho de escrita da CLI

O entrypoint aceita `--sorteio <id> <bola> <cancelar> --confirm-write`, obtém `SORTEIO_SQLSERVER_CONNECTION_STRING` do ambiente e chama `RegisterBallAsync`. A confirmação explícita não restringe o destino: uma connection string apontando para produção ainda executaria a procedure de escrita.

### 4. Exposição de dados

O entrypoint imprime `Cartela` no console junto dos demais outputs. Recomenda-se omitir ou redigir esse campo na saída padrão e evitar que logs de CI/serviços capturem dados operacionais sem necessidade. A evidência não permite classificar Cartela como credencial.

### 5. Configuração e resiliência

- Os adapters aceitam connection string diretamente no construtor e não validam explicitamente se está vazia antes de criar `SqlConnection` (o lifecycle valida whitespace).
- Não há `CommandTimeout` explícito, `Retry` ou logging estruturado nos dois arquivos examinados.
- Os métodos aceitam `CancellationToken` e o propagam para abertura e execução.
- Não há retry automático; isso evita repetição implícita de operações que podem produzir efeitos.
- Não há evidência nesses arquivos de política de TLS, identidade, permissões mínimas, rotação ou origem segura da connection string. Isso depende do chamador/ambiente.

### 6. Limite dos testes

Esta etapa não leu todos os testes C# nem executou build/self-test. A presença de `--self-test` no entrypoint não prova que foi executado nesta revisão. A inspeção é estática.

## Recomendações priorizadas

1. Redigir `Cartela` do console por padrão; disponibilizar valor bruto apenas em fluxo de diagnóstico protegido e intencional.
2. Adicionar guardas explícitas de connection string não vazia em ambos adapters, sem logar seu conteúdo.
3. Definir `CommandTimeout` por configuração de ambiente; não inventar retry para procedures de escrita.
4. Documentar que `--confirm-write` é somente confirmação de intenção e exigir connection string de staging isolado para qualquer integração autorizada.
5. Criar testes unitários com provider/connection abstraídos ou fake provider para conferir parâmetros, outputs e cancelamento sem SQL real.

## Integridade

Nenhum executável foi iniciado, nenhum build/teste foi executado nesta etapa, nenhum driver foi carregado, nenhuma conexão foi aberta e nenhum SQL foi enviado. Nenhuma credencial foi lida. `main` não foi alterada; não houve merge ou promoção da branch.
