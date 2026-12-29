# AUD-356 — Artefatos Ghidra e rotina estática para o frame 004D0750

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário de referência:** `main:Sorteio/Sorteio.exe`  
**ImageBase esperado:** `0x00400000`  
**Escopo:** identificar artefatos de desassemblagem aplicáveis e preparar extração reproduzível, sem executar o programa.

## 1. Resultado da inspeção

Foram encontrados dois scripts Ghidra versionados:

- `decompiler/33_ALTERACONFIG/REV32AUReadback.java`
- `decompiler/33_ALTERACONFIG/REV32BHReadback.java`

O primeiro usa alvos RVA `0x660...`; o segundo também usa alvos `0x660...` e dados associados a outra imagem/programa. São precedentes de metodologia (desassemblagem, readback de bytes, referências e decompilação), mas **não** são saídas do frame do Sorteio nem podem ser aplicados sem adaptação.

A busca por `004D0750`, `004D0A44`, `EBP-0xF8` e `analyzeHeadless` não encontrou um dump Ghidra específico versionado. O único resultado direto de `Proc_15_38_4D0750` continua sendo o inventário em `Sorteio/decompile/Sorteio.txt`.

## 2. Rotina específica adicionada

Foi criado:

`decompiler/00_SORTEIO_FRAME_4D0750/Frame4D0750Readback.java`

A rotina é destinada a ser executada **dentro do Ghidra**, após importar o PE exato do repositório. Ela:

1. exige ImageBase `0x00400000`;
2. define a entrada em RVA `0xD0750` (VA `0x004D0750`) e o limite nominal seguinte em RVA `0xD1A90` (VA `0x004D1A90`);
3. solicita desassemblagem estática da região se a função ainda não estiver definida;
4. grava instruções, bytes originais, VA/RVA e destinos de fluxo no arquivo `frame-4D0750.asm`;
5. grava referências entrantes à entrada da função em `frame-4D0750-references.tsv`;
6. tenta gerar pseudocódigo em `frame-4D0750.c`, preservando mensagem de erro quando indisponível;
7. gera marcador `readback-complete.txt` com identidade básica do programa e endereços.

A rotina não inicia o executável, não invoca COM, não carrega OCX, não acessa banco nem altera registry. O arquivo de saída deve ser guardado como artefato da análise e conferido contra o blob PE de referência.

## 3. Limite de validação nesta etapa

O script foi versionado, mas **não foi executado em Ghidra neste ambiente**. Portanto, não há ainda output .asm/.c, nem confirmação empírica de que o Ghidra reconhece o frame como uma única função com os limites esperados. A rotina é um instrumento preparado, não evidência de desassemblagem já obtida.

Na execução controlada, verificar:
- programa importado corresponde ao blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`;
- formato PE32 e ImageBase `0x00400000`;
- entry point/VA/RVA conferem;
- limites da função não atravessam `004D1A90`;
- bytes e instruções são revisados nos cinco locais/temporários de interesse;
- saltos e blocos de exceção/limpeza são incluídos, sem extrapolar o limite real da função.

Se a análise automática criar uma função incompleta ou com limites incorretos, preservar a saída bruta e corrigir a delimitação no Ghidra antes de interpretar os dados.

## 4. Relação com AUD-351/AUD-352/AUD-355

AUD-351 e AUD-352 continuam como evidência pontual dos endereços e operações explicitamente registrados. AUD-355 permanece correto ao afirmar que o inventário de procedures não é desassemblado e não permite reconstrução adicional dos temporários. AUD-356 reduz o bloqueio ao fornecer uma rotina direcionada, mas não declara o bloqueio resolvido.

## 5. Integridade e segurança

- `main:Sorteio/Sorteio.exe` é somente referência; nenhum arquivo foi alterado.
- Nenhum executável foi iniciado.
- Nenhuma OCX/ActiveX foi carregada ou registrada.
- Nenhuma consulta ou alteração de registry foi feita.
- Nenhuma conexão ou instrução SQL foi executada.
- Nenhum build, deploy, merge ou promoção foi realizado.
- A rotina e este relatório foram adicionados exclusivamente à branch de auditoria.

## 6. Próxima etapa

Executar a rotina em uma instância Ghidra autorizada com o PE de referência importado, recolher o output e fazer readback/versionamento do artefato resultante. Só então retomar o rastreamento de definição/uso de `[EBP-F8]`, `[EBP-100]`, `[EBP-110]`, `[EBP-CC]` e `[EBP-C0]` por bloco e caminho de controle.

---
**Conclusão:** há metodologia Ghidra no repositório, mas seus alvos atuais pertencem a outro programa. AUD-356 adiciona um extrator específico do frame do Sorteio, ainda pendente de execução e validação em Ghidra; nenhum novo comportamento dos slots COM foi inferido.