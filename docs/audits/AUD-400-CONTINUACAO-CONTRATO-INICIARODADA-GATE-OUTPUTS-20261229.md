# AUD-400 — Continuação do contrato IniciaRodada: gate de criação e outputs ByRef

Data: 2026-12-29  
Branch: docs/aud-242-form-descriptor-20261228

## Evidência adicional reconciliada

A leitura estática de decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas e REVISAO_METHODLINKS_RUNTIME.md complementa AUD-394/AUD-396:

- 004BA9F2 inicializa o local de saída ByRef com -1.
- O ramo de falha explícita em 004BAE20 grava 0 no local de saída.
- O caminho 004BABD8, quando a chamada ao slot +7C0 retorna zero, sai sem zerar o local; portanto preserva -1.
- 004BABAE..004BABF2: a chamada a dbo.sp_NovaRodada ocorre somente quando arg_C = 0 e o resultado booleano do slot +7C0 é verdadeiro. O significado funcional do slot permanece desconhecido.
- O resultado ByRef é copiado para arg_10; não é o EAX de retorno.

## Alterações C# e Python

C# IniciaRoundContract.cs agora expõe:
- ShouldCallSpNovaRodada(short argC, bool slot7C0Result), com combinação sem short-circuit;
- InitialByRefOutput = -1;
- ExplicitFailureByRefOutput = 0;
- Slot7C0FalseEarlyExitOutput = -1.

Python inicia_round_contract.py contém função equivalente e as mesmas constantes. Testes foram adicionados para o gate, entradas inválidas e valores ByRef recuperados. O self-test C# também verifica o gate e os três valores de saída.

## Limites

Isto é uma projeção dos pontos de controle comprovados, não uma implementação completa de todos os caminhos de IniciaRodada. Os outros caminhos de erro/Resume permanecem sem modelagem. O slot +7C0 não recebe nome ou significado de negócio. A semântica completa de Variant/Null continua limitada pela evidência estática disponível.

Na revisão de leitura posterior, foi corrigido um import ausente das constantes ByRef no módulo de testes Python e foram adicionados casos explícitos para ShouldCallSpNovaRodada, incluindo rejeição de tipos inválidos. Essa correção foi confirmada por leitura do arquivo no GitHub. As novas verificações ainda não foram executadas após as alterações. A tentativa anterior de reexecução remota da suíte Python falhou no transporte do serviço; não declarar aprovação. O self-test C# também não foi executado nesta etapa.

## Segurança e escopo

Somente leitura estática de arquivos de análise e commits na branch de auditoria. Nenhum EXE/DLL/OCX executado ou carregado, nenhuma conexão SQL, nenhuma execução de procedure, nenhum acesso a banco e nenhuma promoção/alteração em main.