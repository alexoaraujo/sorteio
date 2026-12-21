# Continuidade do contexto desde a entrada do desserializador

Data: 2026-12-21  
PR: #18 — Draft  
Revisão do analisador: v16  
Binário-base: `MSVBVM60.DLL`, SHA-1 `794c35890febf980e4d86402a72bb58d83139110`.

## 1. Resultado

A proveniência do argumento 1 foi estendida um nível acima do parser `660329D1`. O fluxo estático recuperado é:

`66032156` → `66032196` → `660329D1` → `66032BBD / 66032C79` → `660328DC` → `6605A425` → `6605B589`.

Nos callsites observados, o primeiro argumento é encaminhado sem transformação por `push [EBP+8]`:

- `66032156` chama `66032196` em `66032168`, passando seu próprio `[EBP+8]` como argumento 1;
- `66032196` chama `660329D1` em `66032360`, passando seu `[EBP+8]` como argumento 1;
- `660329D1` encaminha o mesmo `[EBP+8]` para `66032BBD` e `66032C79`;
- `66032BBD` e `66032C79` preservam o argumento 1 nos três callsites de `660328DC`;
- `660328DC` encaminha o contexto como arg1 para `6605A425`, que o usa em `6605B589`.

**Conclusão delimitada:** existe continuidade estática do primeiro argumento desde a entrada `66032156` até o normalizador nas três rotas de registro analisadas. Ainda não foi identificada a origem externa/instância que invoca `66032156`; não há callsite direto nem referência absoluta localizada para esse endereço na varredura atual.

## 2. Wrapper 66032156

CFG completo recuperado no intervalo:

| VA | Instrução | Leitura |
|---|---|---|
| `66032156` | `push ebp` | entrada |
| `66032157` | `mov ebp,esp` | frame |
| `6603215A` | `push 1` | argumento constante |
| `6603215C–165` | pushes `[EBP+14h]`, `[EBP+10h]`, `[EBP+0Ch]`, `[EBP+8]` | encaminha quatro parâmetros |
| `66032168` | `call 66032196` | helper principal |
| `6603216D–170` | lê arg2 e preserva EAX em ESI | preparação de saída |
| `66032172–176` | passa `&[EBP+14h]` a `66050CA9` | helper de pós-processamento |
| `6603217B–18A` | verifica retorno/campo `+20h` e pode chamar `66054479` | ramo condicional |
| `6603218F–193` | restaura ESI/EBP e retorna `10h` | saída |

O primeiro argumento de `66032156` é encaminhado diretamente a `66032196`. O método concreto que chama `66032156` permanece desconhecido: os scans de chamadas diretas e referências absolutas não encontraram origem estática.

## 3. Encadeamento do parser

A revisão v13–v15 confirmou:

- `66032168 -> 66032196`: arg1 = `[EBP+8]` do wrapper;
- `66032360 -> 660329D1`: arg1 = `[EBP+8]` de `66032196`;
- `660329F2 -> 66032BBD` e `66032C19 -> 66032BBD`: arg1 = `[EBP+8]` de `660329D1`;
- `66032A33 -> 66032C79`: arg1 = `[EBP+8]` de `660329D1`;
- `66032CF3 -> 66032C79`: chamada recursiva preserva `[EBP+8]`;
- `66032BD6`, `66032C9E`, `66032D34`: os três sites de `660328DC` recebem o mesmo argumento 1 de seus respectivos wrappers.

Isso demonstra continuidade de ponteiro no caminho examinado, não a classe, identidade COM ou papel semântico do objeto.

## 4. Comparação com o handler de tipo 6

O handler `6606E054` usa `ECX=[EBX+10h]` como contexto para `6606DA5B` e grava o resultado em `[ESI+74h]`. A árvore do desserializador usa o contexto recebido em `[EBP+8]` desde `66032156`.

Ainda falta uma ponte de identidade entre:

- `[EBP+8]` na entrada `66032156`;
- `[EBX+10h]` no handler `6606E054`.

Não foi encontrado callsite direto ou referência absoluta para `66032156`; isso impede fechar a origem do contexto e comparar os dois objetos com evidência suficiente. A semelhança de estrutura/offset não será usada como substituto.

## 5. Gates

