# Cadeia de normalização do argumento 5 antes do callback

Data: 2026-12-21  
PR: #18 — Draft  
Revisão do analisador: v9  
Binários-base: `MSVBVM60.DLL` SHA-1 `794c35890febf980e4d86402a72bb58d83139110`; `Sorteio.exe` SHA-1 `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

## 1. Resultado principal

O argumento 5 que chega ao wrapper `6605A425` **não deve ser tratado automaticamente como o objeto COM/receptor do callback**. O wrapper passa esse valor ao normalizador `6605B589` junto com o contexto do argumento 1 e o endereço da própria célula do argumento 5. O normalizador zera e, em caminhos de sucesso, reescreve essa célula com um objeto encontrado por lookup.

A cadeia comprovada localmente é:

`caller arg5 (identificador/entrada)` → `6605A425` → `6605B589` → `lookup` → `arg5 efetivo` → `6605A11F` → `call [vtable+14h]`.

Logo, a análise anterior de `6605A310` identificou corretamente a vtable do **arg5 efetivo**, mas não deve ser confundida com o valor original que o chamador empilhou como arg5 do wrapper.

## 2. Wrapper 6605A425

O wrapper prepara a chamada ao normalizador:

| VA | Instrução | Efeito |
|---|---|---|
| `6605A428` | `lea eax,[ebp+18h]` | endereço da célula local do arg5 |
| `6605A42B` | `push eax` | terceiro argumento: saída ByRef |
| `6605A42C` | `push [ebp+18h]` | segundo argumento: valor original do arg5 |
| `6605A42F` | `push [ebp+8]` | primeiro argumento: contexto |
| `6605A432` | `call 6605B589` | normalização |
| `6605A437` | `test eax,eax` | só prossegue se sucesso |
| `6605A43B–453` | pushes dos nove argumentos | encaminha a célula arg5 já atualizada |
| `6605A456` | `call 6605A11F` | entra no fluxo de ativação |

O terceiro argumento do normalizador é `&[ebp+18h]`; portanto a escrita feita por `6605B589` substitui o valor que será posteriormente encaminhado como arg5 da ativação.

## 3. Normalizador 6605B589 — ramo de token

A função usa:

- `ESI = [ebp+0Ch]`: valor original do arg5;
- `EDI = [ebp+10h]`: endereço de saída ByRef;
- `EBX = [ebp+8]`: contexto.

Instruções decisivas:

| VA | Instrução | Efeito |
|---|---|---|
| `6605B595` | `mov al,[esi]` | classifica a entrada |
| `6605B598` | `call 6604430A` | classificador |
| `6605B5A0` | `and [edi],0` | inicializa a saída |
| `6605B5A7` | `mov ebx,[ebp+8]` | contexto |
| `6605B5AA–5AE` | `push esi; push [ebx+24h]; call 66062D15` | lookup do token na tabela do contexto |
| `6605B5B7` | `mov eax,[eax+0Ch]` | extrai o valor armazenado no resultado do lookup |
| `6605B5BA` | `mov [edi],eax` | publica o valor efetivo em arg5 |

Esse ramo prova a transformação token → resultado do lookup + deslocamento `0Ch`; não prova, isoladamente, que esse resultado é o mesmo objeto guardado em `child+74h`.

## 4. Normalizador — ramo GUID

Quando a classificação indica entrada textual, o código prepara a string e chama `IIDFromString`:

- `6605B5FD`: chamada indireta pela IAT de `IIDFromString`;
- `6605B60F`: lookup `6606DA5B` com tipo `20h`;
- `6605B620`: tentativa alternativa com tipo `13h`;
- `6605B629`: lê o descritor do resultado e exige `byte [descriptor+37h] == 20h`;
- `6605B5BA`: em sucesso, grava o próprio resultado do lookup em `[edi]`.

A rotina `6606DA5B` compara os quatro DWORDs do GUID com os campos do registro candidato em `+84h,+88h,+8Ch,+90h`, e consulta a coleção associada ao contexto recebido em ECX. Portanto o contexto é parte material da identidade da busca.

O ramo GUID também não demonstra que o contexto do normalizador é idêntico ao contexto usado na criação do descritor; essa igualdade permanece um gate aberto.

## 5. Comparação com a publicação em child+74h

No handler de tipo 6:

- `6606E054`: ECX recebe `[EBX+10h]` e ESI recebe `[EBX+18h]`;
- `6606E05A–060`: prepara GUID em `[EBP+30h]`, tipo `20h`, e chama o mesmo `6606DA5B`;
- `6606E071`: armazena o resultado em `[ESI+74h]`;
- `6606E085–088`: passa `[ESI+74h]` para `66008A7E` (associação).

Assim, o normalizador e o handler de tipo 6 reutilizam a mesma rotina de lookup por GUID/tipo. Isso é uma ligação estrutural relevante, mas **não** prova igualdade de contexto, igualdade de GUID ou identidade de instância entre os dois resultados.

## 6. Três origens do valor original de arg5

A revisão v9 ampliou os CFGs dos chamadores e confirmou:

1. `66032935` (`record_wrapper_660328DC`): arg5 original vem de `[EBP-8]`, escrito como saída por `660327D8`; esse helper deriva um ponteiro de uma tabela estática indexada por palavra. Não classificar o valor como objeto COM.
2. `6605AC87` (`alternate_direct_caller_6605AA98`): arg5 original é EBX, derivado de `[lookupResult+0Ch]` após `66062D15`.
3. `66067598` (`child_collection_getter_6606752A`): arg5 original vem de `[ECX+24h]`, com ECX carregado de `[ESI+20h]`.

Os três valores são entradas do normalizador. Não são, por si, prova do receptor final do callback.

## 7. Estado dos gates

| Gate | Estado |
|---|---|
| Wrapper passa arg5 por referência ao normalizador | **Comprovado estaticamente** |
| Normalizador pode substituir arg5 antes da ativação | **Comprovado estaticamente** |
| Ramo token usa lookup e extrai `result+0Ch` | **Comprovado estaticamente** |
| Ramo GUID chama `IIDFromString` e lookup por tipo | **Comprovado estaticamente** |
| Handler tipo 6 também usa `6606DA5B` e grava em `child+74h` | **Comprovado estaticamente** |
| Contexto do normalizador = contexto do handler tipo 6 | **Não provado** |
| GUID/registro retornado é a mesma instância em ambas as rotas | **Não provado** |
| Alvo nativo concreto de `arg5 efetivo.vtable+14h` | **Não provado** |
| Receptor é o objeto COM da cadeia de persistência/IStream | **Não provado** |

## 8. Validação v9

- Run: `50900214851`
- Job: `157118476235`
- Resultado: `success`
- Artefato: `17480219462`, `sorteio-descriptor-provenance-v9`
- SHA-256: `884bacca634023ef2106b106d0ae1ca0ad11dd0e77e9e089054a5319c8d81b48`
- ZIP: 117.567 bytes.

O PASS confirma apenas a execução do analisador estático ampliado. Nenhum runtime VB6/COM foi executado e nenhum binário foi alterado.


## 10. Revisões v19–v25 — tabela de classificação é dinâmica

A leitura dos bytes de `0x6610F080` inicialmente mostrou 44 DWORDs zerados no arquivo PE. **Isso não autoriza concluir que o classificador sempre retorna zero.** A revisão v23 identificou código que preenche e invalida essa tabela em runtime.

- `6604430A`: se o primeiro byte do identificador for `>= 0x2Bh`, retorna zero; para valores abaixo de `0x2Bh`, lê `cache[index]`.
- `66008035`: percorre os índices `0..0x2A`, consulta a máscara de disponibilidade recebida no segundo argumento e, quando o cache está vazio, chama `66008109` com o índice e o descritor associado.
- `66008109`: encaminha os parâmetros para `6600811E`; este aloca uma estrutura temporária e executa chamadas indiretas; o contrato semântico dessas chamadas ainda não foi identificado.
- `660080DD`: armazena o valor retornado em `0x6610F080[index]`.
- `6600D639`: percorre a tabela e invalida entradas associadas a objetos conforme o tipo do objeto e o estado global; para tipos `0x20` e `0x13`, segue por um caminho separado.

**Consequência:** a escolha entre o ramo token e o ramo GUID em `6605B589` depende do valor dinâmico em `cache[index]` e da máscara de disponibilidade do contexto. O ramo GUID não pode ser declarado inalcançável com base nos bytes zerados do arquivo. Também não é possível afirmar, sem o estado/runtime correspondente, qual ramo é tomado por cada identificador de entrada.

Validação v25:
- Run `50903721093`, job `157130494376`: **success**.
- Artefato `17482910444`, SHA-256 `78dcd9e1bf3eaddf109629fee16d01240ff82cbc79b21d692110538f4529dccd`, 125.678 bytes.
- PASS restrito à execução do analisador estático.

## 9. Próxima etapa

1. Identificar o chamador dos três sites `66032BD6`, `66032C9E`, `66032D34` do wrapper de registro e provar a proveniência do contexto arg1.
2. Resolver os bytes e a semântica da tabela estática `66031F20` que alimenta o token do caminho de registro.
3. Comparar os contextos efetivos usados por `6605B589` e `6606E054` por cadeia de def-use, não por offsets semelhantes.
4. Verificar se os GUIDs de entrada e os quatro campos de identidade são os mesmos em ambas as rotas.
5. Só então resolver a implementação concreta do slot `+14h` e a ligação com o receptor COM de persistência.

Não houve execução do executável original, alterações no mecanismo de autorização/licenciamento, nem execução de ADO/SQL.