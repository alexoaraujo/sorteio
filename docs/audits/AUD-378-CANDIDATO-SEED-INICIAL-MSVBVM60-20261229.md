# AUD-378 — Candidato a seed inicial do estado RNG no MSVBVM60 6.00.9782

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**DLL:** MSVBVM60.DLL 6.00.9782, SHA-256 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E  
**Escopo:** correlacionar a gravação de 0x00050000 com o objeto devolvido pelo accessor usado por rtcRandomNext/rtcRandomize.

## 1. Observação binária

Busca estática no arquivo local encontrou, na seção .text:
- file offset 0x93EE;
- VA preferencial 0x660093EE;
- bytes no contexto decodificado: `mov dword ptr [esi+4], 0x50000`.

A instrução grava 0x00050000 no campo DWORD em +4 de um objeto apontado por ESI. A desmontagem do bloco completo identifica a função iniciada em 0x660093AB e o caminho de criação que a chama:

- 0x660EA815 inicia o construtor do objeto de contexto, guarda a instância em ESI e obtém o contexto atual pela chamada IAT em 0x660EA827; a tabela de imports resolve esse IAT (VA 0x660010B8) como KERNEL32.dll!TlsGetValue.
- 0x660EA85E–0x660EA869 calcula &[ESI+0x2C], zera esse campo e chama 0x660093AB com o ponteiro de saída e o argumento zero.
- Na função 0x660093AB, o caminho de alocação (0x6600942B–0x66009448) reserva e zera o bloco de estado; 0x660093E9–0x660093F2 grava 0x00050000 em [ESI+4]; 0x66009452 publica o ponteiro no endereço de saída recebido.
- O accessor 0x660DD32D chama KERNEL32.dll!TlsGetValue com o índice global 0x6610EE7C, obtém o contexto da thread, lê seu membro +0x24 e chama 0x660EA889; esta última função retorna exatamente [objeto+0x2C] (0x660EA889–0x660EA890).
- Logo, o ponteiro publicado no membro +0x2C pelo construtor é o mesmo ponteiro recuperado pelo accessor utilizado pelo RNG. O campo +4 desse bloco é o estado lido/atualizado por rtcRandomNext e rtcRandomize em AUD-376.

A cadeia construtor → campo +0x2C → accessor 0x660DD32D → bloco de estado e a coincidência do campo +4 estabelecem a identidade do objeto, não apenas uma coincidência de deslocamento.

## 2. Classificação conclusiva

A classificação passa a **seed inicial padrão confirmada para o bloco de estado RNG criado por esse construtor**. O estado DWORD é inicializado em 0x00050000; o accessor do RNG recupera o mesmo bloco por meio do membro +0x2C.

A confirmação aplica-se ao caminho de construção observado no runtime 6.00.9782. Não significa que o estado permaneça 0x00050000 após Randomize ou após chamadas Rnd: Randomize sem argumento mistura o Timer no estado e Rnd avança a recorrência.

Os projetos C# e Python passam a usar 0x00050000 como seed padrão, mantendo a possibilidade de injetar um DWORD explícito para testes e cenários controlados.

## 3. Limites remanescentes

1. A análise estática confirma a seed no caminho do construtor examinado; não prova por si só todos os caminhos alternativos de criação/reciclagem de contexto do runtime.
2. O ciclo de vida completo do contexto/thread e a frequência de recriação ainda podem ser aprofundados.
3. A reprodução não executa a DLL nem o EXE; a equivalência foi estabelecida por cadeia de instruções e contratos internos observados, não por comparação dinâmica com o runtime.

## 4. Segurança

Leitura estática de bytes e desmontagem offline. MSVBVM60.DLL e Sorteio.exe não foram executados nem carregados. Nenhum ActiveX foi registrado; nenhum banco foi conectado; nenhuma procedure/DML foi executada. Nenhum arquivo de main foi alterado.