| Questão | Estado |
|---|---|
| Continuidade de arg1 entre `66032156 -> 66032196 -> 660329D1` | **Comprovada estaticamente** |
| Continuidade de arg1 até `6605B589` nos três caminhos | **Comprovada estaticamente** |
| Origem externa que invoca `66032156` | **Não localizada** |
| Identidade de arg1 com `[EBX+10h]` do handler tipo 6 | **Não provada** |
| Igualdade dos GUIDs e dos registros retornados pelas duas buscas | **Não provada** |
| Alvo nativo concreto de `arg5 efetivo.vtable+14h` | **Não provado** |
| Receptor do callback = receptor COM de persistência/IStream | **Não provado** |

## 6. Validação v16

- Run: `50901989983`
- Job: `157124527906`
- Resultado: `success`
- Artefato: `17482225468`, `sorteio-descriptor-provenance-v16`
- SHA-256: `3eea154633bc6f372859419f8b9e3b9494260c49dd51e93fd9e6babecc8fa5e1`
- ZIP: 119.204 bytes.

O PASS confirma somente a execução do analisador estático. Nenhum binário original foi executado ou alterado; nenhum COM/ADO/SQL foi executado.


## 8. Expansão do CFG de 66032196 — revisão v17

A listagem completa do CFG de `66032196` foi emitida na revisão v17: 345 instruções, 404 arestas, sem esgotamento do orçamento e sem blocos de parada reportados.

O contrato local do wrapper `66032156` fica mais claro:

- `6603215A` empilha a constante `1`;
- `6603215C–165` encaminha os argumentos 4, 3, 2 e 1;
- `66032168` chama `66032196`;
- `66032176` chama `66050CA9` com `&[EBP+14h]`;
- o wrapper retorna o EAX salvo em ESI.

No helper `66032196`:

- `EBX=[EBP+0Ch]` é o segundo argumento recebido;
- `[EBP+8]` permanece o primeiro argumento/contexto;
- `660321CF` chama `660099B4` usando o primeiro argumento;
- `6603227F` chama `6600993D` usando o mesmo primeiro argumento;
- `66032360` chama `660329D1` e empilha novamente `[EBP+8]` como arg1;
- `6603254C–552` lê `context+34h` e depois testa a flag em `subobject+194h`.

Isso demonstra que o argumento 1 é um objeto/contexto estruturado usado em mais de um caminho interno; não identifica sua classe nem sua origem externa. O scan de referências absolutas para `66032156` continua vazio, e não foi localizado callsite direto para essa entrada. Portanto, não se deve chamá-la de método COM específico nem igualá-la ao contexto `[EBX+10h]` do handler tipo 6.

Validação v17:
- Run `50902239770`, job `157125385097`: **success**.
- Artefato `17481042559`, SHA-256 `6b68e5c6a9bb5c3878a9d3acdfb2efc6982a6e19ee3737d910717cace737748b`, 123.177 bytes.
- PASS restrito à análise estática.


## 9. Busca de referências entre módulos — revisão v18

A revisão v18 repetiu a busca de referências para `66032156` em três imagens:

- `MSVBVM60.DLL`: sem referência absoluta ou chamada direta encontrada;
- `Sorteio.exe`: sem referência absoluta ou chamada direta encontrada;
- `MSDERUN.DLL`: sem referência absoluta ou chamada direta encontrada.

Isso não prova ausência de invocação em runtime: a entrada pode ser alcançada por interface/vtable construída dinamicamente, por callback externo ou por mecanismo que não deixa um ponteiro absoluto/call relativo estático nesses módulos. O resultado apenas delimita o que a varredura estática atual não encontrou.

Validação v18:
- Run `50902454568`, job `157126131469`: **success**.
- Artefato `17482205605`, SHA-256 `55618ec7b36cca139ce8a4bf9ee0040a270bdabc4a492f70c29f4b99b74464a6`, 123.177 bytes.
- PASS restrito à execução do analisador.

## 7. Próxima etapa

1. Identificar como `66032156` é publicado/invocado: interfaces, tabelas de função montadas dinamicamente, thunks e objetos de origem.
2. Seguir `66050CA9` e `66054479` somente para classificar o wrapper e seu contrato de retorno.
3. Identificar a estrutura/instância recebida em `[EBP+8]` e sua construção.
4. Identificar a estrutura que fornece `[EBX+10h]` no handler de tipo 6 e provar/refutar a igualdade.
5. Só depois resolver o receptor e a implementação de `vtable+14h`.

