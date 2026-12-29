# AUD-376 — Reconstrução estática do LCG interno de MSVBVM60 6.00.9782

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Binário analisado:** D:\PROJETO-AUDITORIA\original\Loto\Decompiler\Sorteio\MSVBVM60.DLL  
**Identidade:** 1.386.496 bytes; versão 6.00.9782; SHA-256 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E  
**Método:** leitura estática do PE, resolução de exports e desmontagem x86; nenhuma DLL carregada/executada.

## 1. Exports e entrypoints

A tabela PE de exports confirma:
- ordinal 593, rtcRandomNext, RVA 0x000DC1C6, VA preferencial 0x660DC1C6;
- ordinal 594, rtcRandomize, RVA 0x000DC1FB, VA preferencial 0x660DC1FB.

A imagem tem ImageBase 0x66000000. Os entrypoints exportados correspondem aos imports do Sorteio.exe.

## 2. Argumento opcional

Os dois stubs verificam:
- WORD [arg] == 0x000A (VT_ERROR);
- DWORD [arg+8] == 0x80020004 (DISP_E_PARAMNOTFOUND).

Para rtcRandomNext, quando o argumento está ausente, o stub carrega FLD1, empilha o Single 1.0 e chama o helper em 0x660DC234. Isso faz a rotina seguir o caminho positivo de avanço da sequência. Não é Rnd(0), que reutilizaria a amostra anterior.

Para rtcRandomize, o argumento ausente direciona ao helper de semente em 0x660DC299. A leitura de callsites e a semântica pública estão detalhadas em AUD-374.

## 3. Recorrência do estado

No helper 0x660DC234:
- 0x660DC23A chama o accessor de estado em 0x660DD32D;
- 0x660DC24A carrega o estado atual de [state+4];
- 0x660DC255 compara o argumento com 0.0 (constante em 0x6601B4D0);
- para argumento positivo (o caso de Rnd sem argumento, convertido no stub em 1.0), executa a atualização:
  - IMUL ECX, ECX, 0x2BC03;
  - EAX = 0xFFC39EC3;
  - SUB EAX, ECX;
  - AND EAX, 0x00FFFFFF;
  - grava o resultado em [state+4].
- converte o novo estado para inteiro de 64 bits e multiplica por Single em 0x6601B4D8.

Constantes:
- 0x6601B4D0: oito bytes zero, double 0.0;
- 0x6601B4D8: primeiro DWORD 0x33800000, Single 2^-24 = 1/16.777.216.

Assim, para estado x de 24 bits, a atualização é:

    x' = (0xFFC39EC3 - x * 0x2BC03) & 0xFFFFFF
       = (x * 0xFD43FD + 0xC39EC3) & 0xFFFFFF

O valor retornado é:

    r = Single(x' / 2^24)

A recorrência e a escala de saída estão diretamente presentes no código de 6.00.9782. Isso identifica o gerador congruencial linear usado por esse runtime para o caminho positivo de Rnd.

## 4. Construção do valor de Randomize sem argumento

O helper 0x660DC299:
1. chama 0x660DBD1E;
2. armazena o resultado em real4 (Single);
3. obtém o estado por 0x660DD32D;
4. mistura os bits do Single do timer no DWORD [state+4].

A resolução da tabela de imports PE identifica o IAT VA 0x66001100 como KERNEL32.dll!GetLocalTime. Portanto, a rotina 0x660DBD1E lê a estrutura SYSTEMTIME preenchida por GetLocalTime e consome quatro WORDs:
- [EBP-0x0C]: horas;
- [EBP-0x0A]: minutos;
- [EBP-0x08]: segundos;
- [EBP-0x06]: milissegundos.

A aritmética monta horas*3600 + minutos*60 + segundos + milissegundos/1000. A constante double em 0x6601B4B8 é -0.001; a instrução FSUBP produz a adição da fração de milissegundos.

O resultado é armazenado como Single. Se b for a representação binária uint32 desse Single, a mistura observada é:

    mixed16 = ((b >> 16) ^ (b & 0xFFFF)) & 0xFFFF
    state' = (state & 0xFF0000FF) | (mixed16 << 8)

Isso substitui os 16 bits centrais do estado e preserva os bytes superior e inferior do DWORD anterior.

## 5. Localização do estado

O IAT VA 0x660010B8 resolve para KERNEL32.dll!TlsGetValue. O accessor 0x660DD32D empilha o índice TLS global em 0x6610EE7C, chama TlsGetValue, lê o membro +0x24 do contexto retornado e, quando presente, chama 0x660EA889 para obter o membro +0x2C do objeto de estado. A função 0x660EA889 retorna [objeto+0x2C]. O campo usado pela rotina de RNG é [state+4].

A identificação de TlsGetValue confirma que o contexto é recuperado por armazenamento local de thread. AUD-378 fecha a cadeia de alocação/publicação do objeto e prova que o campo +4 inicializado no construtor é o mesmo campo consumido pelo RNG.

## 6. O que já está fechado e o que permanece aberto

**Fechado estaticamente para esta versão 6.00.9782:**
- exports e RVAs de rtcRandomNext/rtcRandomize;
- tratamento do argumento opcional ausente;
- Rnd sem argumento avança a sequência;
- recorrência LCG de 24 bits e escala 2^-24;
- fórmula de mistura do valor Timer convertido para Single;
- GetLocalTime como origem da estrutura SYSTEMTIME;
- TlsGetValue como recuperação do contexto por TLS;
- localização e seed inicial do estado por cadeia de contexto (AUD-378).

**Pendente antes de prometer equivalência de sequência completa:**
- origem/valor inicial dos bytes preservados do estado;
- criação e inicialização inicial do objeto [contexto+0x24]/[objeto+0x2C];
- comparação dinâmica contra o runtime original permanece fora do escopo de segurança; vetores estáticos reproduzíveis estão documentados em AUD-379.

A implementação C#/Python não foi alterada nesta etapa: a recorrência já está identificada, mas a inicialização integral do estado ainda não.

## 7. Segurança

Análise estática somente. MSVBVM60.DLL e Sorteio.exe não foram executados nem carregados. Nenhum ActiveX foi registrado, nenhum banco foi conectado e nenhuma stored procedure/DML foi executada. Nenhum arquivo de main foi alterado.
