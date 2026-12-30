# AUD-470 — Inventário de chamadas late-bound no handler cmdAtualizar

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `ae8f0c7a5e294d7b90ba45d3e69f9c7e0d34806c`

## 1. Objetivo

Ampliar a comparação iniciada na AUD-469: verificar se a sequência de chamada indireta / `__vbaObjSet` / `__vbaLateIdCallLd` ocorre somente nos blocos `Fl_ValorPremioFixo` e `TipoRodada`, ou se integra um padrão repetido em `cmdAtualizar`.

## 2. Fontes e integridade

- Executável estático: `C:\Loto\Sorteio.exe`.
- SHA-256: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`, igual à referência AUD-464.
- Inventário Ghidra preexistente: `ghidra_call_xrefs.csv`, 7.933 linhas; `FUN_0047bcb0` é o corpo de função associado ao handler.
- Disassembly comparativo radare2: `AUD_470_accessor_compare.txt`, 56 linhas, SHA-256 `F765AD58BD8F0631D9293FF2C0EA953029D886D8AB0B10E6D0C2A0EBFB31AA8C`.
- A ferramenta indicou que relocations não foram aplicadas; a análise limita-se às instruções e referências exibidas.

Nenhuma execução do programa foi realizada.

## 3. Inventário de chamadas late-bound

O inventário de referências de chamada contém 17 ocorrências de `__vbaLateIdCallLd` dentro de `FUN_0047bcb0`, nos endereços:

`0047BE5D`, `0047BF19`, `0047BFF2`, `0047C0CB`, `0047C1A4`, `0047C27D`, `0047C373`, `0047C497`, `0047C4B7`, `0047C4D7`, `0047C5B5`, `0047C63D`, `0047C7D1`, `0047C877`, `0047C917`, `0047C9A0`, `0047C9CF`.

As chamadas `__vbaObjSet` correspondentes também aparecem repetidamente no mesmo handler. O disassembly pontual mostra em diferentes blocos o uso do mesmo receptor de rotina e a passagem do retorno de chamada indireta para `__vbaObjSet`, seguido do objeto retornado e do endereço de um VARIANT local para `__vbaLateIdCallLd`.

A comparação em AUD-469 já demonstrou a repetição exata do argumento imediato `0x2E` e do deslocamento `+0x37C` entre os blocos de `Fl_ValorPremioFixo` e `TipoRodada`. A ocorrência de 17 chamadas late-bound na função mostra que a construção do comando usa esse mecanismo em múltiplos fragmentos, não sendo uma operação isolada desse campo.

## 4. Interpretação permitida e limites

Evidência sustentada:
- `cmdAtualizar` contém múltiplas operações late-bound.
- O retorno de cada operação é materializado em VARIANT local e segue para helpers de runtime VB.
- O mecanismo se repete em diferentes trechos do mesmo handler.
- A sequência não permite, isoladamente, identificar qual propriedade, controle ou membro de negócio está sendo consultado.

Não sustentado:
- nome de propriedade associado a `+0x37C`;
- significado semântico do argumento `0x2E`;
- identificação de `0x2E` como índice de controle, DISPID, ordinal ou chave;
- mapeamento de qualquer endereço de chamada a um campo SQL específico sem correlação de fluxo de dados independente;
- equivalência entre os diferentes VARIANT locais.

O arquivo de xrefs classifica chamadas aos helpers como `COMPUTED_CALL`; isso identifica o destino do helper importado, mas não resolve o alvo da chamada indireta de objeto que antecede a operação late-bound.

## 5. Próxima verificação

A próxima investigação deve correlacionar cada endereço late-bound com:
1. instruções imediatamente anteriores que preparam os argumentos;
2. objeto produzido pela chamada indireta e armazenado por `__vbaObjSet`;
3. VARIANT local consumido por `__vbaLateIdCallLd`;
4. literal SQL-like e fluxo posterior de concatenação;
5. metadados de classe/controles e fontes de designer, se recuperáveis.

Até que essa correlação seja concluída, `Fl_ValorPremioFixo` permanece sem origem funcional identificada.

## 6. Consequência para os projetos

Nenhuma alteração funcional foi feita em VB6, C# ou Python. Não foi adicionado controle, propriedade, valor padrão, conversão ou regra de persistência. A documentação é a única alteração prevista nesta auditoria.

## 7. Limites operacionais

- `Sorteio.exe` consultado somente por leitura estática; não foi executado.
- Nenhuma DLL de runtime, OCX ou ActiveX foi carregada.
- Não houve alteração do Registry, acesso a banco/Neon ou execução de SQL/DML.
- Nenhuma nova análise headless do Ghidra foi executada.
- Builds e testes não foram executados.
- Nenhum código VB6/C#/Python foi alterado.
- `main` permaneceu fora do escopo.

## 8. Readback

Readback concluído; o conteúdo retornado corresponde ao relatório enviado. Blob SHA inicial: `1e9b0b3f1ee197ae52028e1d31310f085915d581`. Commit SHA inicial: `2b305c53c919dbaef2a1986608abdbc6aa4d4d83`. Contagem de linhas no readback inicial: 77.
