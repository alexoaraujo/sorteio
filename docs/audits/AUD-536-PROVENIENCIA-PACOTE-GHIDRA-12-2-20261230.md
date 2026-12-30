# AUD-536 — Proveniência do pacote Ghidra 12.2 e pré-requisitos de runtime

**Data:** 2026-12-30  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Status:** proveniência documental confirmada; pacote não baixado/instalado; Fase A permanece HOLD.

## 1. Objetivo

Confirmar se o pacote referenciado pelo script histórico é uma release oficial e se o hash fixado no repositório corresponde ao hash publicado pelo fornecedor. Registrar pré-requisitos sem instalar ou executar o produto.

## 2. Evidência oficial de release

Página oficial de releases NSA Ghidra:
https://github.com/NationalSecurityAgency/ghidra/releases

A página identifica Ghidra 12.2, tag `Ghidra_12.2_build`, commit curto de release `8ca9077`, data de publicação indicada como 22 de outubro, e hash SHA-256:

`2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67`

O hash coincide exatamente com o valor fixado em `decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh`.

A página oficial também lista a release como Ghidra 12.2. O README oficial do projeto informa que a distribuição multi-plataforma oficial usa o padrão de nome `ghidra_<version>_<release>_<date>.zip`, recomenda JDK 25 de 64 bits e orienta não extrair sobre uma instalação existente.

Referências:
- Release oficial: https://github.com/NationalSecurityAgency/ghidra/releases
- README oficial: https://github.com/NationalSecurityAgency/ghidra
- Script do repositório analisado: `decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh` na branch `decompiler`.

## 3. Resultado de proveniência

| Item | Resultado |
|---|---|
| Versão | Ghidra 12.2 |
| Tag | `Ghidra_12.2_build` |
| Nome do ZIP no script | `ghidra_12.2_PUBLIC_20261016.zip` |
| SHA-256 fixado no script | `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67` |
| SHA-256 publicado na página oficial | Mesmo valor |
| Correspondência | Confirmada documentalmente |
| Download nesta auditoria | Não realizado |
| Hash do pacote local nesta auditoria | Não medido |

A igualdade do hash publicado com o hash fixado no script confirma a consistência do pin de integridade. Não comprova que um arquivo baixado em execução anterior corresponde ao pacote oficial, salvo quando houver hash medido daquele arquivo específico.

## 4. Pré-requisito Java

O README oficial de Ghidra exige JDK 25 de 64 bits para a distribuição 12.2. O histórico da auditoria registra runtime Temurin 25.0.5.1 em um job anterior, mas esse registro não comprova que o ambiente atual tenha o JDK correto nem que o runtime esteja disponível no host de inspeção.

Antes de qualquer execução futura, validar apenas metadados do runtime:
- fornecedor e versão do JDK;
- arquitetura de 64 bits;
- caminho do executável Java;
- versão e integridade da distribuição Ghidra;
- ausência de colisão com instalação existente.

Não instalar ou atualizar Java nesta etapa.

## 5. Limites de segurança

- Não baixar o pacote.
- Não extrair ZIP.
- Não executar `install-ghidra.sh`.
- Não executar `analyzeHeadless`, `ghidraRun` ou scripts de inicialização.
- Não abrir projeto Ghidra.
- Não carregar `MSVBVM60.DLL`, OCX ou ActiveX.
- Não executar workflow de recuperação.
- Não alterar Registry, banco, arquivos de projeto ou fontes VB6/C#/Python.

## 6. Próximos controles necessários

1. Quando houver ambiente autorizado, obter pacote da URL oficial e calcular SHA-256 local antes da extração.
2. Comparar o resultado com o hash oficial acima.
3. Validar JDK 25 de 64 bits sem instalar automaticamente.
4. Usar instalação isolada e descartável; nunca extrair sobre instalação preexistente.
5. Ainda que a instalação seja validada, manter a proibição de abrir o programa. A Fase A só poderá ser ensaiada em cópia descartável e com APIs limitadas a metadados, conforme AUD-533 a AUD-535.

## 7. Conclusão

A proveniência da versão e o hash de release estão documentalmente confirmados por fonte oficial, e o pin do script histórico coincide com a publicação da NSA. O pacote não foi baixado nem verificado localmente nesta auditoria. O requisito JDK 25 está documentado, mas não foi testado no ambiente atual.

**Conclusão: proveniência confirmada; instalação e execução não realizadas; Fase A e recuperação de funções permanecem HOLD.**
