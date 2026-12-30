# AUD-581 — Contrato do contador QtBolaSorteada entre VB6, C# e Python

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: a34dfd2037ba513ece5709a2638bcba1aee09f6b

## Objetivo

Revisar a representação do contador QtBolaSorteada e o comportamento de incremento/leitura em VB6, C# e Python, especialmente os limites 90/91, overflow de 16 bits e estado após erro. Não executar código.

## Evidência VB6

AUD-369 documenta:
- QtBolaSorteada em +0x9C;
- leitura de WORD;
- incremento;
- gravação de WORD atualizado;
- leitura do contador atualizado com extensão de sinal;
- comparação com 0x5B (91);
- chamada do helper de erro quando o índice é maior ou igual a 91;
- acesso ao slot somente no caminho abaixo do limite.

A rotina de inicialização documentada em AUD-369 contém gravação explícita de zero em +0x9C. O tipo do membro é Integer VB6 (16 bits signed), sustentado pelos metadados e instruções.

## Implementação C#

LegacyBallSequence:
- armazena _drawCount como short;
- expõe DrawCount sem setter;
- incrementa com checked antes de acessar o vetor;
- após incremento, rejeita valor menor que 1 ou maior que 90;
- somente atualiza CurrentBall após o acesso válido;
- Create cria nova sequência com contador zero.

No 91º acesso, o contador chega a 91 e a função lança IndexOutOfRangeException antes de ler o slot.

## Implementação Python

LegacyBallSequence:
- armazena draw_count como int;
- impede incremento acima do limite signed 16-bit (32767);
- incrementa antes de validar 1..90;
- no 91º acesso, contador chega a 91 e a função lança IndexError antes de ler o slot;
- current_ball só é atualizado após acesso válido;
- create inicializa novo objeto com contador zero.

O int Python é ilimitado, mas a implementação impõe o limite de overflow VB6 antes do incremento seguinte ao máximo signed 16-bit. A propriedade draw_count é pública, ao contrário do short privado em C#; essa é uma diferença de encapsulamento/API, não do caminho normal observado.

## Comparação

| Comportamento | VB6 observado | C# | Python |
|---|---|---|---|
| Representação | Integer signed 16-bit | short | int com guarda 16-bit |
| Incrementa antes da leitura | Sim | Sim | Sim |
| Limite válido | 1..90 | 1..90 | 1..90 |
| 91º acesso | helper de erro; slot não lido | IndexOutOfRangeException | IndexError |
| Bola atual atualizada somente após leitura | Compatível com fluxo | Sim | Sim |
| Reinicialização | grava zero em +0x9C | nova sequência começa zero | nova sequência começa zero |
| Estado após 91º erro | contador gravado como 91 antes do erro | contador fica 91 | contador fica 91 |

A exceção/erro e o mecanismo de recuperação do VB6 não foram comparados dinamicamente. O estado pós-erro é inferido do fluxo estático de gravação antes da comparação e do acesso; não se afirma que o aplicativo original permita continuar após esse erro.

## Decisão

A representação e a ordem normal de operação estão alinhadas. C# e Python preservam o incremento antes da leitura e rejeitam a 91ª bola sem acessar o vetor fora do limite. Nenhuma alteração de código é necessária.

Não introduzir wraparound silencioso nem reset automático no caminho de erro. A reinicialização documentada deve continuar como operação explícita de criação/estado, e não ser disparada automaticamente após erro de índice.

## Limites e segurança

Análise estática somente. Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-582

Revisar a conversão NBolaAtual (string) para BolaSorteada (adUnsignedTinyInt/SQL tinyint), comparando os passos VB6 do callsite com validações C#/Python e identificando valores não numéricos, negativos, overflow e zero. Não inventar regra de negócio para bola válida (1..90) além da validação estrutural demonstrada. Manter a separação entre estado e persistência.
