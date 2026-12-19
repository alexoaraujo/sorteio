# AC-R48 — readback Ghidra: workflow e requisitos

Data: 2026-12-19  
Branch: decompiler

## Resultado da inspeção

Foram lidos no branch os scripts `REV32BHReadback.java`, `restore_msvbvm60_project.py` e os workflows `REA-MSVBVM60-REV32-BH.yml` e `REA-AlteraConfig-Ghidra.yml`.

1. `REA-MSVBVM60-REV32-BH.yml` restaura o projeto Ghidra histórico de MSVBVM60.DLL e executa `REV32BHReadback.java` com `-noanalysis`. Seu script está explicitamente limitado a endereços e estruturas do runtime MSVBVM60; não lê o PE AlteraConfig.exe.
2. `REA-AlteraConfig-Ghidra.yml` analisa diretamente `decompiler/utilitários/AlteraConfig.exe`, instala Ghidra 12.2 e REA 7.1.0, exporta pseudocódigo global e dossiers para uma lista de endereços.
3. O workflow AlteraConfig não contém ainda os endereços/artefatos do contrato AC-R47: base globals `0040E008`, Variant `0040E038`, produtor `0040B130`, thunk `00403C8E`, nem uma busca de referências/leitores da global. Também não é um readback direcionado para os callbacks `00401D50/56/5C`.
4. Portanto, a existência dos workflows não equivale à execução de AC-R48. Não foi disparado workflow nem reivindicado novo pseudocódigo.

## Contrato de AC-R48

Readback focado deve ser executado sobre o PE original AlteraConfig.exe, SHA-256 já registrado no checkpoint anterior: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

Alvos mínimos:
- bytes e instruções em `0040B130`, `00403C8E`, `00401D50`, `00401D56`, `00401D5C`;
- xrefs de leitura e escrita de `0040E038` e referências a `0040E008`;
- funções contendo cada xref, seus callsites e pseudocódigo;
- validação do mapeamento PE/RVA e da identidade/hash da imagem;
- exportação de resultados brutos (TSV/JSON), log do Ghidra e pseudocódigo por função.

A consulta deve distinguir leitura de escrita, referências de dados de referências calculadas/indiretas e função contendo o endereço de instrução. Não converter ausência de xref literal em prova de ausência de consumidor.

## Estado

- AC-R47: confirmado que RVA `0x24BC` contém o ponteiro `0040E008`; isso ancora o endereço-base, não o layout integral nem os leitores.
- AC-R48: **OPEN — workflow adequado identificado, mas execução focalizada ainda não realizada**.
- Próximo passo: acrescentar script de readback específico e integrar sua execução ao workflow AlteraConfig sem alterar o binário original; então inspecionar o artefato real antes de atualizar qualquer conclusão semântica.

## Limite

Este documento registra inspeção de código de automação e contrato de teste. Não é evidência nova extraída do executável e não fecha o consumidor de `0040E038`.
