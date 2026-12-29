# AUD-380 — Resolução dos imports TLS e GetLocalTime no MSVBVM60

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Binário:** MSVBVM60.DLL 6.00.9782, SHA-256 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E  
**Método:** análise estática do diretório PE de imports e correlação com callsites já desmontados; nenhuma DLL foi carregada ou executada.

## 1. Resolução da tabela de imports

A varredura do diretório PE de imports (RVA 0xF8C80, tamanho 0xD6) correlacionou os IAT slots relevantes:

| IAT VA | DLL | Símbolo |
|---:|---|---|
| 0x660010A8 | KERNEL32.dll | InterlockedIncrement |
| 0x660010B8 | KERNEL32.dll | TlsGetValue |
| 0x66001100 | KERNEL32.dll | GetLocalTime |

## 2. Correlação com Randomize

- O helper 0x660DBD1E chama a função importada por 0x66001100.
- A função é GetLocalTime; o buffer lido pelo helper tem 20 bytes e os WORDs consumidos correspondem a wHour, wMinute, wSecond e wMilliseconds de SYSTEMTIME.
- A aritmética já reconstruída em AUD-376 monta segundos desde meia-noite com fração de milissegundos e converte o resultado para Single antes da mistura no estado RNG.
- Portanto, Randomize sem argumento usa GetLocalTime como fonte temporal no caminho analisado; a semente efetiva depende do horário local capturado.

## 3. Correlação com contexto TLS

- O accessor 0x660DD32D chama o IAT VA 0x660010B8.
- O import resolve para TlsGetValue; o argumento é o índice global em 0x6610EE7C.
- O accessor usa o valor retornado para obter o membro +0x24 do contexto e, em seguida, o objeto +0x2C que contém o estado RNG.
- O construtor em 0x660EA815 também chama TlsGetValue e prepara o objeto/contexto; AUD-378 demonstra que o bloco publicado em +0x2C é aquele cujo DWORD +4 recebe 0x00050000.

## 4. Efeito para a reconstrução

A cadeia estática agora sustenta:

1. criação do contexto e seed inicial 0x00050000;
2. recuperação do contexto por TlsGetValue;
3. leitura de GetLocalTime para Randomize sem argumento;
4. conversão para Single e mistura dos bits no estado;
5. avanço do LCG por rtcRandomNext sem argumento.

Os vetores reprodutíveis com Timer controlado estão em AUD-379. O estado puro 0x00050000 é apenas o estado imediatamente após a criação; o sorteio observado chama Randomize e, portanto, usa estado temporalmente misturado.

## 5. Limites e segurança

A resolução dos imports é estática e identifica os nomes exportados pela KERNEL32.dll, mas não executa nem valida dinamicamente o comportamento do runtime. MSVBVM60.DLL e Sorteio.exe não foram executados/carregados; nenhum ActiveX foi registrado; nenhum banco foi conectado; nenhuma procedure/DML foi executada; main não foi alterada.
