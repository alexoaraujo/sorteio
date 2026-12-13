# P0 — MSDERUN: construtor e QueryInterface do DataEnvironment

Base examinada: 65ec2fcd3fb754b4c11a2da3995da42b017064b7. Fonte: Sorteio/MSDERUN.DLL, blob c5c130af8992bc7558a7863a546f5d4fa3bd965b, 136192 bytes. PE32, base 57200000; .text RVA 1000, raw 400, raw size 10C00; .rdata RVA 12000, raw 11000, raw size 3000. Leitura de bytes via GitHub, mapeamento por seção, interpretação manual x86. Nenhuma execução de DLL, COM, SQL ou VB6.

## Cadeia de construção relida
| Site VA | Bytes | Destino rel32 |
|---|---|---|
| 57204463 | E8 19 00 00 00 | 57204481 |
| 57204474 | E8 36 00 00 00 | 572044AF |
| 572044D4 | E8 01 34 00 00 | 572078DA |
| 572078E9 | E8 E2 F9 FF FF | 572072D0 |
| 572072DB | E8 1F 00 00 00 | 572072FF |

Callback 57204458 solicita A8h bytes. Testa EAX após chamada de alocação, chama construtor se não zero. Em 5720447B XOR EAX,EAX no caminho nulo; em 5720447D ADD EAX,0Ch; RET em 57204480. Não presumir retorno nulo em caso de falha nem atingibilidade desse ramo sem analisar alocador e exceções. No caminho normal retorna base+0Ch.

Construtor base 572072FF grava +04 com outer se não nulo, senão base+0Ch; +0C com 57212998; +10 com 1. Construtor 572044AF substitui tabelas derivadas e inicializa campos. Escritas finais observadas: +00=57212778, +20=57212760, +3C=57212740, +40=572126E0, +44=572126C8, +48=572126A0, +4C=57212678, +50=57212658, +54=57212648, +58=57212630. +5C/+60/+64/+68/+6C/+70/+78/+7C/+80 recebem zero. Não atribuir nomes de negócio a campos por geometria.

## Interface retornada
Tabela 57212998: +00=57207ED9 (QI), +04=5720891E (AddRef), +08=57207F1F (Release). AddRef incrementa [interface+4]. QI compara 16 bytes do IID_IUnknown, devolve a própria interface e incrementa contador; demais IIDs são encaminhados ao slot +0C da vtable do objeto base, ajustando this em -0Ch. Vtable derivada 57212778, slot +0C=57204A04. Release possui tratamento especial quando contador=1; não equivale a simples decremento em todos os ramos.

## IDispatch
Em 57204B03 compara DWORD do IID, depois compara 16 bytes com 57213020; caminho bem-sucedido em 57204B1F ajusta ponteiro em +3Ch. O mapa anterior indicava IDispatch como pendente; esta revisão identifica o ramo de seleção de IID, não demonstra execução nem mapeamento dos métodos de negócio. A tabela instalada em +3C é 57212740. Seus sete ponteiros iniciais são 57205768, 57205772, 5720577C, 57205786, 57205790, 5720579A, 572057A4. Os três primeiros thunks ajustam o ponteiro em -1Ch; os quatro seguintes em -3Ch. Ainda falta seguir destinos e funções de despacho para identificar resolução de nomes e consumidores do DSX.

## Limites e próximos gates
- Cinco rel32 e três entradas da tabela retornada relidos; não são testes dinâmicos nem certificação.
- A origem efetiva do bit 1 de request+28h e a identidade entry+74h permanecem abertas.
- 23 comandos DSX pendentes; +6F8/+6FC não certificados.
- O contrato cliente sp_SORTEIO está catalogado, mas o corpo T-SQL original e a autoria da escrita em BolasRodada não foram comprovados nesta revisão. Não extrapolar.
- 1470 avaliações previstas, 0 executadas; 0 VAs certificadas, segundo o manifesto V6. Nenhuma mudança de classificação.
- Próximo: seguir os sete thunks de 57212740, determinar GetIDsOfNames e Invoke por bytes/ABI e rastrear acesso ao recurso do DataEnvironment; depois correlacionar com os 23 comandos DSX.
- Este adendo não altera arquivos originais nem o snapshot V6.
