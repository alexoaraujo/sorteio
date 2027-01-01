# AUD-864 — Correlação limitada de salvamento, instalação e restauração de FS:0

## Objetivo
Correlacionar, no intervalo 0x4DA960–0x4DA9F0, a leitura de FS:0, o salvamento do valor anterior na pilha, a instalação de ESP em FS:0 e a restauração posterior a partir do slot EBP-0x14.

## Evidência nativa de referência
AUD-863 encontrou quatro eventos:
- 004DA96B: `mov eax,fs:0x0`
- 004DA972: `mov DWORD PTR fs:0x0,esp`
- 004DA9D4: `mov ecx,DWORD PTR [ebp-0x14]`
- 004DA9D9: `mov DWORD PTR fs:0x0,ecx`

A listagem nativa mostra `push eax` imediatamente após a leitura de FS:0. Entre o carregamento de ECX a partir de [EBP-0x14] e a escrita de ECX em FS:0 ocorrem `pop edi` e `pop esi`; esses passos não alteram ECX.

## Método
O scanner exige a sequência contígua de setup:
1. `mov reg,fs:0`
2. `push reg`
3. `mov DWORD PTR fs:0,esp`

Para a restauração, correlaciona:
1. `mov reg,DWORD PTR [ebp-0x14]`
2. Uma escrita posterior de FS:0 a partir do mesmo registrador, permitindo instruções intermediárias preservadoras e rejeitando uma sobrescrita explícita do registrador.

## Limitações
A correlação é sintática e limitada à janela de disassembly. Não identifica o valor constante empilhado como handler, não nomeia estrutura ou rotina, não prova semântica de exceção em runtime e não faz análise completa de fluxo de controle, aliases ou caminhos.

## Resultado nativo — execução integrada

- Workflow run: 53094417010 (completed/success).
- Commit validado: 1fa6ee75311b5d75d61b816a1c31e31f7027dc1e.
- Artefato: 18384275353.
- Inventário: 56 instruções; setup e restauração correlacionados.
- Setup observado:
  - 004DA96B: `mov eax,fs:0x0`
  - 004DA971: `push eax`
  - 004DA972: `mov DWORD PTR fs:0x0,esp`
- Restauração observada:
  - 004DA9D4: `mov ecx,DWORD PTR [ebp-0x14]`
  - 004DA9D7 e 004DA9D8: `pop edi`, `pop esi` (preservam ECX).
  - 004DA9D9: `mov DWORD PTR fs:0x0,ecx`

O relatório confirmou `setup_sequence_found=true`, `restore_sequence_found=true` e `complete_correlated_sequence=true`. Isso sustenta uma sequência de salvamento/instalação/restauração do valor de FS:0 no trecho analisado, sem identificar o valor constante empilhado como handler nem inferir semântica de runtime.

## Resultado nativo — execução integrada

A execução GitHub Actions `53094142980` terminou com `completed/success`. O artefato `18382728377` foi baixado e inspecionado; o arquivo `AUD-864-FS-CHAIN-SEQUENCE.json` confirmou:

- Estado: `BOUNDED_FS_CHAIN_SEQUENCE_AUDIT_COMPLETED`.
- Intervalo: `0x4DA960–0x4DA9F0` (fim exclusivo), 56 instruções.
- Setup correlacionado: `004DA96B mov eax,fs:0x0`, `004DA971 push eax`, `004DA972 mov DWORD PTR fs:0x0,esp`.
- Restauração correlacionada: `004DA9D4 mov ecx,DWORD PTR [ebp-0x14]` e `004DA9D9 mov DWORD PTR fs:0x0,ecx`.
- Entre a leitura do slot e a escrita em FS:0 foram observados `pop edi` e `pop esi`; o registrador ECX não é destino dessas instruções.
- `setup_sequence_found`, `restore_sequence_found` e `complete_correlated_sequence`: todos `true`.

## Validação

- Os seis testes focados de AUD-864 passaram.
- Build Release C# e harness de contratos C# passaram no mesmo workflow.
- A suíte completa Python passou: 73 testes.
- A suíte geral `tools/tests` também passou: 142 testes.
- O artefato foi inspecionado diretamente; a sequência de setup/restauração e as duas instruções intermediárias foram conferidas no JSON.

A correlação permanece limitada à ordem e aos operandos observados. Ela não prova que o slot EBP-0x14 contém semanticamente o antigo valor de FS:0, não identifica o handler e não substitui análise de fluxo de controle ou execução dinâmica.

## Validação cruzada dos projetos

Na mesma execução integrada 53094417010, também foram concluídas com sucesso:
- Compilação do projeto C# .NET 8.
- Teste de contrato C# de despacho do ciclo de vida.
- Testes completos do projeto Python de reconstrução.
- Teste focado AUD-864 e geração nativa do relatório JSON.

No computador remoto, o clone de trabalho foi sincronizado para o commit 1fa6ee75311b5d75d61b816a1c31e31f7027dc1e. A suíte local `tools/tests` passou com 142 testes no Python 3.14.7; a suíte Python de reconstrução passou com 73 testes, e o build/teste C# também passou.
