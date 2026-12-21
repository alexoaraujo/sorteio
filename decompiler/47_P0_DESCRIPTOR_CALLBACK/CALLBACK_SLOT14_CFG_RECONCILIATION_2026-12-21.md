# Reconciliação do callback indireto — CFG do slot +14h

Data: 2026-12-21  
PR: #18  
Branch: `codex/p0-descriptor-provenance-20261216-v12`  
Binário-base: `MSVBVM60.DLL`, SHA-1 `794c35890febf980e4d86402a72bb58d83139110`.

## 1. Escopo

Esta revisão expande a listagem CFG completa de `activation_6605A11F` no validador v8. O objetivo é distinguir os dois calls indiretos próximos (`6605A2D7` e `6605A310`) e identificar a proveniência local do registrador usado no segundo.

A análise é estática, intraprocedural e limitada ao CFG recuperado. Não executa o runtime, não prova aliases interprocedurais e não nomeia um método sem a tabela concreta do objeto.

## 2. Caminho que chega a 6605A310

| VA | Instrução | Leitura estática |
|---|---|---|
| `6605A129` | `mov ebx,[ebp+10h]` | preserva o argumento 3 em EBX |
| `6605A15B` | `mov eax,[ebp+18h]` | EAX recebe o argumento 5 |
| `6605A166` | `mov edx,[eax]` | EDX recebe o primeiro DWORD do argumento 5 |
| `6605A16B` | `mov [ebp-0Ch],edx` | salva esse ponteiro em variável local |
| `6605A1B6` | `je 6605A307` | ramo de saída local nula |
| `6605A307` | `mov esi,[ebp+18h]` | ESI recebe novamente o argumento 5 |
| `6605A30A` | `lea eax,[ebp+10h]` | endereço da célula do argumento 3 |
| `6605A30D–30F` | `push eax; push ebx; push esi` | prepara três argumentos |
| `6605A310` | `call [edx+14h]` | despacho indireto no slot +14h da tabela apontada por EDX |

No caminho de `6605A166` até o ramo `6605A307`, não há redefinição de EDX. As instruções intermediárias desse ramo manipulam EAX/ECX/EDI e campos auxiliares; o salto condicional em `6605A1B6` chega diretamente ao bloco `6605A307`. Assim, no callsite `6605A310`, EDX ainda contém o ponteiro carregado de `[arg5]`.

**Conclusão delimitada:** `6605A310` chama o método localizado no deslocamento de bytes `+14h` da tabela de métodos cujo ponteiro está no primeiro DWORD do argumento 5. Não é correto descrever essa operação, sem qualificação, como leitura do campo `record+14h`. O receptor estrutural é o objeto recebido em arg5; o alvo nativo concreto da entrada da tabela continua não resolvido.

## 3. O callsite 6605A2D7 é outro ramo e outro receptor

O caminho alternativo contém:

- `6605A2B8`: EDX recebe o ponteiro salvo em `[ebp-0Ch]`;
- `6605A2BB`: EDX é dereferenciado;
- `6605A2C7`: EDX recebe `[EAX+28h]`, com EAX derivado do argumento 3;
- `6605A2D4`: EDX recebe `[EDX]`;
- `6605A2D7`: chamada indireta `[EDX+10h]`.

Após essa chamada, o caminho segue por `6605A2DA`, `6605A2DE`, `6605A2E3–2FD` e salta para `6605A31F`. Ele não percorre o bloco `6605A307–6605A310`.

Portanto, `6605A2D7` e `6605A310` não são chamadas sequenciais no mesmo caminho. A primeira usa uma interface obtida a partir de `[arg3+28h]` e seu slot `+10h`; a segunda usa o ponteiro de tabela carregado de `[arg5]` e seu slot `+14h`. Não se deve inferir que a segunda depende da preservação de EDX pela primeira.

## 4. Chamadores e proveniência do argumento 5

Os slices estáticos de chamadas confirmam:

- `6605A456` encaminha o argumento 5 do wrapper `6605A425` sem transformação adicional nesse callsite;
- `6605AC87` chama `6605A11F` com EBX como argumento 5;
- `66032935` chama `6605A425` com a variável local `[ebp-8]` como argumento 5;
- `6605AEB8` fornece `[eax+24h]` como argumento 5;
- `66067598` fornece `[ecx+24h]` como argumento 5, onde ECX veio de `[esi+20h]`.

Essas são proveniências locais dos callsites, não uma prova de identidade entre o objeto arg5 e o nó registrado em `child+74h`. O normalizador `6605B589` recebe `&arg5` e pode alterar a célula; logo, entrada original e valor efetivo após normalização devem continuar separados até fechar a cadeia de escrita e leitura.

## 5. Relação com o descritor 0040D8FC

Continuam confirmados, no escopo estático anterior, o lookup do CLSID do descritor `0040D8FC` por tipo 20, o armazenamento do resultado em `child+74h` e a chamada de associação `66008A7E`.

Esta revisão **não** demonstra que:

1. o valor entregue em arg5 por `66067598`, `66032935` ou `6605AC87` é o mesmo nó publicado em `child+74h`;
2. o contexto do normalizador é o mesmo contexto usado pelo handler de tipo 6;
3. a entrada `vtable+14h` de arg5 aponta para uma implementação nativa já identificada;
4. o objeto arg5 é o receptor COM efetivo do caminho de persistência do DataEnvironment.

Os gates de identidade/alias, alvo nativo concreto e receptor COM permanecem abertos.

## 6. Readback da revisão v8

O workflow de auditoria estática v8 foi executado no GitHub Actions:

- Run: `50898821954`
- Job: `157113719341`
- Resultado: `success`
- Artefato: `17480198139`, `sorteio-descriptor-provenance-v8`
- Tamanho ZIP: 115.854 bytes
- Digest SHA-256 reportado pelo upload: `06c3b2d48e430d3b90c399e7b8c61132469cb2084ff661a379d822adc86cf38d`

O job concluiu o validador e publicou o artefato. Esse PASS certifica somente que o analisador estático limitado terminou; não certifica equivalência semântica, execução COM/VB6, nem os gates interprocedurais acima. A revisão do relatório/artefato não deve ser confundida com aprovação do PR.

## 7. Próximas tarefas

1. Identificar a origem e a construção dos objetos fornecidos em arg5 nos chamadores `66032935`, `6605AC87` e `66067598`, mantendo as rotas separadas.
2. Seguir o valor efetivo de arg5 através da célula ByRef modificada por `6605B589`.
3. Recuperar a tabela de métodos do objeto arg5 por sua rotina construtora/QI e resolver o ponteiro no slot `+14h`.
4. Provar ou refutar a igualdade com o nó de `child+74h` por cadeia de cópias/aliases, não por semelhança de offsets.
5. Só depois ligar o receptor a um objeto COM específico e à cadeia de persistência.

Nenhum binário original foi executado, alterado ou patchado. Nenhum caminho de autorização/licenciamento foi contornado.