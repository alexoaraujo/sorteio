# REV29-B — atualização de evidências ADO e separação dos grafos COM

Data: 2026-12-17  
Branch: `decompiler`  
Base verificada: `0b1344bdbeaccfff6f1a4b4566eea557b90a4756`  
Método: readback de artefato GitHub Actions e inspeção estática do inventário SQLite/CSV; nenhum executável, COM, Registro ou banco foi acionado.

## 1. Sincronização da base

A ponta da branch `decompiler` foi consultada novamente. O commit mais recente no momento da revisão é `0b1344bdbeaccfff6f1a4b4566eea557b90a4756` ("Atualiza continuidade com xrefs REV28.1"), cujo pai é `f68ef3a3bf2fdbd21319432f321156f29031b139`.

O artefato `recovery-inventory` ID `17104914944` está associado a esse mesmo commit. SHA-256 do ZIP baixado e conferido:  
`c5140f433c492bf529a0ce5c3715b188385882c82aa7f982599a7077d7d22900`.

O `summary.json` registra:
- checkout no commit acima, limpo (`checkout_dirty=false`);
- 35 binários (36 no inventário combinado);
- 418 arquivos de evidência e 19.567 registros CSV indexados;
- 142 procedimentos;
- 34 comandos DSX, dos quais 11 corroborados estaticamente e 23 inconclusivos;
- nenhuma compilação ou execução reportada e nenhuma equivalência certificada.

Esses números descrevem o inventário histórico gerado pelo workflow; não representam validação dinâmica nem certificação de equivalência.

## 2. Releitura dos receptores ADO

O arquivo `ADO_25_RECEPTORES_V2.csv` do SQLite do artefato contém 1.102 registros. Para o procedimento `qryBINGO.bas Proc_11_16_4ACC40`, os quatro calls de conexão do Main aparecem assim:

| VA | Interface registrada | Membro | Slot | Receptor |
|---|---|---|---:|---|
| `004ACD17` | Connection15 | Provider | `0x84` | `M(EBP-D4h)` |
| `004ACD7B` | Connection15 | ConnectionString | `0x24` | `M(EBP-D4h)` |
| `004ACDE3` | Connection15 | Open | `0x50` | `M(EBP-D4h)` |
| `004ACE41` | Connection15 | State | `0x88` | `M(EBP-D4h)` |

Os quatro registros classificam a origem como `frame_local` e o estado como `local_this_vtable_match`. Isso corrobora a sequência de métodos e o uso de um receptor local no procedimento. Isoladamente, não prova a definição reaching-store de `EBP-D4h`, nem a identidade do ponteiro com o global `0x004DC0A8`; essa ligação permanece apoiada no rastreamento independente REV24 e deve ser mantida como cadeia de evidências separadas.

O mesmo CSV registra, no DataEnvironment `envJogoBingo.dsr Proc_1_0_47ACD0`, a chamada `0047B546` para `ConnectionString`, também com receptor local, mas em outro procedimento e outro grafo de criação.

## 3. Separação dos dois grafos COM — conclusão importante

O inventário `DE_NEW2_CREATION_SITES.csv` contém 16 sites de criação condicional analisados para o DataEnvironment. Esses registros usam:
- destino global `0x004DC064`;
- descriptor `0x0040EDDC`;
- IAT `0x0040129C` (`__vbaNew2`).

Isso não é o objeto ADO do Main analisado na REV23/REV24:
- Main: global `0x004DC0A8`, descriptor `0x00419654`, CLSID ADO Connection em `0x00419644`, IID `_Connection` em descriptor +8.
- DataEnvironment: global `0x004DC064`, descriptor `0x0040EDDC`.

A presença de chamadas ADO em ambos os contextos não estabelece identidade de instância. Até aparecer uma atribuição, QI, cópia de referência ou outro caminho de alias entre os dois destinos, devem ser tratados como grafos COM independentes.

O arquivo `DE_NEW2_ALIAS_XREF.csv` contém 16 registros de alias no grafo DataEnvironment; os registros observados estão associados ao global `0x004DC064` e a membros DSX específicos. Não os usar como prova de alias do global `0x004DC0A8`.

## 4. Revisão da anomalia do dispatcher

A atualização não resolve a contradição REV28/REV28.1:
- `CoGetClassObject` com `IID_IClassFactory` e QI para `IID_IClassFactory2` permanecem identificados no dispatcher.
- A instrução indireta `call [ecx+0x1C]` permanece compatível com `CreateInstanceLic` pelo slot, mas o receptor efetivo ainda não está demonstrado como vtable válida.
- O campo `descriptor+0x0C` aponta ao bloco `0x00418E94`, cujo DWORD inicial estático é zero; a cadeia EBX/ECX precisa ser reconstituída antes de concluir que a chamada COM é alcançada.
- O helper de retorno `0x660D8F9A` (e o destino próximo `0x660D8F49), o ownership do objeto criado e o cleanup global continuam exigindo análise separada. Não confundir helper de temporários com Release do global.

## 5. Estado atualizado

| Questão | Estado |
|---|---|
| Ponta da branch e artefato mais recente | Conferidos |
| Inventário de receptores ADO V2 | 1.102 registros relidos |
| Main: Provider/ConnectionString/Open/State | Receptor local e slots corroborados |
| Ligação dos quatro receptores ao global `0x004DC0A8` por reaching definitions | Ainda não fechada nesta etapa |
| DataEnvironment `0x004DC064` / descriptor `0x0040EDDC` | Grafo separado, 16 sites inventariados |
| Equivalência Main ↔ DataEnvironment | Não demonstrada |
| Receptor COM válido na chamada indireta do dispatcher | Pendente |
| Ownership/Release do global `0x004DC0A8` | Pendente |
| Conexão SQL real | Não testada |

## 6. Próximos passos P0

1. Retomar o PE original `Sorteio.exe` e reconstruir reaching definitions de `EBP-D4h` nos quatro calls `004ACD17/004ACD7B/004ACDE3/004ACE41`, até a origem no global `0x004DC0A8`, incluindo todos os ramos.
2. Rastrear no chamador `__vbaNew2` o endereço out `0x004DC0A8`, a saída do dispatcher e a transformação do retorno pelo helper `0x660D8F49/0x660D8F9A`.
3. Fazer varredura de xrefs e stores no encerramento do projeto para localizar Release/zeragem do global, sem inferir que frees de variáveis locais o liberam.
4. Reconstituir EBX/ECX no dispatcher antes de atribuir semântica COM ao slot `+0x1C`.
5. Manter a verificação de bytes PE originais como requisito separado; o inventário ZIP, por si só, não substitui o readback/hash dos PEs.

## 7. Segurança e limites

Somente leitura estática de evidências já publicadas. Nenhum binário foi executado, nenhuma ativação COM foi feita, nenhuma credencial foi recuperada ou exibida, nenhuma alteração do Registro foi realizada e nenhuma conexão SQL foi tentada.
