# AUD-730 — Candidatos de VA por literais/DSX e assinaturas do runtime

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `43ac7c2f2574ccd28df0ca63a10bbfd5f751ec98`

## 1. Resultado

AUD-730 reúne referências candidatas que não devem ser promovidas a xrefs confirmadas:
- 40 ocorrências de DWORD bruto em `.text`, todas classificadas na fonte como `raw_dword_not_def_use`;
- 34 comandos DSX com candidatos textuais, todos classificados como `text occurrence only; no verified designer call`;
- 21 endereços de assinatura do runtime, com bytes esperados/observados marcados como verificados na fonte, em domínio de imagem separado de `Sorteio.exe`.

Tabela integral: [AUD-730-VA-CANDIDATES-AND-RUNTIME-SIGNATURES.csv](./AUD-730-VA-CANDIDATES-AND-RUNTIME-SIGNATURES.csv).

## 2. DWORDs literais sem def-use

| Medida | Quantidade |
|---|---:|
| Registros `DE_DESCRIPTOR_LITERAL_XREF.csv` | 40 |
| VAs de origem distintos | 40 |
| VAs de destino distintos | 2 |
| Destino `0040EDDC` | 39 |
| Destino `004283EC` | 1 |

**Status:** candidato não confirmado. A presença de um DWORD com aparência de VA não prova que o código o leia como ponteiro ou que exista relação de uso. Pendente identificar instrução de leitura, def-use, relocação e fluxo de dados.

## 3. Candidatos de comandos DSX

| Medida | Quantidade |
|---|---:|
| Comandos DSX analisados | 34 |
| Candidatos de VA para nome UTF-16 (ocorrências) | 47 |
| VAs distintos de nome UTF-16 | 47 |
| Candidatos de referências absolutas (ocorrências) | 4 |
| VAs distintos de referência absoluta | 4 |
| Comandos classificados como ocorrência textual sem designer call verificado | 34 |

**Status:** candidato textual. Pendente decodificar o offset DSX, validar a string no PE e provar callsite físico/binder e associação de parâmetros. Não inferir execução de stored procedure a partir da string.

## 4. Assinaturas do runtime — domínio separado

O arquivo `DE_RUNTIME_METHODLINK_EVENT_SIGNATURES.csv` contém 21 VAs de código do runtime com bytes e papel documentados. Esses endereços não pertencem ao domínio de VA do módulo `Sorteio.exe` e não devem ser agregados ao índice de 98.314 VAs do aplicativo.

**Status:** bytes de assinatura marcados como verificados na fonte. Pendente confirmar identidade, versão e base do módulo runtime que ancora esses endereços.

## 5. Regras de classificação

| Categoria | Status | Pode ser chamada confirmada? |
|---|---|---|
| DWORD literal | `raw_dword_not_def_use` | Não |
| String/VA candidato DSX | `text occurrence only` | Não |
| Assinatura runtime | Bytes de assinatura verificados; imagem externa | Não representa callsite de `Sorteio.exe` |

**Conclusão:** AUD-730 preserva 74 registros candidatos/DSX e 21 referências do runtime em domínio separado. Nenhum candidato raw DWORD ou DSX foi elevado a xref de código sem evidência def-use/callsite.
