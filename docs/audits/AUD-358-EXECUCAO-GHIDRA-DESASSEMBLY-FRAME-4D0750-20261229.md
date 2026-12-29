# AUD-358 — Execução Ghidra e readback do frame 004D0750

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Alvo:** `main:Sorteio/Sorteio.exe`  
**Método:** análise estática Ghidra Headless, sem execução do PE.

## 1. Identidade do binário — correspondência exata confirmada

O arquivo local usado foi `D:\\Ghidra_Loto\\_receiver_exe_cab_extract_20261223\\Sorteio.exe`.

- Tamanho: **909.312 bytes**.
- Git blob SHA-1 calculado localmente com `git hash-object`: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- O hash coincide exatamente com o blob previamente obtido para `main:Sorteio/Sorteio.exe`.
- SHA-256 local: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.
- ImageBase confirmado pelo readback Ghidra: `0x00400000`.

Portanto, a importação não foi feita sobre uma cópia de procedência incerta: o Git blob local é idêntico ao binário de referência em `main`.

## 2. Ambiente e execução

Runtime localizado em:

- Ghidra: `D:\\PROJETO-AUDITORIA\\AUDITORIA\\tools\\ghidra\\ghidra_12.2_PUBLIC`.
- Java: `D:\\PROJETO-AUDITORIA\\AUDITORIA\\tools\\jdk25\\jdk-25.0.5.1+2`.
- Headless: `support\\analyzeHeadless.bat`.

Primeira execução importou o PE, mas a compilação do script falhou porque `Instruction.getBytes()` declara `MemoryAccessException`. A assinatura do helper `bytes(Instruction)` foi corrigida para propagar a exceção; a correção foi versionada no próprio script. A segunda execução, em projeto Ghidra novo `Sorteio_Frame4D0750_AUD358_R2`, concluiu com **exit code 0**.

Parâmetros operacionais relevantes:
- importação do PE de referência;
- `-noanalysis` para evitar análise global automática;
- execução do script `Frame4D0750Readback.java`;
- desassemblagem estática acionada pelo script a partir de RVA `0xD0750`, com limite nominal RVA `0xD1A90`;
- pseudocódigo produzido pelo decompiler do Ghidra.

Nenhuma instrução de `Sorteio.exe` foi executada. O trabalho foi feito pelo loader, disassembler e decompiler do Ghidra.

## 3. Artefatos produzidos e versionados

1. `decompiler/00_SORTEIO_FRAME_4D0750/output/Frame4D0750-004D0750.asm`
   - 56.517 caracteres; 1.109 linhas.
   - SHA/blob Git: `6fde73e4ffbcfc9f8106ca85ef959a654abf6ed5`.
2. `decompiler/00_SORTEIO_FRAME_4D0750/output/Frame4D0750-004D0750.c`
   - 24.950 caracteres normalizados em readback; 702 linhas.
   - SHA/blob Git: `cc88539b4a11f804fa0e9e71f0fbd989c96c0667`.
3. `decompiler/00_SORTEIO_FRAME_4D0750/Frame4D0750Readback.java`
   - versão corrigida do script, SHA/blob Git `d93500f3bc3e47ca651393382662cf74a0034085`.

O marcador de saída contém:
```
Frame4D0750Readback
image_base=00400000
entry=004d0750
next_entry=004d1a90
```

## 4. Limites exatos do corpo de função reportado pelo Ghidra

O Ghidra nomeou a função como `FUN_004d0750` e reportou o corpo:

- `004D0750–004D17EF`
- `004D19F6–004D1A02`
- `004D1A5E–004D1A67`
- `004D1A7D–004D1A83`

O corpo é descontínuo. O bloco `004D1A5E–004D1A67` contém chamada a `__vbaFreeStr` e `RET`; há ainda um bloco separado `004D1A7D–004D1A83`, que termina em `INT3` e cuja função semântica não foi estabelecida. **Há uma divergência a resolver:** a auditoria manual AUD-341 havia identificado um epílogo `004D1A77–004D1A7C` com `RET 0x04`, mas esse intervalo não aparece no corpo nem no ASM emitido pelo Ghidra. Não se deve substituir uma evidência pela outra sem inspecionar bytes, limites de bloco e fluxo de exceção. O limite nominal `004D1A90` usado no script é a fronteira superior de segurança da extração, não uma afirmação de que todos os bytes até ali pertencem ao corpo de função.

O arquivo ASM contém as instruções que o Ghidra atribuiu ao corpo da função. Ele não deve ser confundido com uma varredura linear de cada byte do intervalo `004D0750–004D1A90`. Blocos não alcançados pelo fluxo de desassemblagem ou não incluídos no corpo permanecem como questão separada para AUD-359.

## 5. Primeiras observações técnicas confirmadas

- A entrada `004D0750` começa com prólogo x86 `PUSH EBP; MOV EBP,ESP; SUB ESP,0x18`.
- O Ghidra confirma a chamada indireta `[ECX+0x30C]` em `004D07B4`, seguida de `__vbaObjSet` em `004D07BF`.
- `004D07DC` chama o slot `+0x5C` do objeto temporário; o retorno é comparado com zero e o ramo negativo segue para tratamento HRESULT.
- Em `004D0DD1`, `004D0E2E` e em outros pontos do corpo há chamadas indiretas por slots `+0x40` e `+0x50`, coerentes com o inventário manual anterior.
- O decompiler recuperou uma função C-like com temporários de stack, wrappers VB6 e chamadas indiretas. Seus nomes de variáveis são artificiais e **não** constituem nomes semânticos dos objetos ou métodos COM.

O artefato completo deve ser consultado antes de qualquer atribuição semântica. A evidência de máquina ainda não autoriza nomear contratos dos slots COM.

## 6. Referências entrantes

O arquivo `frame-4D0750-references.tsv` foi gerado com apenas o cabeçalho: nenhuma referência direta registrada foi encontrada apontando para o endereço de entrada `004D0750` na base importada. Isso não exclui chamadas indiretas, dispatch VB6, entradas por tabela ou referências não representadas como xref direto.

## 7. Próxima sequência prioritária — AUD-359

1. Investigar o intervalo que ficou fora do corpo reportado, especialmente `004D17F0–004D19F5`, sem assumir que seja código ou dados antes de inspecionar as referências e bytes.
2. Comparar os blocos do ASM Ghidra com a reconstrução manual AUD-350–AUD-352, principalmente os locais `[EBP-F8]`, `[EBP-100]`, `[EBP-110]`, `[EBP-CC]` e `[EBP-C0]`.
3. Validar separadamente o prólogo, epílogo e limites de função; manter o limite `004D1A90` como teto de inspeção, não como corpo presumido.
4. Corrigir o TSV de referências se necessário e registrar ausência de xrefs sem extrapolar.
5. Manter slots COM sem nome até obter IID/interface/type library ou contrato independente.

## 8. Integridade

`main` permaneceu intocada. Nenhuma build, deploy, merge, registro de OCX, conexão a banco, SQL ou alteração de registry foi realizada. O projeto Ghidra e os artefatos de saída foram criados no diretório de auditoria do dispositivo remoto; somente o script e os resultados textuais foram versionados nesta branch.
