# AUD-469 — Repetição do accessor nativo no bloco TipoRodada

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `ab732df3a0cc754f8fddfed62f35cf4b18f5bb91`

## 1. Objetivo

Testar se o argumento imediato `0x2E` observado na chamada indireta de `Fl_ValorPremioFixo` poderia ser interpretado como índice de controle ou identificador exclusivo desse campo, comparando com o bloco nativo imediatamente posterior.

## 2. Evidência comparativa

No bloco de `Fl_ValorPremioFixo`:
- `0047C61A`: `push 0`
- `0047C61C`: `push 0x2E`
- `0047C627`: chamada indireta por `[EDX+0x37C]`
- `0047C632`: `__vbaObjSet`
- `0047C63D`: `__vbaLateIdCallLd`
- `0047C64C`: push do literal `0x419524` (`Fl_ValorPremioFixo =`)
- `0047C651`: `__vbaStrCat`

No bloco seguinte, cujo literal é `TipoRodada =` em `0x419554`:
- `0047C7AA`: prepara o endereço do VARIANT local;
- `0047C7AE`: `push 0`;
- `0047C7B0`: `push 0x2E`;
- `0047C7B2–0047C7BA`: carrega o mesmo ponteiro receptor de `[EBP+8]`;
- `0047C7BB`: chamada indireta pelo mesmo deslocamento `[EAX+0x37C]`;
- `0047C7C6`: `__vbaObjSet`;
- `0047C7D1`: `__vbaLateIdCallLd`.

Portanto, a mesma combinação de constantes e o mesmo slot de chamada indireta reaparecem no bloco de `TipoRodada`, no mesmo procedimento `FUN_0047bcb0`.

## 3. Conclusão

O argumento `0x2E` não é exclusivo do bloco `Fl_ValorPremioFixo`. A repetição no bloco `TipoRodada` impede tratá-lo, com a evidência disponível, como índice de controle exclusivo desse campo. Também não prova que seja DISPID, ordinal de coleção ou índice de controle. O deslocamento de vtable `+0x37C` permanece sem identificação semântica.

A comparação reforça apenas que a rotina usa um padrão de acesso indireto seguido de `__vbaObjSet` e `__vbaLateIdCallLd` para obter valores associados a mais de um fragmento SQL-like. Para descobrir a origem, será necessário resolver o contrato da interface/receptor e os parâmetros efetivos do helper, com metadados independentes.

## 4. Consequência para reconstrução

Nenhuma alteração funcional foi feita nos projetos VB6, C# ou Python. Não mapear `0x2E` para um controle, não criar propriedade presumida e não alterar a persistência. A proveniência imediata descrita na AUD-468 permanece válida, mas o nome do membro e a fonte de negócio continuam em aberto.

## 5. Limites operacionais

- Executável consultado somente por leitura estática; não foi executado.
- Nenhuma DLL de runtime, OCX ou ActiveX foi carregada.
- Não houve alteração do Registry, acesso a banco/Neon ou execução de SQL/DML.
- Nenhuma nova análise Ghidra foi executada; a desmontagem comparativa usa os arquivos de saída radare2 registrados na AUD-468.
- Builds e testes não foram executados.
- Nenhum código VB6/C#/Python foi alterado.
- Somente este relatório foi criado na branch de auditoria; `main` não foi modificada.

## 6. Readback

Readback concluído; conteúdo retornado coincide com o relatório enviado. Blob SHA inicial: `47673c5d9ff576f90bcd7ddde3e6291fe941cb22`. Commit SHA inicial: `6b80f459b5c7a2ee5c7272ee810ad4523b15e331`. Contagem de linhas no readback inicial: 57.
