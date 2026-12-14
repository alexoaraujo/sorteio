# P0 — delimitação da rotina proprietária dos IStreams

Base ad19bf5d9d89309682ef85e03a14818a1c2bd101; leitura estática do blob MSDERUN.DLL c5c130af8992bc7558a7863a546f5d4fa3bd965b. PE32 ImageBase 57200000. Nenhuma DLL, COM, SQL ou programa VB6 executado.

## Achado: três streams pertencem ao mesmo corpo nativo
A inspeção de prólogos x86 55 8B EC no intervalo 57204E00–57205800 identifica 57204EA7 como prólogo imediatamente anterior aos três sites CreateStreamOnHGlobal. Não há novo prólogo entre 57204EA7 e 572056E7. Portanto 5720518D, 572052DD e 57205643 são blocos do mesmo corpo nativo, não três produtores independentes.

| Endereço | Evidência | Classificação |
|---|---|---|
| 57204EA7 | prólogo 55 8B EC; argumentos em [EBP+0C], [EBP+08] | início do corpo proprietário |
| 5720518D | CALL IAT 572121D4; stream em [EBP-10h] | criação 1 |
| 572051AE | CALL [stream+18h] | IStream::SetSize |
| 572051C2 | CALL IAT 572121D0 | GetHGlobalFromStream |
| 572052DD | CALL IAT 572121D4; stream em [EBP-18h] | criação 2 |
| 57205307 | CALL [ESI+1Ch] | IStream::CopyTo |
| 57205319 | escreve 000D no VARIANT; 5720531E escreve ponteiro +8 | VT_UNKNOWN / transferência local |
| 57205623 | CALL IAT 572121D0 | GetHGlobalFromStream |
| 57205643 | CALL IAT 572121D4; stream em [EBP+18h] | criação 3 |
| 57205661 | CALL [ESI+14h] | IStream::Seek |
| 57205676 | CALL [ECX+14h], ECX=[EAX], EAX derivado de [EBP+08] | método de outra interface receptora |

## O que está resolvido
- Os três sites de criação de stream pertencem ao corpo iniciado em 57204EA7. Não existe prólogo de frame padrão intermediário até 572056E7.
- O segundo caminho cria IStream, executa CopyTo e grava VT_UNKNOWN=13 e ponteiro no VARIANT de saída. Prova a produção local de Variant contendo interface, mas não identifica seu consumidor final.
- O terceiro caminho passa o stream ao objeto derivado de [EBP+08] através de método de vtable +14h. O receptor é distinto do próprio IStream; offsets iguais não significam a mesma interface.
- 57205661 é IStream::Seek (+14h). 57205676 é chamada indireta no objeto receptor, ainda sem IID/contrato.
- Não há ainda prova do vínculo a Load/Init DSX ou à tabela [base+64]/[base+6C].

## Próximo passo
Resolver o contrato do objeto apontado por [EBP+08] no corpo 57204EA7: localizar o chamador/slot que fornece esse this, rastrear o argumento stream e IID/QI que antecedem 57205676, e seguir a saída VT_UNKNOWN do bloco 572052DD para verificar se converge ao mesmo receptor. Depois ligar o caminho ao Load/Init e ao produtor da tabela de registros de 40 bytes. Manter 23 DSX pendentes, MethodLinks +6F8/+6FC candidatos, 1470 avaliações previstas, 0 executadas, 0 VAs certificadas.
