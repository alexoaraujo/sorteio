# AUD-433 — Separação dos fluxos de VirtualProtect em MSVBVM60

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Escopo: análise estática dos artefatos de disassembly da DLL MSVBVM60 já inventariados em AUD-431/AUD-432.

## Evidência e integridade

A análise utilizou o artefato GitHub Actions `recovery-MSVBVM60.DLL-disassembly` (artifact ID `16752856066`), SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`. O ZIP passou na validação CRC. Foram consultados `capstone.asm`, `objdump.asm` e `inventory/recovery.sqlite` em modo somente leitura.

O inventário Ghidra anterior registra `analysis-status=timeout`. As arestas extraídas do disassembly têm `origin=linear_candidate`; portanto, não são tratadas como CFG validado nem como prova suficiente de limites de função.

## 1. Chamada em 0x660E401F — guarda associada ao TLS

A sequência em `0x660E3FD3` consulta o índice TLS `0x6610EE7C` por `TlsGetValue`, lê o campo `+0x44` e calcula uma margem em relação ao endereço local `[EBP-4]`. Se a margem exceder `0x600`, prossegue para a chamada:

- `0x660E4009`: lê a global `0x6610ED3C`;
- calcula o tamanho como `0x104` quando a global é zero e `1` quando não é zero;
- empilha `PAGE_NOACCESS=1`, o endereço TLS+0x44 e o ponteiro para o valor antigo;
- `0x660E401F`: chama `VirtualProtect`;
- se o retorno indicar sucesso, consulta novamente o TLS e zera o campo `+0x44`.

A sequência é consistente com proteção de região relacionada ao limite da pilha/guard region, mas o propósito exato e o significado da global `0x6610ED3C` permanecem não demonstrados.

## 2. Chamada em 0x66004A9F — fluxo distinto de alteração de proteção/cache

A sequência independente em `0x66004A71–0x66004AB9`:

- lê `0x6610EC60`, `0x6610EC64` e `0x6610EC5C`;
- calcula `ESI = ECX + EDX - EAX`;
- calcula o novo valor de proteção em `ECX` a partir de `EDI`, com máscara `0x1C` e deslocamento `+4`;
- passa `EAX` como endereço-base, `ESI` como tamanho, `ECX` como nova proteção e `[EBP+8]` como endereço para a proteção anterior;
- chama `VirtualProtect` em `0x66004A9F`;
- em seguida chama `GetCurrentProcess` e `FlushInstructionCache`;
- grava `EDI` em `0x6610EC68`.

Essa sequência não consulta o TLS `0x6610EE7C` nem o campo `+0x44`. A presença de `FlushInstructionCache` e a gravação de `0x6610EC68` indicam um fluxo de proteção/cache separado; não há evidência suficiente para nomear a região ou a finalidade funcional.

## 3. Conclusão

As chamadas `VirtualProtect` em `0x660E401F` e `0x66004A9F` devem permanecer em trilhas de auditoria separadas. Não se deve atribuir à segunda a semântica de guarda de pilha observada na primeira.

## Limitações e segurança

- Não foi carregada nem executada a DLL ou o binário VB6.
- Nenhuma chamada de API foi executada; as chamadas foram analisadas apenas como instruções estáticas.
- Nenhuma conexão ou operação SQL foi realizada.
- Não foram atribuídos significados de negócio às globais `0x6610EC5C`, `0x6610EC60`, `0x6610EC64`, `0x6610EC68` ou `0x6610ED3C`.
- A indexação de funções/arestas é auxiliar e não substitui CFG validado; a análise Ghidra anterior terminou por timeout.
