# AUD-823 — Resolução integral da IAT e correlação das chamadas candidatas

Data: 2026-12-31  
Branch: reconstruction/vb6-source-parser-20261230  
Executável: Sorteio/Sorteio.exe, Git blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.  
Runtime: Sorteio/MSVBVM60.DLL, Git blob 794c35890febf980e4d86402a72bb58d83139110.

## Método

Foram lidos estaticamente os diretórios PE Import/Export de ambos os arquivos. O executável contém 237 thunks de importação; cada IAT VA foi calculada a partir do RVA do FirstThunk e ImageBase do executável. Para a MSVBVM60, os nomes foram cruzados por AddressOfNames e AddressOfNameOrdinals; imports por ordinal foram associados ao nome, RVA e VA de export correspondente. Nenhum binário foi executado ou carregado.

## Resultado da IAT

- Entradas importadas: **237**.
- DLL de destino: **237/237 MSVBVM60.DLL**.
- Imports nomeados ou ordinais resolvidos: **237/237**.
- Imports por ordinal resolvidos para nome exportado: **63**.
- Imports restantes por nome: **174**.

### Alvos anteriormente sem nome

| IAT VA | Ordinal | Export resolvido |
|---|---:|---|
| 004010F4 | 595 | rtcMsgBox |
| 00401094 | 660 | rtcVarFromFormatVar |
| 004010A0 | 661 | rtcDateAdd |
| 004010A4 | 662 | rtcDateDiff |
| 00401254 | 608 | rtcVarBstrFromAnsi |
| 004012C0 | 681 | rtcImmediateIf |
| 004012E8 | — | __vbaI4Var |
| 004012F8 | 610 | rtcGetDateVar |

Todos os 18 alvos presentes no inventário AUD-822 foram mapeados para import names. Alguns endereços são funções runtime RTC e não exports __vba*; portanto não se deve tratar todas as chamadas como operações genéricas de Variant.

## Correlação com as 315 sequências candidatas

| Import name | Sequências |
|---|---:|
| __vbaLateIdCallLd | 99 |
| __vbaVarCat | 76 |
| __vbaFreeVarList | 49 |
| rtcVarFromFormatVar | 16 |
| rtcMsgBox | 13 |
| rtcImmediateIf | 11 |
| rtcGetDateVar | 9 |
| rtcDateAdd | 7 |
| __vbaVarCmpNe | 6 |
| __vbaVarCmpEq | 5 |
| unknown | 4 |
| rtcDateDiff | 4 |
| __vbaI4Var | 4 |
| __vbaStrVarVal | 4 |
| __vbaDateVar | 3 |
| rtcVarBstrFromAnsi | 2 |
| __vbaVarAnd | 2 |
| __vbaR8Var | 1 |

A tabela CSV foi atualizada com os nomes resolvidos. A categoria __vbaFreeVarList foi explicitamente marcada como helper de limpeza, não inicializador. __vbaVarCat, __vbaLateIdCallLd e helpers RTC ficam como candidatos cujo papel de saída precisa ser confirmado pela ABI e pela sequência completa de argumentos; passar um endereço não prova que a chamada escreve nele.

## Limites

1. Resolução IAT/export confirma identidade de importação, ordinal e entrypoint, não assinatura de alto nível nem efeito sobre slots.
2. A janela LEA/PUSH/CALL da AUD-822 é heurística; algumas ocorrências podem referir-se a chamadas de limpeza ou a argumentos que não sejam destinos.
3. Não se infere semântica de rtcImmediateIf, rtcVarFromFormatVar, rtcDateAdd etc. somente pelo nome. O ABI deve ser demonstrado em cada callsite.
4. Nenhum runtime, COM, ActiveX, banco de dados ou aplicativo foi executado.

## Próxima etapa

Selecionar os alvos com maior incidência e reconstruir, por callsite, pilha/registradores e parâmetros de entrada/saída. Começar por __vbaLateIdCallLd (99 sequências) e __vbaVarCat (76), excluindo chamadas __vbaFreeVarList que são de limpeza. Depois analisar os helpers RTC que aparecem na lista. Só promover um slot a “inicializado” quando um parâmetro de saída e sua escrita estiverem comprovados.
