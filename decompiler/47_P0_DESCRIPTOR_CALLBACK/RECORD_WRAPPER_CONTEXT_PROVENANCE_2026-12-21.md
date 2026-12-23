# Proveniência do contexto nos chamadores do record wrapper

Data: 2026-12-21  
PR: #18 — Draft  
Revisão: v12  
Binários-base: `MSVBVM60.DLL` SHA-1 `794c35890febf980e4d86402a72bb58d83139110`; `Sorteio.exe` SHA-1 `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

## 1. Escopo e resultado

Foi corrigida a contagem de parâmetros de `660328DC`: seu frame acessa argumentos até `[EBP+1Ch]`, logo os callsites examinados empilham seis argumentos, não dez. A revisão v11/v12 recuperou os seis argumentos e expandiu os CFGs dos chamadores.

Os três callsites de `660328DC` recebem seu argumento 1 por `push [EBP+8]` no chamador imediato. Os CFGs mostram que os caminhos examinados descendem do parser `660329D1` e preservam esse mesmo argumento 1 através dos wrappers `66032BBD` e `66032C79`. Isso prova continuidade local do ponteiro de contexto dentro dessa rota de desserialização; não prova ainda que esse ponteiro seja o contexto `[EBX+10h]` usado pelo handler de tipo 6.

## 2. Chamadas a 660328DC

| Callsite | Dono CFG | Argumento 1 | Outros argumentos relevantes |
|---|---|---|---|
| `66032BD6` | `66032BBD` | `[EBP+8]` | arg2 `&[EBP-4]`; arg3 `[EBP+14h]`; arg4 ESI; arg5 `[EBP+18h]`; arg6 `[EBP+20h]` |
| `66032C9E` | `66032C79` | `[EBP+8]` | arg2 `&[EBP-8]`; arg3 `[EBX+30h]`; arg4 ESI; arg5 EBX; arg6 `[EBP+1Ch]` |
| `66032D34` | `66032C79` | `[EBP+8]` | arg2 `&[EBP-4]`; arg3 `[EBX+30h]`; arg4 ESI; arg5 EBX; arg6 `[EBP+1Ch]` |

## 3. Continuidade de contexto na árvore do parser

A busca reversa por callsites de entrada encontrou:

- `660329F2 -> 66032BBD`: o chamador `660329D1` empilha `[EBP+8]` como arg1;
- `66032C19 -> 66032BBD`: o mesmo chamador `660329D1` empilha `[EBP+8]` como arg1;
- `66032A33 -> 66032C79`: `660329D1` empilha `[EBP+8]` como arg1;
- `66032CF3 -> 66032C79`: a chamada recursiva empilha novamente `[EBP+8]` como arg1.

Dessa forma, para os três sites de `660328DC`, o primeiro argumento deriva do mesmo argumento 1 recebido pelo parser `660329D1`. Os outros parâmetros e os valores de token podem variar entre chamadas; a continuidade do contexto não implica identidade dos tokens nem dos objetos normalizados.

## 4. Relação com o normalizador

Em cada chamada `660328DC`, o primeiro argumento é encaminhado como arg1 do wrapper `6605A425`. O wrapper usa esse contexto no primeiro argumento de `6605B589`; no ramo token, o normalizador consulta `[context+24h]`; no ramo GUID, usa o contexto recebido por ECX na busca `6606DA5B`.

A continuidade do argumento 1 dentro da árvore `660329D1 -> 66032BBD/66032C79 -> 660328DC -> 6605A425 -> 6605B589` está corroborada por CFG e pushes. Ainda não está provado que `context` corresponda ao campo `[EBX+10h]` do handler `6606E054`.

## 5. Gates restantes

1. Localizar todos os chamadores de entrada de `660329D1` e determinar a origem do seu argumento 1.
2. Identificar a classe/estrutura desse contexto por seus construtores e acessos, sem inferir identidade a partir de offsets.
3. Seguir o contexto do handler de tipo 6 desde `6606DF91` e comparar a origem de `[EBX+10h]` com o argumento 1 de `660329D1`.
4. Comparar os GUIDs concretos/identificadores e os registros retornados pelas duas buscas.
5. Resolver a implementação nativa de `arg5 efetivo.vtable+14h` somente após provar a identidade do receptor.

## 6. Validação v12

- Run: `50901103889`
- Job: `157121495873`
- Resultado: `success`
- Artefato: `17480958562`, `sorteio-descriptor-provenance-v12`
- SHA-256: `0305c0b09e7ec8acb02ff4185ebccf4d13c6fc831c8ca4b5945c134ebfac0381`
- ZIP: 117.594 bytes.

O PASS confirma somente a execução do analisador estático. Sem execução VB6/COM, sem execução SQL/ADO e sem alteração dos binários originais.

