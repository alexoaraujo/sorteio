# MSDERUN — vínculo estático entre recurso embutido e persistência

## Vtables originais

O layout do objeto MSDERUN instala a vtable 57212678 no subobjeto +4C e a vtable 572126A0 em +48. A primeira segue a ordem de métodos de _HDataEnvironment (IID C0E45033-5775-11D0-B388-00A0C9055D8E); a segunda corresponde a IPersistStreamInit.

- _HDataEnvironment.Load: vtable 57212678+18h → 57204EA7.
- _HDataEnvironment.Init: 57212678+1Ch → 57204F62.
- IPersistStreamInit.Load: 572126A0+14h → 57204C4C.
- IPersistStreamInit.Save também aponta para 57204F62; esse stub retorna E_NOTIMPL (80004001).

## Corpo do loader e stream nomeado

O disassembly original de MSDERUN.DLL mostra:

1. 57204EA7 chama o método de vtable +10h em um objeto de storage em 57204EBF. Os argumentos correspondem a IStorage::OpenStream: nome UTF-16 RuntimeSaveStream, reserved1=0, modo 10h, reserved2=0 e ponteiro de saída do stream.
2. Em 57204ED3, o método chama o slot +14h do subobjeto de persistência: IPersistStreamInit::Load, passando o IStream aberto.
3. Em 57204EDE, libera o IStream por IUnknown::Release.
4. 57204C4C chama IStream::Read no slot +0Ch e lê um cabeçalho de 12 bytes. Compara magic 27083417 e versão 00020001.

## Recurso do Sorteio.exe

O registro DataEnvironment 0040D8FC contém em 0040D944 um ponteiro para 004283EC. No recurso, em 0042848F (offset A3h), os 12 bytes são:

- magic: 27083417
- versão: 00020001
- tamanho declarado: 00003BD8

O primeiro comando DSX conBingo começa em 004284AB (offset BFh), 0x1C bytes após o cabeçalho. O magic, a versão e o tamanho correspondem exatamente ao formato validado pelo IPersistStreamInit::Load original. Isso confirma que o recurso embutido contém o formato de persistência consumido pelo loader; não prova sozinho que a instância runtime do Sorteio chamou esse caminho.

## Limite de certeza e próxima ação

A ordem da vtable, os destinos originais, a chamada IStorage::OpenStream → IPersistStreamInit::Load e a igualdade byte a byte do cabeçalho estão comprovadas estaticamente. O receptor IStorage efetivamente usado pela instância Sorteio e a chamada runtime que conecta 004283EC a 57204EA7 ainda não foram observados.

Há uma discrepância ABI a resolver: o TypeLib descreve _HDataEnvironment.Load com três parâmetros e Init com um, enquanto os destinos de vtable apresentam limpezas de pilha ret 8 e ret 0Ch, respectivamente. Não normalizar nem corrigir o TypeLib por inferência. A análise Ghidra focada foi adicionada para decompilar 57204EA7, 57204F62 e 57204C4C.

O objetivo 9 recebe status PASS_STATIC_FORMAT_LINK, mas continua aberto quanto ao callsite/runtime. Objetivo 6 continua sendo a primeira fronteira P0 não encerrada; objetivos 7–11 não são promovidos.
